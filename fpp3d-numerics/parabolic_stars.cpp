// parabolic_stars.cpp
// Exact stationary Busemann 3-star & signed price-volume test (stars.tex Theorem A, C & Prop 6.1)
// on a periodic 2D torus T_S^2 using the exact shear-invariant parabolic Gaussian polymer!
//
// Why this is ultra-clean:
//   - Zero boundary effects (exact periodic torus T_S^2)!
//   - Evolving 3 tilted height profiles H_t^{v_i} to stationarity gives ALL S^2 sites per sample!
//   - Built-in exact conservation-law checksum: sum_{box} (J_lower - J_upper) == det(L) * S^2
//     IDENTICALLY on EVERY SINGLE SAMPLE (not just in expectation!) by telescoping!
//   - Directly measures:
//       1. Exact stationary spatial roughness q_stat(s) = std(H(s,0) - H(0,0)) ~ s^alpha
//       2. Exact sign-cancellation ratio: E[|J_lower| + |J_upper|] / (det(L) * s^2)
//       3. Exact 3-star probability p3(s) = P(J_lower != 0 or J_upper != 0 on box of side s)
//       4. Exact effective exponent j_stars = d log p3(s) / d log q_stat(s)
//          (Threshold for kappa < 1/4: j_stars > 3; target at 7/29: j_stars = 22/7 = 3.143)
//
// Compile (g++ / Homebrew g++):
//   g++ -O3 -std=c++17 -fopenmp parabolic_stars.cpp -o parabolic_stars
//
// Usage:
//   ./parabolic_stars <S> <T_burn> <samples> [c_quad=0.25] [tilt_k=1] [seed=101] [csv_out=""]

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <vector>

#ifdef _OPENMP
#include <omp.h>
#endif

struct Xoshiro256 {
    uint64_t s[4];
    bool has_spare = false;
    double spare = 0.0;

    explicit Xoshiro256(uint64_t seed) {
        for (int i = 0; i < 4; ++i) {
            seed += 0x9e3779b97f4a7c15ULL;
            uint64_t z = seed;
            z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
            z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL;
            s[i] = z ^ (z >> 31);
        }
    }
    static inline uint64_t rotl(uint64_t x, int k) { return (x << k) | (x >> (64 - k)); }
    inline uint64_t next() {
        uint64_t res = rotl(s[1] * 5, 7) * 9;
        uint64_t t = s[1] << 17;
        s[2] ^= s[0]; s[3] ^= s[1]; s[1] ^= s[2]; s[0] ^= s[3];
        s[2] ^= t; s[3] = rotl(s[3], 45);
        return res;
    }
    inline double uniform() {
        return (next() >> 11) * (1.0 / 9007199254740992.0);
    }
    inline double normal() {
        if (has_spare) { has_spare = false; return spare; }
        double u, v, s2;
        do {
            u = 2.0 * uniform() - 1.0;
            v = 2.0 * uniform() - 1.0;
            s2 = u * u + v * v;
        } while (s2 >= 1.0 || s2 == 0.0);
        double fac = std::sqrt(-2.0 * std::log(s2) / s2);
        spare = v * fac;
        has_spare = true;
        return u * fac;
    }
};

// Exact periodic 1D parabolic min-convolution with arbitrary real tilt shift `delta`:
// out[x] = min_{y in Z} (f(y mod S) + c * (x - delta - y)^2)
// Implemented by tiling f onto [-M, S + M) with M = S/2.
static inline void min_conv_1d_periodic(const double* in, int stride_in,
                                        double* out, int stride_out,
                                        int S, double delta, double inv2c, double c,
                                        double* fext, int* v, double* z) {
    int M = S / 2 + 2;
    int len = S + 2 * M;
    for (int i = 0; i < len; ++i) {
        int y = (i - M) % S;
        if (y < 0) y += S;
        fext[i] = in[y * stride_in];
    }
    const double INF = 1e200;
    int k = 0;
    v[0] = 0;
    z[0] = -INF;
    z[1] = INF;
    for (int q = 1; q < len; ++q) {
        double fq = fext[q];
        double s;
        while (true) {
            int p = v[k];
            s = (fq - fext[p]) * inv2c / (double)(q - p) + 0.5 * (double)(q + p);
            if (k > 0 && s <= z[k]) --k;
            else break;
        }
        ++k;
        v[k] = q;
        z[k] = s;
        z[k + 1] = INF;
    }
    // Query at x_q = M + x - delta
    int j = 0;
    for (int x = 0; x < S; ++x) {
        double xq = (double)(M + x) - delta;
        while (j > 0 && z[j] > xq) --j;
        while (z[j + 1] < xq) ++j;
        int p = v[j];
        double diff = xq - (double)p;
        out[x * stride_out] = fext[p] + c * diff * diff;
    }
}

// Exact signed price area J(u0, u1, u2) from stars.tex eq. (1.1), for m=2.
// u[site][choice], with choice 0 implicitly 0: u[k][0]=0, u[k][1]=F_1(z_k), u[k][2]=F_2(z_k).
// Returns signed Lebesgue area of prices (b1, b2) where each site strictly prefers a distinct choice.
static inline double signed_price_area(const double u[3][3]) {
    // Find best assignment maximizing sum_k u[k][pi(k)]
    static const int perms[6][3] = {
        {0, 1, 2}, {1, 2, 0}, {2, 0, 1}, // even (+1)
        {0, 2, 1}, {1, 0, 2}, {2, 1, 0}  // odd (-1)
    };
    int best_p = 0;
    double best_v = -1e300, second_v = -1e300;
    for (int p = 0; p < 6; ++p) {
        double val = u[0][perms[p][0]] + u[1][perms[p][1]] + u[2][perms[p][2]];
        if (val > best_v) {
            second_v = best_v;
            best_v = val;
            best_p = p;
        } else if (val > second_v) {
            second_v = val;
        }
    }
    if (best_v <= second_v + 1e-13) return 0.0; // tie or empty

    // Permute rows so site i wins choice i: w[i][j] = u[site_of_choice_i][j]
    int site_of[3];
    for (int k = 0; k < 3; ++k) site_of[perms[best_p][k]] = k;
    double w[3][3];
    for (int i = 0; i < 3; ++i)
        for (int j = 0; j < 3; ++j)
            w[i][j] = u[site_of[i]][j];

    // Winning prices (b1, b2) with b0=0 satisfy:
    //   l1 < b1 < r1,  l2 < b2 < r2,  ld < b1 - b2 < rd
    double l1 = w[0][1], r1 = w[1][1];
    double l2 = w[0][2], r2 = w[2][2];
    double ld = w[2][1] - w[2][2];
    double rd = w[1][1] - w[1][2];

    if (l1 >= r1 || l2 >= r2 || ld >= rd) return 0.0;

    // Exact area of {(x,y) in [l1, r1] x [l2, r2] : x - rd < y < x - ld}
    // Helper: area of {(x,y) in [l1, r1] x [l2, r2] : y <= x - d}
    auto area_below = [&](double d) -> double {
        // Shift box to [0, W] x [0, H] where x' = x - l1, y' = y - l2:
        // condition becomes y' <= x' + (l1 - l2 - d). Let c = l1 - l2 - d.
        double W = r1 - l1, H = r2 - l2;
        double c0 = l1 - l2 - d;
        // Integrate clip(x' + c0, 0, H) for x' in [0, W]
        // Antiderivative of max(0, min(H, t)):
        auto antideriv = [&](double t) -> double {
            if (t <= 0.0) return 0.0;
            if (t <= H) return 0.5 * t * t;
            return 0.5 * H * H + H * (t - H);
        };
        return antideriv(W + c0) - antideriv(c0);
    };

    double area = area_below(ld) - area_below(rd);
    if (area <= 0.0) return 0.0;
    double sgn = (best_p < 3) ? 1.0 : -1.0;
    return sgn * area;
}

int main(int argc, char** argv) {
    int S = (argc > 1) ? std::atoi(argv[1]) : 64;
    int T_burn = (argc > 2) ? std::atoi(argv[2]) : 256;
    int samples = (argc > 3) ? std::atoi(argv[3]) : 200;
    double c_quad = (argc > 4) ? std::atof(argv[4]) : 0.25;
    double tilt_v = (argc > 5) ? std::atof(argv[5]) : 0.5; // linear slope v_1=(v,0), v_2=(0,v)
    uint64_t seed_base = (argc > 6) ? std::strtoull(argv[6], nullptr, 10) : 10101ULL;
    std::string csv_path = (argc > 7) ? argv[7] : "";

    int S2 = S * S;
    double inv2c = 0.5 / c_quad;
    // Shift in parabola min-conv is delta = v / (2*c)
    double delta_x[3] = {0.0, tilt_v * inv2c, 0.0};
    double delta_y[3] = {0.0, 0.0, tilt_v * inv2c};
    // Exact mean slope matrix L of F(y) = (H^{v0}-H^{v1}, H^{v0}-H^{v2}):
    // Note: H^v(y) = tilde_H^v(y) + v . y, so H^{v0}(y) - H^{v1}(y) = tilde_0 - tilde_1 - v1 . y.
    // Let's define F(y) = (H^{v1}(y) - H^{v0}(y), H^{v2}(y) - H^{v0}(y)),
    // whose linear part is (+tilt_v * y_x, +tilt_v * y_y) -> L = tilt_v * I, det L = tilt_v^2!
    double detL = tilt_v * tilt_v;

    // Box side lengths s to test (divisors or powers of 2 up to S/2)
    std::vector<int> box_s;
    for (int s = 1; s <= S / 2; s *= 2) {
        box_s.push_back(s);
        if (3 * s / 2 <= S / 2 && (3 * s) % 2 == 0) box_s.push_back(3 * s / 2);
    }
    std::sort(box_s.begin(), box_s.end());
    box_s.erase(std::unique(box_s.begin(), box_s.end()), box_s.end());

    int nthreads = 1;
#ifdef _OPENMP
    nthreads = omp_get_max_threads();
#endif

    std::printf("# 2+1D Stationary Periodic-Torus 3-Star & Signed Price-Volume Test (stars.tex)\n");
    std::printf("# S=%d, T_burn=%d, samples=%d, c_quad=%.4f, tilt_v=%.4f (detL=%.4f), threads=%d\n",
                S, T_burn, samples, c_quad, tilt_v, detL, nthreads);

    struct BAcc {
        double sum_signed = 0, sum_signed2 = 0;
        double sum_abs = 0, sum_abs2 = 0;
        double sum_p_tri = 0, sum_p_tri2 = 0;   // fraction of triangles with J != 0
        double sum_p_box = 0, sum_p_box2 = 0;   // fraction of squares with either J_lo!=0 or J_hi!=0
        double sum_p_neg = 0;                   // fraction of triangles where sgn(pi)*J_pi < 0 (wrong sign!)
        double sum_abs_neg = 0, sum_abs_pos = 0;
        double sum_dH2 = 0, sum_dH2_2 = 0;      // stationary roughness Var(H(s,0)-H(0,0))
        double sum_osc2 = 0;                    // mean squared box oscillation of F
        double max_checksum_err = 0.0;
    };
    std::vector<BAcc> acc(box_s.size());

    #pragma omp parallel
    {
        int tid = 0;
#ifdef _OPENMP
        tid = omp_get_thread_num();
#endif
        std::vector<BAcc> l_acc(box_s.size());
        std::vector<double> H[3], tmp(S2), nxt(S2), w_layer(S2);
        for (int k = 0; k < 3; ++k) H[k].assign(S2, 0.0);
        int M = S / 2 + 2;
        std::vector<double> fext(S + 2 * M + 4);
        std::vector<int> vbuf(S + 2 * M + 4);
        std::vector<double> zbuf(S + 2 * M + 6);

        #pragma omp for schedule(dynamic, 2)
        for (int samp = 0; samp < samples; ++samp) {
            Xoshiro256 rng(seed_base + (uint64_t)samp * 0x9e3779b97f4a7c15ULL + (uint64_t)tid * 31ULL);
            for (int k = 0; k < 3; ++k) std::fill(H[k].begin(), H[k].end(), 0.0);

            for (int t = 0; t < T_burn; ++t) {
                bool add_w = (t + 1 < T_burn); // omit raw unsmoothed terminal noise on final slice
                if (add_w) {
                    for (int i = 0; i < S2; ++i) w_layer[i] = rng.normal();
                }
                for (int k = 0; k < 3; ++k) {
                    // Row pass (along x)
                    for (int y = 0; y < S; ++y) {
                        min_conv_1d_periodic(H[k].data() + y * S, 1,
                                             tmp.data() + y * S, 1,
                                             S, delta_x[k], inv2c, c_quad,
                                             fext.data(), vbuf.data(), zbuf.data());
                    }
                    // Col pass (along y)
                    for (int x = 0; x < S; ++x) {
                        min_conv_1d_periodic(tmp.data() + x, S,
                                             nxt.data() + x, S,
                                             S, delta_y[k], inv2c, c_quad,
                                             fext.data(), vbuf.data(), zbuf.data());
                    }
                    // Add shared disorder (except final smoothed slice) & re-center by H[k][0]
                    if (add_w) {
                        double shift0 = nxt[0] + w_layer[0];
                        for (int i = 0; i < S2; ++i) H[k][i] = nxt[i] + w_layer[i] - shift0;
                    } else {
                        double shift0 = nxt[0];
                        for (int i = 0; i < S2; ++i) H[k][i] = nxt[i] - shift0;
                    }
                }
            }

            // Now H[0], H[1], H[2] are the periodic parts tilde_H^{v_k} at t = T_burn!
            // Define F_1(x,y) = tilde_H^1(x,y) - tilde_H^0(x,y) + tilt_v * x
            //        F_2(x,y) = tilde_H^2(x,y) - tilde_H^0(x,y) + tilt_v * y
            // Note: For a box of side s at (x,y), the increments of F across the box are periodic!
            for (size_t bi = 0; bi < box_s.size(); ++bi) {
                int bs = box_s[bi];
                double m_signed = 0, m_abs = 0, m_ptri = 0, m_pbox = 0;
                double m_pneg = 0, m_absp = 0, m_absn = 0, m_dH2 = 0, m_osc2 = 0;

                for (int y = 0; y < S; ++y) {
                    int y2 = (y + bs) % S;
                    for (int x = 0; x < S; ++x) {
                        int x2 = (x + bs) % S;
                        int i00 = y * S + x;
                        int i10 = y * S + x2;
                        int i01 = y2 * S + x;
                        int i11 = y2 * S + x2;

                        // Stationary roughness of H[0] along x and y at separation bs
                        double dhx = H[0][i10] - H[0][i00];
                        double dhy = H[0][i01] - H[0][i00];
                        m_dH2 += 0.5 * (dhx * dhx + dhy * dhy);

                        // Score vectors F(z) - F(x,y) at the 4 corners of the box [x,x+bs]x[y,y+bs]:
                        // Base value at (x,y) shifted to (0,0) (J is translation-invariant in scores!)
                        double f00_1 = H[1][i00] - H[0][i00];
                        double f00_2 = H[2][i00] - H[0][i00];

                        double f10_1 = (H[1][i10] - H[0][i10]) - f00_1 + tilt_v * bs;
                        double f10_2 = (H[2][i10] - H[0][i10]) - f00_2;

                        double f01_1 = (H[1][i01] - H[0][i01]) - f00_1;
                        double f01_2 = (H[2][i01] - H[0][i01]) - f00_2 + tilt_v * bs;

                        double f11_1 = (H[1][i11] - H[0][i11]) - f00_1 + tilt_v * bs;
                        double f11_2 = (H[2][i11] - H[0][i11]) - f00_2 + tilt_v * bs;

                        // Box oscillation squared (roughness of F)
                        double max1 = std::max({0.0, f10_1, f01_1, f11_1}) - std::min({0.0, f10_1, f01_1, f11_1});
                        double max2 = std::max({0.0, f10_2, f01_2, f11_2}) - std::min({0.0, f10_2, f01_2, f11_2});
                        m_osc2 += 0.5 * (max1 * max1 + max2 * max2);

                        // Lower path pi=(1,2), sgn=+1: (0,0) -> (bs,0) -> (bs,bs)
                        double u_lo[3][3] = {
                            {0.0, 0.0, 0.0},
                            {0.0, f10_1, f10_2},
                            {0.0, f11_1, f11_2}
                        };
                        // Upper path pi=(2,1), sgn=-1: (0,0) -> (0,bs) -> (bs,bs)
                        double u_hi[3][3] = {
                            {0.0, 0.0, 0.0},
                            {0.0, f01_1, f01_2},
                            {0.0, f11_1, f11_2}
                        };

                        double j_lo = +signed_price_area(u_lo); // sgn(+1) * J_lo
                        double j_hi = -signed_price_area(u_hi); // sgn(-1) * J_hi

                        m_signed += (j_lo + j_hi);
                        m_abs += std::fabs(j_lo) + std::fabs(j_hi);
                        if (j_lo > 0) m_absp += j_lo; else if (j_lo < 0) { m_absn += -j_lo; m_pneg += 1.0; }
                        if (j_hi > 0) m_absp += j_hi; else if (j_hi < 0) { m_absn += -j_hi; m_pneg += 1.0; }
                        bool nz_lo = (std::fabs(j_lo) > 1e-13);
                        bool nz_hi = (std::fabs(j_hi) > 1e-13);
                        if (nz_lo) m_ptri += 1.0;
                        if (nz_hi) m_ptri += 1.0;
                        if (nz_lo || nz_hi) m_pbox += 1.0;
                    }
                }

                double invS2 = 1.0 / (double)S2;
                double sgn_avg = m_signed * invS2;
                double abs_avg = m_abs * invS2;
                double ptri_avg = m_ptri * (0.5 * invS2);
                double pbox_avg = m_pbox * invS2;
                double pneg_avg = m_pneg * (0.5 * invS2);
                double dH2_avg = m_dH2 * invS2;
                double osc2_avg = m_osc2 * invS2;

                double target = detL * (double)bs * (double)bs;
                double err = std::fabs(sgn_avg - target) / target;

                BAcc& st = l_acc[bi];
                st.sum_signed += sgn_avg; st.sum_signed2 += sgn_avg * sgn_avg;
                st.sum_abs += abs_avg;    st.sum_abs2 += abs_avg * abs_avg;
                st.sum_p_tri += ptri_avg; st.sum_p_tri2 += ptri_avg * ptri_avg;
                st.sum_p_box += pbox_avg; st.sum_p_box2 += pbox_avg * pbox_avg;
                st.sum_p_neg += pneg_avg;
                st.sum_abs_pos += m_absp * invS2;
                st.sum_abs_neg += m_absn * invS2;
                st.sum_dH2 += dH2_avg;    st.sum_dH2_2 += dH2_avg * dH2_avg;
                st.sum_osc2 += osc2_avg;
                if (err > st.max_checksum_err) st.max_checksum_err = err;
            }
        }

        #pragma omp critical
        {
            for (size_t bi = 0; bi < box_s.size(); ++bi) {
                acc[bi].sum_signed += l_acc[bi].sum_signed;
                acc[bi].sum_signed2 += l_acc[bi].sum_signed2;
                acc[bi].sum_abs += l_acc[bi].sum_abs;
                acc[bi].sum_abs2 += l_acc[bi].sum_abs2;
                acc[bi].sum_p_tri += l_acc[bi].sum_p_tri;
                acc[bi].sum_p_tri2 += l_acc[bi].sum_p_tri2;
                acc[bi].sum_p_box += l_acc[bi].sum_p_box;
                acc[bi].sum_p_box2 += l_acc[bi].sum_p_box2;
                acc[bi].sum_p_neg += l_acc[bi].sum_p_neg;
                acc[bi].sum_abs_pos += l_acc[bi].sum_abs_pos;
                acc[bi].sum_abs_neg += l_acc[bi].sum_abs_neg;
                acc[bi].sum_dH2 += l_acc[bi].sum_dH2;
                acc[bi].sum_dH2_2 += l_acc[bi].sum_dH2_2;
                acc[bi].sum_osc2 += l_acc[bi].sum_osc2;
                if (l_acc[bi].max_checksum_err > acc[bi].max_checksum_err)
                    acc[bi].max_checksum_err = l_acc[bi].max_checksum_err;
            }
        }
    }

    std::ofstream csv;
    if (!csv_path.empty()) {
        csv.open(csv_path);
        csv << "S,T_burn,samples,c_quad,tilt_v,box_s,q_stat,signed_over_target,max_chk_err,"
            << "abs_over_signed,SE_abs_over_signed,p_box,SE_p_box,p_tri,p_neg_over_ptri,Jneg_over_Jpos\n";
    }

    std::printf("\n%4s %8s %9s %9s %11s %9s %9s %8s %8s\n",
                "s", "q_stat", "sgn/det", "max_err", "|J|/sgn", "p_box", "SE(p_box)", "p-/ptri", "J-/J+");
    std::vector<double> q_vec(box_s.size()), p_vec(box_s.size()), abs_vec(box_s.size());
    for (size_t bi = 0; bi < box_s.size(); ++bi) {
        int bs = box_s[bi];
        const BAcc& st = acc[bi];
        double target = detL * (double)bs * (double)bs;
        double m_sgn = st.sum_signed / samples;
        double m_abs = st.sum_abs / samples;
        double se_abs = std::sqrt(std::max(0.0, st.sum_abs2 / samples - m_abs * m_abs) / samples);
        double pbox = st.sum_p_box / samples;
        double se_pbox = std::sqrt(std::max(0.0, st.sum_p_box2 / samples - pbox * pbox) / samples);
        double ptri = st.sum_p_tri / samples;
        double pneg = st.sum_p_neg / samples;
        double qstat = std::sqrt(st.sum_dH2 / samples);
        double ratio = m_abs / target;
        double jneg_jpos = (st.sum_abs_pos > 1e-12) ? (st.sum_abs_neg / st.sum_abs_pos) : 0.0;

        q_vec[bi] = qstat;
        p_vec[bi] = pbox;
        abs_vec[bi] = ratio;

        std::printf("%4d %8.4f %9.6f %9.2e %6.4f±%.3f %9.5f %9.5f %8.4f %8.4f\n",
                    bs, qstat, m_sgn / target, st.max_checksum_err,
                    ratio, se_abs / target, pbox, se_pbox,
                    (ptri > 0 ? pneg / ptri : 0.0), jneg_jpos);

        if (csv.is_open()) {
            csv << S << "," << T_burn << "," << samples << "," << c_quad << "," << tilt_v << ","
                << bs << "," << qstat << "," << (m_sgn / target) << "," << st.max_checksum_err << ","
                << ratio << "," << (se_abs / target) << "," << pbox << "," << se_pbox << ","
                << ptri << "," << (ptri > 0 ? pneg / ptri : 0.0) << "," << jneg_jpos << "\n";
        }
    }

    std::printf("\n=== LOCAL DOUBLING SLOPES (s -> 2s) ===\n");
    std::printf("Note: alpha = dlog(q)/dlog(s), chi_from_alpha = alpha/(2-alpha),\n");
    std::printf("      j_stars = dlog(p_box)/dlog(q_stat) [need > 3 for chi < 1/4!],\n");
    std::printf("      gamma_s = dlog(|J|/sgn)/dlog(1/s) [sign-cancellation in spatial scale s]\n");
    for (size_t i = 0; i < box_s.size(); ++i) {
        for (size_t j = i + 1; j < box_s.size(); ++j) {
            if (box_s[j] == 2 * box_s[i]) {
                double alpha = std::log(q_vec[j] / q_vec[i]) / std::log(2.0);
                double chi_a = alpha / (2.0 - alpha);
                double jp = std::log(p_vec[j] / p_vec[i]) / std::log(q_vec[j] / q_vec[i]);
                double ds_p = std::log(p_vec[j] / p_vec[i]) / std::log(2.0);
                double gam_s = std::log(abs_vec[i] / abs_vec[j]) / std::log(2.0);
                // Convert spatial gamma_s to temporal gamma_h = gamma_s * (1+chi)/2 = gamma_s / (2 - alpha)
                double gam_h = gam_s / (2.0 - alpha);
                std::printf("s=%2d->%2d: alpha=%.4f (chi=%.4f), dlog(p)/dlog(s)=%.4f, j_stars=%.3f, gam_s=%.4f (gam_h=%.4f)\n",
                            box_s[i], box_s[j], alpha, chi_a, ds_p, jp, gam_s, gam_h);
            }
        }
    }
    return 0;
}
