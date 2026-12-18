// parabolic_triangles.cpp
// Exact 9-passage-time matching gap test (triangles.tex Theorem A & Corollary 1.1)
// on the exact shear-invariant 2+1D parabolic Gaussian directed polymer.
//
// Measures for 3 sources x_0, x_1, x_2 at separation d_src and 3 targets y_0, y_1, y_2 at separation r_y:
//   Gamma(x, y) = min_{pi != id} sum_i (T(x_i, y_{pi(i)}) - T(x_i, y_i))
//   1. E[min(1, Gamma_+ / a(r))] vs (a(r)/a(N))^j  [need j > 3 for d=W(N), j > 8 for d=W(r)]
//   2. P(Gamma > 0) and E[Gamma_+ / a(r)]
//   3. P(odd permutation wins) -- direct orientation-flip test in the 9-time matrix!
//
// Compile:
//   g++ -O3 -std=c++17 -fopenmp parabolic_triangles.cpp -o parabolic_triangles
//
// Usage:
//   ./parabolic_triangles <N> <samples> [c_quad=0.25] [d_src=0] [seed=777] [csv_out=""]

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

static inline void min_conv_1d(const double* in, int stride_in,
                               double* out, int stride_out,
                               int S, double inv2c, double c,
                               int* v, double* z) {
    const double BIG = 1e100;
    const double INF = 1e200;
    int k = -1;
    for (int q = 0; q < S; ++q) {
        double fq = in[q * stride_in];
        if (fq >= BIG) continue;
        if (k < 0) { k = 0; v[0] = q; z[0] = -INF; z[1] = INF; continue; }
        double s;
        while (true) {
            int p = v[k];
            s = (fq - in[p * stride_in]) * inv2c / (double)(q - p) + 0.5 * (double)(q + p);
            if (k > 0 && s <= z[k]) --k;
            else break;
        }
        ++k; v[k] = q; z[k] = s; z[k + 1] = INF;
    }
    if (k < 0) {
        for (int x = 0; x < S; ++x) out[x * stride_out] = INF;
        return;
    }
    int j = 0;
    for (int x = 0; x < S; ++x) {
        double xd = (double)x;
        while (z[j + 1] < xd) ++j;
        int p = v[j];
        double diff = xd - (double)p;
        out[x * stride_out] = in[p * stride_in] + c * diff * diff;
    }
}

static inline double matching_gap(const double M[3][3], int& best_p_out) {
    static const int allp[6][3] = {
        {0, 1, 2}, {1, 2, 0}, {2, 0, 1}, // even
        {0, 2, 1}, {1, 0, 2}, {2, 1, 0}  // odd
    };
    double id = M[0][0] + M[1][1] + M[2][2];
    double best_all = id;
    best_p_out = 0;
    double best_alt = 1e300;
    for (int p = 1; p < 6; ++p) {
        double val = M[0][allp[p][0]] + M[1][allp[p][1]] + M[2][allp[p][2]];
        if (val < best_alt) best_alt = val;
        if (val < best_all) { best_all = val; best_p_out = p; }
    }
    return best_alt - id;
}

int main(int argc, char** argv) {
    int N = (argc > 1) ? std::atoi(argv[1]) : 128;
    int samples = (argc > 2) ? std::atoi(argv[2]) : 2000;
    double c_quad = (argc > 3) ? std::atof(argv[3]) : 0.25;
    int d_arg = (argc > 4) ? std::atoi(argv[4]) : 0;
    uint64_t seed_base = (argc > 5) ? std::strtoull(argv[5], nullptr, 10) : 777777ULL;
    std::string csv_path = (argc > 6) ? argv[6] : "";

    double w_est = (0.35 / std::sqrt(c_quad)) * std::pow((double)N, 0.62);
    int d_src = (d_arg > 0) ? d_arg : std::max(2, (int)std::round(w_est));
    int L = std::max(36, (int)std::ceil(4.2 * w_est) + d_src + 12);
    int S = 2 * L + 1;
    int S2 = S * S;
    double inv2c = 0.5 / c_quad;

    // 3 sources: (-d,-d), (+d,-d), (-d,+d)
    int sx[3] = {L - d_src, L + d_src, L - d_src};
    int sy[3] = {L - d_src, L - d_src, L + d_src};

    // Target half-sides ry at t = N (spanning from 1 up to ~1.5*W(N))
    std::vector<int> r_ys;
    for (int r = 1; r <= std::max(4, (int)(1.8 * w_est)); r *= 2) {
        if (r < L - 6) r_ys.push_back(r);
        if (3 * r / 2 < L - 6 && (3 * r) % 2 == 0) r_ys.push_back(3 * r / 2);
    }
    std::sort(r_ys.begin(), r_ys.end());
    r_ys.erase(std::unique(r_ys.begin(), r_ys.end()), r_ys.end());

    // Reference calibration scales a(r) measured directly along the run
    // We also measure std(T(x0, y) - T(x0, y0)) at distance 2*ry as empirical a_eff(ry)!
    int nthreads = 1;
#ifdef _OPENMP
    nthreads = omp_get_max_threads();
#endif

    std::printf("# 2+1D Parabolic Gaussian Triangles (9-Passage-Time) Test\n");
    std::printf("# N=%d, samples=%d, c_quad=%.4f, d_src=%d (w_est=%.1f), L=%d (grid %dx%d), threads=%d\n",
                N, samples, c_quad, d_src, w_est, L, S, S, nthreads);

    struct TAcc {
        double sum_pos = 0, sum_pos2 = 0;
        double sum_gap = 0, sum_gap2 = 0;
        double sum_odd = 0;
        double sum_dT2 = 0; // Var(T(x0, y1) - T(x0, y0)) -> natural local cost scale a_eff(ry)
        double sum_dT = 0;
        // Also collect gap samples to compute exact E[min(1, Gamma_+ / a_eff(ry))] after calibration!
        std::vector<double> gaps;
    };
    std::vector<TAcc> acc(r_ys.size());
    double sum_T0 = 0, sum_T02 = 0;

    #pragma omp parallel
    {
        int tid = 0;
#ifdef _OPENMP
        tid = omp_get_thread_num();
#endif
        std::vector<TAcc> l_acc(r_ys.size());
        double l_T0 = 0, l_T02 = 0;

        const double INF = 1e200;
        std::vector<double> w_layer(S2);
        std::vector<double> dp[3], tmp(S2), nxt(S2);
        for (int k = 0; k < 3; ++k) dp[k].assign(S2, INF);
        std::vector<int> vbuf(S + 2);
        std::vector<double> zbuf(S + 3);

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; ++s) {
            Xoshiro256 rng(seed_base + (uint64_t)s * 0x9e3779b97f4a7c15ULL + (uint64_t)tid * 19ULL);
            for (int k = 0; k < 3; ++k) {
                std::fill(dp[k].begin(), dp[k].end(), INF);
                dp[k][sy[k] * S + sx[k]] = 0.0;
            }
            for (int t = 1; t <= N; ++t) {
                bool add_w = (t < N); // exclude endpoint noise at t=N
                if (add_w) {
                    for (int i = 0; i < S2; ++i) w_layer[i] = rng.normal();
                }
                for (int k = 0; k < 3; ++k) {
                    for (int y = 0; y < S; ++y)
                        min_conv_1d(dp[k].data() + y * S, 1, tmp.data() + y * S, 1, S, inv2c, c_quad, vbuf.data(), zbuf.data());
                    for (int x = 0; x < S; ++x)
                        min_conv_1d(tmp.data() + x, S, nxt.data() + x, S, S, inv2c, c_quad, vbuf.data(), zbuf.data());
                    if (add_w) {
                        for (int i = 0; i < S2; ++i) nxt[i] += w_layer[i];
                    }
                    dp[k].swap(nxt);
                }
            }
            double t0 = dp[0][sy[0] * S + sx[0]];
            l_T0 += t0; l_T02 += t0 * t0;

            for (size_t ri = 0; ri < r_ys.size(); ++ri) {
                int ry = r_ys[ri];
                int tx[3] = {L - ry, L + ry, L - ry};
                int ty[3] = {L - ry, L - ry, L + ry};
                double M[3][3];
                for (int i = 0; i < 3; ++i)
                    for (int j = 0; j < 3; ++j)
                        M[i][j] = dp[i][ty[j] * S + tx[j]];

                int bp = 0;
                double g = matching_gap(M, bp);
                double gp = (g > 0.0) ? g : 0.0;
                double pos = (g > 0.0) ? 1.0 : 0.0;
                l_acc[ri].sum_pos += pos;
                l_acc[ri].sum_pos2 += pos * pos;
                l_acc[ri].sum_gap += gp;
                l_acc[ri].sum_gap2 += gp * gp;
                if (bp >= 3) l_acc[ri].sum_odd += 1.0;
                if (gp > 0.0) l_acc[ri].gaps.push_back(gp);

                // Local cost scale: difference between targets y1 and y0 from source x0
                // Note: subtract deterministic parabolic shift? For centered y0=(-ry,-ry), y1=(ry,-ry)
                // relative to x0=(-d,-d): |y1-x0|^2 - |y0-x0|^2 depends on d, so use symmetric difference:
                // T(x0, x0 + (2ry, 0)) - T(x0, x0) has ZERO mean tilt!
                int bx0 = sx[0], by0 = sy[0];
                if (bx0 + 2 * ry < S && bx0 - 2 * ry >= 0) {
                    double d1 = dp[0][by0 * S + (bx0 + 2 * ry)] - dp[0][by0 * S + bx0];
                    double d2 = dp[0][by0 * S + (bx0 - 2 * ry)] - dp[0][by0 * S + bx0];
                    // Notice (d1 - d2)/2 is antisymmetric (exact mean 0!) with std ~ sqrt(2) * a_eff(2*ry)
                    double symd = 0.5 * (d1 - d2);
                    l_acc[ri].sum_dT += symd;
                    l_acc[ri].sum_dT2 += symd * symd;
                }
            }
        }

        #pragma omp critical
        {
            sum_T0 += l_T0; sum_T02 += l_T02;
            for (size_t ri = 0; ri < r_ys.size(); ++ri) {
                acc[ri].sum_pos += l_acc[ri].sum_pos;
                acc[ri].sum_pos2 += l_acc[ri].sum_pos2;
                acc[ri].sum_gap += l_acc[ri].sum_gap;
                acc[ri].sum_gap2 += l_acc[ri].sum_gap2;
                acc[ri].sum_odd += l_acc[ri].sum_odd;
                acc[ri].sum_dT += l_acc[ri].sum_dT;
                acc[ri].sum_dT2 += l_acc[ri].sum_dT2;
                acc[ri].gaps.insert(acc[ri].gaps.end(), l_acc[ri].gaps.begin(), l_acc[ri].gaps.end());
            }
        }
    }

    double mT0 = sum_T0 / samples;
    double aN = std::sqrt(std::max(0.0, sum_T02 / samples - mT0 * mT0));
    std::printf("# Calibration at N=%d: E[T]/N=%.5f, a(N)=%.5f\n\n", N, mT0 / N, aN);

    std::ofstream csv;
    if (!csv_path.empty()) {
        csv.open(csv_path);
        csv << "N,samples,c_quad,d_src,aN,ry,a_eff,q_eff,P_Gpos,SE_P_Gpos,E_clip,SE_E_clip,E_Gpos_over_aeff,P_odd\n";
    }

    std::printf("%4s %8s %8s %9s %9s %9s %9s %9s %8s\n",
                "ry", "a_eff", "q_eff", "P(G>0)", "SE(P)", "E[clip]", "SE(cl)", "E[G+]/a", "P(odd)");
    std::vector<double> qv(r_ys.size()), cv(r_ys.size()), pv(r_ys.size());
    for (size_t ri = 0; ri < r_ys.size(); ++ri) {
        int ry = r_ys[ri];
        double md = acc[ri].sum_dT / samples;
        double a_eff = std::sqrt(std::max(1e-12, acc[ri].sum_dT2 / samples - md * md));
        double q_eff = a_eff / aN;
        double ppos = acc[ri].sum_pos / samples;
        double se_p = std::sqrt(std::max(0.0, ppos * (1.0 - ppos)) / samples);
        double sum_cl = 0.0, sum_cl2 = 0.0;
        for (double g : acc[ri].gaps) {
            double cl = std::min(1.0, g / a_eff);
            sum_cl += cl;
            sum_cl2 += cl * cl;
        }
        double ecl = sum_cl / samples;
        double se_cl = std::sqrt(std::max(0.0, sum_cl2 / samples - ecl * ecl) / samples);
        double eg_a = (acc[ri].sum_gap / samples) / a_eff;
        double podd = acc[ri].sum_odd / samples;

        qv[ri] = q_eff; cv[ri] = ecl; pv[ri] = ppos;
        std::printf("%4d %8.4f %8.4f %9.5f %9.5f %9.5f %9.5f %9.5f %8.4f\n",
                    ry, a_eff, q_eff, ppos, se_p, ecl, se_cl, eg_a, podd);

        if (csv.is_open()) {
            csv << N << "," << samples << "," << c_quad << "," << d_src << "," << aN << ","
                << ry << "," << a_eff << "," << q_eff << "," << ppos << "," << se_p << ","
                << ecl << "," << se_cl << "," << eg_a << "," << podd << "\n";
        }
    }

    std::printf("\n=== LOCAL DOUBLING SLOPES (ry -> 2*ry) ===\n");
    for (size_t i = 0; i < r_ys.size(); ++i) {
        for (size_t j = i + 1; j < r_ys.size(); ++j) {
            if (r_ys[j] == 2 * r_ys[i] && cv[i] > 0 && cv[j] > 0 && qv[j] > qv[i]) {
                double j_cl = std::log(cv[j] / cv[i]) / std::log(qv[j] / qv[i]);
                double j_p = std::log(pv[j] / pv[i]) / std::log(qv[j] / qv[i]);
                double alpha = std::log(qv[j] / qv[i]) / std::log(2.0);
                std::printf("ry=%2d->%2d: alpha_eff=%.4f, j_clip=%.3f, j_prob=%.3f\n",
                            r_ys[i], r_ys[j], alpha, j_cl, j_p);
            }
        }
    }
    return 0;
}
