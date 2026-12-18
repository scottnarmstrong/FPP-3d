// parabolic_area.cpp
// Exact shear-invariant 2+1D parabolic Gaussian directed polymer (directed 3D FPP)
// using Felzenszwalb-Huttenlocher O(S^2) exact 2D parabolic min-convolution.
//
// Tests Area.md (three geodesics to one common destination) and measures:
//   1. Exact calibration: a(h)=std(T_h), b(h)=2E[T_h]-E[T_{2h}], W(h)=rms_mid(h)
//   2. Signed-area identity: E[A_h] / ((h/N)^2 A_0)  [should be ~ 1.00 across all h]
//   3. Braiding / sign cancellation: E[|A_h|]/E[A_h], A-/A+, P(A_h<0 | disj3), gamma
//   4. Disjointness probabilities p2(h), p3(h), p4(h) and exponents j3, j2, j4
//   5. Multi-center variance reduction for small triangles (exact by shear invariance!)
//
// Compile (macOS Homebrew g++ or Linux g++):
//   g++ -O3 -std=c++17 -fopenmp parabolic_area.cpp -o parabolic_area
// Compile (macOS Apple clang + Homebrew libomp):
//   clang++ -O3 -std=c++17 -Xpreprocessor -fopenmp -I$(brew --prefix libomp)/include \
//           -L$(brew --prefix libomp)/lib -lomp parabolic_area.cpp -o parabolic_area
//
// Usage:
//   ./parabolic_area <N> <samples> [c_quad=0.25] [L_override=0] [seed=42] [csv_out=""]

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

// Exact 1D parabolic min-convolution (Felzenszwalb-Huttenlocher):
// out[x*stride_out] = min_{0 <= y < S} (in[y*stride_in] + c * (x - y)^2)
static inline void min_conv_1d(const double* in, int stride_in,
                               double* out, int stride_out,
                               int* argout, int stride_arg,
                               int S, double inv2c, double c,
                               int* v, double* z) {
    const double BIG = 1e100;
    const double INF = 1e200;
    int k = -1;
    for (int q = 0; q < S; ++q) {
        double fq = in[q * stride_in];
        if (fq >= BIG) continue;
        if (k < 0) {
            k = 0;
            v[0] = q;
            z[0] = -INF;
            z[1] = INF;
            continue;
        }
        double s;
        while (true) {
            int p = v[k];
            double fp = in[p * stride_in];
            s = (fq - fp) * inv2c / (double)(q - p) + 0.5 * (double)(q + p);
            if (k > 0 && s <= z[k]) {
                --k;
            } else {
                break;
            }
        }
        ++k;
        v[k] = q;
        z[k] = s;
        z[k + 1] = INF;
    }
    if (k < 0) {
        for (int x = 0; x < S; ++x) {
            out[x * stride_out] = INF;
            argout[x * stride_arg] = 0;
        }
        return;
    }
    int j = 0;
    for (int x = 0; x < S; ++x) {
        double xd = (double)x;
        while (z[j + 1] < xd) ++j;
        int p = v[j];
        double diff = xd - (double)p;
        out[x * stride_out] = in[p * stride_in] + c * diff * diff;
        argout[x * stride_arg] = p;
    }
}

struct SampleAcc {
    double sum_A = 0, sum_A2 = 0;
    double sum_absA = 0, sum_absA2 = 0;
    double sum_pos = 0, sum_neg = 0;
    double sum_disj3 = 0, sum_disj3_2 = 0;
    double sum_disj2 = 0, sum_disj2_2 = 0;
    double sum_disj4 = 0, sum_disj4_2 = 0;
    double sum_nz = 0;
    double sum_absA_pos = 0, sum_absA_neg = 0;
    double sum_X1 = 0;

    void add(const SampleAcc& o) {
        sum_A += o.sum_A; sum_A2 += o.sum_A2;
        sum_absA += o.sum_absA; sum_absA2 += o.sum_absA2;
        sum_pos += o.sum_pos; sum_neg += o.sum_neg;
        sum_disj3 += o.sum_disj3; sum_disj3_2 += o.sum_disj3_2;
        sum_disj2 += o.sum_disj2; sum_disj2_2 += o.sum_disj2_2;
        sum_disj4 += o.sum_disj4; sum_disj4_2 += o.sum_disj4_2;
        sum_nz += o.sum_nz;
        sum_absA_pos += o.sum_absA_pos; sum_absA_neg += o.sum_absA_neg;
        sum_X1 += o.sum_X1;
    }
};

int main(int argc, char** argv) {
    int N = (argc > 1) ? std::atoi(argv[1]) : 256;
    int samples = (argc > 2) ? std::atoi(argv[2]) : 4000;
    double c_quad = (argc > 3) ? std::atof(argv[3]) : 0.25;
    int L_arg = (argc > 4) ? std::atoi(argv[4]) : 0;
    uint64_t seed_base = (argc > 5) ? std::strtoull(argv[5], nullptr, 10) : 424242ULL;
    std::string csv_path = (argc > 6) ? argv[6] : "";

    // Empirical wandering scale for parabolic Gaussian polymer: W(N) ~ (0.34 / sqrt(c)) * N^0.62
    double w_est = (0.35 / std::sqrt(c_quad)) * std::pow((double)N, 0.62);
    // Use generous L so boundary_hits == 0 even for shifted triangle centers
    int L = (L_arg > 0) ? L_arg : std::max(36, (int)std::ceil(5.2 * w_est) + 16);
    int S = 2 * L + 1;
    int S2 = S * S;
    double inv2c = 0.5 / c_quad;

    int nthreads = 1;
#ifdef _OPENMP
    nthreads = omp_get_max_threads();
#endif

    std::printf("# 2+1D Exact-Parabolic Gaussian Directed Polymer (Area.md test)\n");
    std::printf("# N=%d, samples=%d, c_quad=%.4f, L=%d (grid %dx%d), threads=%d, mem/thread=%.1f MB\n",
                N, samples, c_quad, L, S, S, nthreads,
                (double)N * S2 * 4.0 / (1024.0 * 1024.0));

    std::vector<int> hs;
    for (int h = 2; h <= N / 2; h *= 2) {
        hs.push_back(h);
        if (3 * h / 2 <= N / 2 && (3 * h) % 2 == 0) hs.push_back(3 * h / 2);
    }
    std::sort(hs.begin(), hs.end());
    hs.erase(std::unique(hs.begin(), hs.end()), hs.end());

    std::vector<int> cal_hs = hs;
    cal_hs.push_back(N);
    std::vector<int> h_to_cal(N + 1, -1);
    for (size_t i = 0; i < cal_hs.size(); ++i) h_to_cal[cal_hs[i]] = (int)i;

    // Geometric ladder of triangle half-sides r0 from small (W(h)-scale & mixed regime) to ~2*W(N)
    std::vector<int> r0s;
    for (double mult : {0.15, 0.30, 0.55, 0.90, 1.40, 2.00}) {
        int r = std::max(1, (int)std::round(mult * w_est));
        if (r < L / 2 - 4) r0s.push_back(r);
    }
    std::sort(r0s.begin(), r0s.end());
    r0s.erase(std::unique(r0s.begin(), r0s.end()), r0s.end());

    std::vector<double> sum_T(cal_hs.size(), 0.0), sum_T2(cal_hs.size(), 0.0);
    std::vector<double> sum_W2(cal_hs.size(), 0.0);
    std::vector<std::vector<SampleAcc>> acc(r0s.size(), std::vector<SampleAcc>(hs.size()));
    int64_t boundary_hits = 0;
    int64_t clamp_hits = 0;

    // Shifted center offsets (in units of step) for variance reduction on small triangles
    int shift_step = std::max(2, (int)std::round(0.45 * w_est));

    #pragma omp parallel
    {
        int tid = 0;
#ifdef _OPENMP
        tid = omp_get_thread_num();
#endif
        std::vector<double> l_sum_T(cal_hs.size(), 0.0), l_sum_T2(cal_hs.size(), 0.0);
        std::vector<double> l_sum_W2(cal_hs.size(), 0.0);
        std::vector<std::vector<SampleAcc>> l_acc(r0s.size(), std::vector<SampleAcc>(hs.size()));
        int64_t l_bhits = 0, l_chits = 0;

        const double INF = 1e200;
        std::vector<double> dp_cur(S2, INF), dp_tmp(S2, INF), dp_nxt(S2, INF);
        std::vector<int> argx(S2, 0), argy_col(S, 0);
        std::vector<int> vbuf(S + 2);
        std::vector<double> zbuf(S + 3);
        std::vector<int16_t> step_dx((size_t)N * S2, 0);
        std::vector<int16_t> step_dy((size_t)N * S2, 0);

        #pragma omp for schedule(dynamic, 4)
        for (int s = 0; s < samples; ++s) {
            Xoshiro256 rng(seed_base + (uint64_t)s * 0x9e3779b97f4a7c15ULL + (uint64_t)tid * 17ULL);

            std::fill(dp_cur.begin(), dp_cur.end(), INF);
            dp_cur[L * S + L] = 0.0;

            for (int t = N - 1; t >= 0; --t) {
                int rem = N - t;
                for (int y = 0; y < S; ++y) {
                    min_conv_1d(dp_cur.data() + y * S, 1,
                                dp_tmp.data() + y * S, 1,
                                argx.data() + y * S, 1,
                                S, inv2c, c_quad, vbuf.data(), zbuf.data());
                }
                int16_t* dx_row = step_dx.data() + (size_t)t * S2;
                int16_t* dy_row = step_dy.data() + (size_t)t * S2;
                for (int x = 0; x < S; ++x) {
                    min_conv_1d(dp_tmp.data() + x, S,
                                dp_nxt.data() + x, S,
                                argy_col.data(), 1,
                                S, inv2c, c_quad, vbuf.data(), zbuf.data());
                    for (int y = 0; y < S; ++y) {
                        int ny = argy_col[y];
                        int nx = argx[ny * S + x];
                        int dx = nx - x;
                        int dy = ny - y;
                        if (dx < -32767 || dx > 32767 || dy < -32767 || dy > 32767) l_chits++;
                        dx_row[y * S + x] = (int16_t)dx;
                        dy_row[y * S + x] = (int16_t)dy;
                    }
                }
                int ci = h_to_cal[rem];
                if (ci >= 0) {
                    double val = dp_nxt[L * S + L];
                    l_sum_T[ci] += val;
                    l_sum_T2[ci] += val * val;
                    int cx = L, cy = L;
                    int half = rem / 2;
                    for (int k = 0; k < half; ++k) {
                        size_t off = (size_t)(t + k) * S2 + cy * S + cx;
                        cx += (int)step_dx[off];
                        cy += (int)step_dy[off];
                    }
                    double ddx = (double)(cx - L), ddy = (double)(cy - L);
                    l_sum_W2[ci] += ddx * ddx + ddy * ddy;
                }
                if (t > 0) {
                    for (int i = 0; i < S2; ++i) {
                        dp_nxt[i] += rng.normal();
                    }
                }
                dp_cur.swap(dp_nxt);
            }

            // Evaluate triangles for each r0, averaging over 5 shifted centers (0, +/-shift_step)
            // when safe from the boundary, to crush Monte Carlo SE on small r0!
            static const int CX_OFF[5] = {0, 1, -1, 0, 0};
            static const int CY_OFF[5] = {0, 0, 0, 1, -1};

            for (size_t ri = 0; ri < r0s.size(); ++ri) {
                int r0 = r0s[ri];
                int ncenters = (r0 + shift_step < L - (int)(2.5 * w_est) - 4) ? 5 : 1;

                // Per-sample averages across centers and 4 rotations
                std::vector<double> sA(hs.size(), 0.0), sAbs(hs.size(), 0.0);
                std::vector<double> sPos(hs.size(), 0.0), sNeg(hs.size(), 0.0);
                std::vector<double> sD3(hs.size(), 0.0), sD2(hs.size(), 0.0), sD4(hs.size(), 0.0);
                std::vector<double> sNZ(hs.size(), 0.0), sAbsP(hs.size(), 0.0), sAbsN(hs.size(), 0.0);
                std::vector<double> sProj(hs.size(), 0.0);

                for (int cidx = 0; cidx < ncenters; ++cidx) {
                    int ox = L + CX_OFF[cidx] * shift_step;
                    int oy = L + CY_OFF[cidx] * shift_step;
                    int px[4] = {ox - r0, ox + r0, ox + r0, ox - r0};
                    int py[4] = {oy - r0, oy - r0, oy + r0, oy + r0};
                    size_t hi_rev = hs.size();

                    for (int t = 0; t < N; ++t) {
                        int h = N - t;
                        if (hi_rev > 0 && hs[hi_rev - 1] == h) {
                            --hi_rev;
                            bool disj4 = true;
                            for (int a = 0; a < 4; ++a)
                                for (int b = a + 1; b < 4; ++b)
                                    if (px[a] == px[b] && py[a] == py[b]) disj4 = false;
                            if (disj4) sD4[hi_rev] += 1.0;

                            for (int k = 0; k < 4; ++k) {
                                int i0 = k, i1 = (k + 1) & 3, i2 = (k + 3) & 3;
                                int64_t ux = (int64_t)px[i1] - px[i0];
                                int64_t uy = (int64_t)py[i1] - py[i0];
                                int64_t vx = (int64_t)px[i2] - px[i0];
                                int64_t vy = (int64_t)py[i2] - py[i0];
                                int64_t A = ux * vy - uy * vx;
                                bool d01 = (px[i0] != px[i1] || py[i0] != py[i1]);
                                bool d02 = (px[i0] != px[i2] || py[i0] != py[i2]);
                                bool d12 = (px[i1] != px[i2] || py[i1] != py[i2]);
                                double Ad = (double)A;
                                sA[hi_rev] += Ad;
                                sAbs[hi_rev] += std::fabs(Ad);
                                if (A > 0) { sPos[hi_rev] += 1.0; sAbsP[hi_rev] += Ad; }
                                else if (A < 0) { sNeg[hi_rev] += 1.0; sAbsN[hi_rev] += -Ad; }
                                if (A != 0) sNZ[hi_rev] += 1.0;
                                if (d01 && d02 && d12) sD3[hi_rev] += 1.0;
                                if (d01) sD2[hi_rev] += 1.0;
                            }
                            if (cidx == 0) {
                                double proj = 0.25 * (
                                    ((L - px[0]) + (L - py[0])) +
                                    ((px[1] - L) + (L - py[1])) +
                                    ((px[2] - L) + (py[2] - L)) +
                                    ((L - px[3]) + (py[3] - L))
                                ) / (2.0 * (double)r0);
                                sProj[hi_rev] = proj;
                            }
                        }
                        const int16_t* dx_row = step_dx.data() + (size_t)t * S2;
                        const int16_t* dy_row = step_dy.data() + (size_t)t * S2;
                        for (int k = 0; k < 4; ++k) {
                            if (px[k] <= 2 || px[k] >= S - 3 || py[k] <= 2 || py[k] >= S - 3) l_bhits++;
                            int idx = py[k] * S + px[k];
                            px[k] += (int)dx_row[idx];
                            py[k] += (int)dy_row[idx];
                        }
                    }
                }

                double inv4c = 1.0 / (4.0 * (double)ncenters);
                double invc = 1.0 / (double)ncenters;
                for (size_t hi = 0; hi < hs.size(); ++hi) {
                    double mA = sA[hi] * inv4c;
                    double mAbs = sAbs[hi] * inv4c;
                    double mD3 = sD3[hi] * inv4c;
                    double mD2 = sD2[hi] * inv4c;
                    double mD4 = sD4[hi] * invc;
                    SampleAcc& st = l_acc[ri][hi];
                    st.sum_A += mA;       st.sum_A2 += mA * mA;
                    st.sum_absA += mAbs;  st.sum_absA2 += mAbs * mAbs;
                    st.sum_pos += sPos[hi] * inv4c;
                    st.sum_neg += sNeg[hi] * inv4c;
                    st.sum_disj3 += mD3;  st.sum_disj3_2 += mD3 * mD3;
                    st.sum_disj2 += mD2;  st.sum_disj2_2 += mD2 * mD2;
                    st.sum_disj4 += mD4;  st.sum_disj4_2 += mD4 * mD4;
                    st.sum_nz += sNZ[hi] * inv4c;
                    st.sum_absA_pos += sAbsP[hi] * inv4c;
                    st.sum_absA_neg += sAbsN[hi] * inv4c;
                    st.sum_X1 += sProj[hi];
                }
            }
        }

        #pragma omp critical
        {
            boundary_hits += l_bhits;
            clamp_hits += l_chits;
            for (size_t i = 0; i < cal_hs.size(); ++i) {
                sum_T[i] += l_sum_T[i];
                sum_T2[i] += l_sum_T2[i];
                sum_W2[i] += l_sum_W2[i];
            }
            for (size_t ri = 0; ri < r0s.size(); ++ri)
                for (size_t hi = 0; hi < hs.size(); ++hi)
                    acc[ri][hi].add(l_acc[ri][hi]);
        }
    }

    std::printf("# boundary_hits=%lld, clamp_hits=%lld\n",
                (long long)boundary_hits, (long long)clamp_hits);

    std::vector<double> m_cal(cal_hs.size()), a_cal(cal_hs.size()), W_cal(cal_hs.size());
    for (size_t i = 0; i < cal_hs.size(); ++i) {
        m_cal[i] = sum_T[i] / samples;
        double v = sum_T2[i] / samples - m_cal[i] * m_cal[i];
        a_cal[i] = std::sqrt(std::max(0.0, v));
        W_cal[i] = std::sqrt(sum_W2[i] / samples);
    }
    double aN = a_cal.back(), WN = W_cal.back();

    std::printf("\n=== CALIBRATION (N=%d) ===\n", N);
    std::printf("%5s %10s %10s %10s %10s %10s\n", "h", "E[T_h]/h", "a(h)", "W(h)", "q(h)", "W/sqrt(ha)");
    for (size_t i = 0; i < cal_hs.size(); ++i) {
        int h = cal_hs[i];
        std::printf("%5d %10.5f %10.5f %10.5f %10.5f %10.5f\n",
                    h, m_cal[i] / h, a_cal[i], W_cal[i], a_cal[i] / aN,
                    (a_cal[i] > 0 ? W_cal[i] / std::sqrt((double)h * a_cal[i]) : 0.0));
    }

    std::printf("\n=== EFFECTIVE chi_eff, xi_eff, and b(h)=2E[T_h]-E[T_{2h}] ===\n");
    for (int h = 2; 2 * h <= N; h *= 2) {
        int i1 = h_to_cal[h], i2 = h_to_cal[2 * h];
        if (i1 >= 0 && i2 >= 0) {
            double chi = (a_cal[i1] > 0) ? std::log(a_cal[i2] / a_cal[i1]) / std::log(2.0) : 0.0;
            double xi = (W_cal[i1] > 0) ? std::log(W_cal[i2] / W_cal[i1]) / std::log(2.0) : 0.0;
            double bh = 2.0 * m_cal[i1] - m_cal[i2];
            std::printf("h=%4d->%4d: chi=%.4f, xi=%.4f, (1+chi)/2=%.4f, b(h)=%.5f, b(h)/a(h)=%.4f\n",
                        h, 2 * h, chi, xi, 0.5 * (1.0 + chi), bh, (a_cal[i1] > 0 ? bh / a_cal[i1] : 0.0));
        }
    }

    std::ofstream csv;
    if (!csv_path.empty()) {
        csv.open(csv_path);
        csv << "N,c_quad,samples,r0,r0_over_WN,h,frac,a_h,W_h,q_h,E_Z_over_frac,"
            << "E_A_over_h2A,SE_A_over_h2A,E_absA_over_EA,p3,SE_p3,p_neg_over_p3,"
            << "Aneg_over_Apos,cond_absA_over_W2,p2,SE_p2,p4,SE_p4\n";
    }

    for (size_t ri = 0; ri < r0s.size(); ++ri) {
        int r0 = r0s[ri];
        double A0 = 4.0 * r0 * r0;
        std::printf("\n=== TRIANGLE r0=%d (r0/W(N)=%.3f, 2*Area=%.0f) ===\n", r0, r0 / WN, A0);
        std::printf("%4s %6s %7s %7s %11s %9s %8s %7s %7s %7s %8s %8s\n",
                    "h", "h/N", "q(h)", "EZ/f", "E[A]/h2A", "E|A|/EA", "p3_disj",
                    "p-/p3", "A-/A+", "E|A|/pW2", "p2_disj", "p4_disj");
        for (size_t hi = 0; hi < hs.size(); ++hi) {
            int h = hs[hi];
            double frac = (double)h / N;
            double qh = a_cal[hi] / aN;
            double Wh = W_cal[hi];
            const SampleAcc& st = acc[ri][hi];
            double mA = st.sum_A / samples;
            double mAbs = st.sum_absA / samples;
            double seA = std::sqrt(std::max(0.0, st.sum_A2 / samples - mA * mA) / samples);
            double p3 = st.sum_disj3 / samples;
            double seP3 = std::sqrt(std::max(0.0, st.sum_disj3_2 / samples - p3 * p3) / samples);
            double p2 = st.sum_disj2 / samples;
            double seP2 = std::sqrt(std::max(0.0, st.sum_disj2_2 / samples - p2 * p2) / samples);
            double p4 = st.sum_disj4 / samples;
            double seP4 = std::sqrt(std::max(0.0, st.sum_disj4_2 / samples - p4 * p4) / samples);
            double pneg = st.sum_neg / samples;
            double predA = frac * frac * A0;
            double ratio_abs = (mA > 1e-12) ? (mAbs / mA) : -1.0;
            double aneg_apos = (st.sum_absA_pos > 1e-12) ? (st.sum_absA_neg / st.sum_absA_pos) : 0.0;
            double condA_W2 = (p3 > 1e-12 && Wh > 0) ? ((mAbs / p3) / (Wh * Wh)) : 0.0;
            double ez_f = (st.sum_X1 / samples) / frac;

            std::printf("%4d %6.4f %7.4f %7.4f %6.3f±%.2f %9.4f %8.5f %7.4f %7.4f %7.2f %8.5f %8.5f\n",
                        h, frac, qh, ez_f, mA / predA, seA / predA, ratio_abs, p3,
                        (p3 > 0 ? pneg / p3 : 0.0), aneg_apos, condA_W2, p2, p4);

            if (csv.is_open()) {
                csv << N << "," << c_quad << "," << samples << "," << r0 << "," << (r0 / WN) << ","
                    << h << "," << frac << "," << a_cal[hi] << "," << Wh << "," << qh << "," << ez_f << ","
                    << (mA / predA) << "," << (seA / predA) << "," << ratio_abs << ","
                    << p3 << "," << seP3 << "," << (p3 > 0 ? pneg / p3 : 0.0) << ","
                    << aneg_apos << "," << condA_W2 << "," << p2 << "," << seP2 << ","
                    << p4 << "," << seP4 << "\n";
            }
        }
    }
    return 0;
}
