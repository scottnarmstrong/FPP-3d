// parabolic_triangles_v2.cpp
// Exact 9-passage-time matching gap test (triangles.tex Theorem A, Corollary 1.1, Eq. (3.11))
// on the exact shear-invariant 2+1D parabolic Gaussian directed polymer.
//
// Changes from parabolic_triangles.cpp (kept unchanged for reproducibility), per FOLLOWUP_PLAN.md:
//   A. Exact self-calibration: a_cal(t) = sd(T_t) at zero displacement for every t = 1..N
//      (read after the min-convolution and before the layer-t noise, i.e. t-1 noise layers,
//      matching parabolic_area.cpp), W_ref(t) = 0.750 sqrt(t a_cal(t)), and
//      a_true(ry) = a_cal(r_eff) where W_ref(r_eff) = 2 ry. Replaces the saturating a_eff(ry).
//   B. Records all five nonidentity permutation gaps, so after the run it computes
//      clip = min(1, Gamma_+/a), Eq. (3.11) vol = min(b1 b2, b4^2, b5^2) at scales
//      a = lambda a_true (lambda = 0.5, 1, 2), and the calibration-free unclipped
//      E[Gamma_+]/a(N) and E[1{Gamma>0} min(g1 g2, g4^2, g5^2)]/a(N)^2.
//   C. True coupled narrow mode (theta = 1): d_src = ry for every ry, with all ry sharing
//      the same noise.
//   Seeds depend only on the sample index, so results do not depend on the thread count.
//
// Usage:
//   ./parabolic_triangles_v2 <N> <samples> [c_quad=0.25] [mode_or_d=0] [seed=777] [csv_out=""]
//     mode_or_d == 0  : wide (theta=0), d_src = max(2, round(w_est))
//     mode_or_d  > 0  : fixed d_src = mode_or_d
//     mode_or_d == -1 : coupled narrow (theta=1), d_src = ry
//   With csv_out, the calibration table a_cal(t), W_ref(t) is also written to <csv_out minus .csv>_cal.csv.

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
    inline double uniform() { return (next() >> 11) * (1.0 / 9007199254740992.0); }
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

static inline void min_conv_1d(const double* in, int stride_in, double* out, int stride_out,
                               int S, double inv2c, double c, int* v, double* z) {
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

// Five raw nonidentity gaps (sum along pi minus identity), not divided by any scale.
struct Gaps {
    double Gamma;      // min over the five
    double gt[3];      // transpositions, sorted ascending
    double gc[2];      // 3-cycles
    int best_p;        // argmin over all 6 (0 = id, 1..2 = even 3-cycle, 3..5 = odd transposition)
};

static inline Gaps compute_gaps(const double M[3][3]) {
    Gaps G;
    double id_val = M[0][0] + M[1][1] + M[2][2];
    G.gc[0] = M[0][1] + M[1][2] + M[2][0] - id_val;  // p=1 {1,2,0}
    G.gc[1] = M[0][2] + M[1][0] + M[2][1] - id_val;  // p=2 {2,0,1}
    G.gt[0] = M[0][0] + M[1][2] + M[2][1] - id_val;  // p=3 {0,2,1}
    G.gt[1] = M[0][1] + M[1][0] + M[2][2] - id_val;  // p=4 {1,0,2}
    G.gt[2] = M[0][2] + M[1][1] + M[2][0] - id_val;  // p=5 {2,1,0}
    const double vals[6] = {0.0, G.gc[0], G.gc[1], G.gt[0], G.gt[1], G.gt[2]};
    G.best_p = 0;
    double best = 0.0;
    for (int p = 1; p < 6; ++p)
        if (vals[p] < best) { best = vals[p]; G.best_p = p; }
    G.Gamma = std::min(std::min(G.gc[0], G.gc[1]), std::min(G.gt[0], std::min(G.gt[1], G.gt[2])));
    std::sort(G.gt, G.gt + 3);
    return G;
}

struct Tuple { double Gamma, gt0, gt1, gc0, gc1; };

struct Acc {
    double n_pos = 0, n_odd = 0, n_even = 0;
    std::vector<Tuple> pos;
};

// Welford accumulator for the self-calibration
struct Welford {
    double n = 0, mean = 0, m2 = 0;
    inline void add(double x) { n += 1; double d = x - mean; mean += d / n; m2 += d * (x - mean); }
    inline void merge(const Welford& o) {
        if (o.n == 0) return;
        double nt = n + o.n, d = o.mean - mean;
        mean += d * o.n / nt;
        m2 += o.m2 + d * d * n * o.n / nt;
        n = nt;
    }
    double var() const { return n > 1 ? m2 / n : 0.0; }
};

int main(int argc, char** argv) {
    int N = (argc > 1) ? std::atoi(argv[1]) : 128;
    int samples = (argc > 2) ? std::atoi(argv[2]) : 2000;
    double c_quad = (argc > 3) ? std::atof(argv[3]) : 0.25;
    int mode_arg = (argc > 4) ? std::atoi(argv[4]) : 0;
    uint64_t seed_base = (argc > 5) ? std::strtoull(argv[5], nullptr, 10) : 777ULL;
    std::string csv_path = (argc > 6) ? argv[6] : "";

    const bool narrow = (mode_arg == -1);
    if (mode_arg < -1) { std::fprintf(stderr, "mode_or_d must be >= -1\n"); return 1; }
    const char* mode_name = narrow ? "narrow" : (mode_arg == 0 ? "wide" : "fixed");

    double w_est = (0.35 / std::sqrt(c_quad)) * std::pow((double)N, 0.62);
    int d_fixed = narrow ? 0 : ((mode_arg > 0) ? mode_arg : std::max(2, (int)std::round(w_est)));

    std::vector<int> r_ys;
    int L;
    if (narrow) {
        // Plan: {2,3,4,6,8,12} at N=128, {2,3,4,6,8,12,16} at N=256; i.e. ry <= 0.85 w_est.
        for (int r : {2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64})
            if (r <= 0.85 * w_est) r_ys.push_back(r);
        L = (int)std::ceil(4.2 * w_est) + r_ys.back() + 12;
    } else {
        L = std::max(36, (int)std::ceil(4.2 * w_est) + d_fixed + 12);
        for (int r = 1; r <= std::max(4, (int)(1.8 * w_est)); r *= 2) {
            if (r < L - 6) r_ys.push_back(r);
            if (3 * r / 2 < L - 6 && (3 * r) % 2 == 0) r_ys.push_back(3 * r / 2);
        }
        std::sort(r_ys.begin(), r_ys.end());
        r_ys.erase(std::unique(r_ys.begin(), r_ys.end()), r_ys.end());
    }
    const int K = (int)r_ys.size();
    const int S = 2 * L + 1;
    const int S2 = S * S;
    const double inv2c = 0.5 / c_quad;

    // Source groups: wide/fixed has one group shared by every ry; narrow has one group per ry.
    const int G = narrow ? K : 1;
    std::vector<int> gsx(3 * G), gsy(3 * G);
    for (int g = 0; g < G; ++g) {
        int d = narrow ? r_ys[g] : d_fixed;
        gsx[3 * g + 0] = L - d; gsy[3 * g + 0] = L - d;
        gsx[3 * g + 1] = L + d; gsy[3 * g + 1] = L - d;
        gsx[3 * g + 2] = L - d; gsy[3 * g + 2] = L + d;
    }
    const int cal_idx = gsy[0] * S + gsx[0];

    int nthreads = 1;
#ifdef _OPENMP
    nthreads = omp_get_max_threads();
#endif

    std::printf("# 2+1D Parabolic Gaussian Triangles v2 (9-passage-time, Eq. (3.11), self-calibrated)\n");
    if (narrow)
        std::printf("# N=%d, samples=%d, c_quad=%.4f, mode=narrow (d_src=ry, %d groups, %d DP grids), w_est=%.1f, L=%d (grid %dx%d), threads=%d\n",
                    N, samples, c_quad, G, 3 * G, w_est, L, S, S, nthreads);
    else
        std::printf("# N=%d, samples=%d, c_quad=%.4f, mode=%s, d_src=%d (w_est=%.1f), L=%d (grid %dx%d), threads=%d\n",
                    N, samples, c_quad, mode_name, d_fixed, w_est, L, S, S, nthreads);
    std::fflush(stdout);

    std::vector<Acc> acc(K);
    std::vector<Welford> cal(N + 1);

    #pragma omp parallel
    {
        std::vector<Acc> l_acc(K);
        std::vector<Welford> l_cal(N + 1);
        const double INF = 1e200;
        std::vector<double> w_layer(S2), tmp(S2), nxt(S2);
        std::vector<std::vector<double>> dp(3 * G, std::vector<double>(S2, INF));
        std::vector<int> vbuf(S + 2);
        std::vector<double> zbuf(S + 3);

        #pragma omp for schedule(dynamic, 2)
        for (int s = 0; s < samples; ++s) {
            Xoshiro256 rng(seed_base + (uint64_t)(s + 1) * 0x9e3779b97f4a7c15ULL);
            for (int k = 0; k < 3 * G; ++k) {
                std::fill(dp[k].begin(), dp[k].end(), INF);
                dp[k][gsy[k] * S + gsx[k]] = 0.0;
            }
            for (int t = 1; t <= N; ++t) {
                bool add_w = (t < N);  // no endpoint noise at t = N
                if (add_w)
                    for (int i = 0; i < S2; ++i) w_layer[i] = rng.normal();
                for (int k = 0; k < 3 * G; ++k) {
                    for (int y = 0; y < S; ++y)
                        min_conv_1d(dp[k].data() + y * S, 1, tmp.data() + y * S, 1, S, inv2c, c_quad, vbuf.data(), zbuf.data());
                    for (int x = 0; x < S; ++x)
                        min_conv_1d(tmp.data() + x, S, nxt.data() + x, S, S, inv2c, c_quad, vbuf.data(), zbuf.data());
                    if (k == 0) l_cal[t].add(nxt[cal_idx]);  // t conv steps, t-1 noise layers
                    if (add_w)
                        for (int i = 0; i < S2; ++i) nxt[i] += w_layer[i];
                    dp[k].swap(nxt);
                }
            }

            for (int ri = 0; ri < K; ++ri) {
                int ry = r_ys[ri];
                int g = narrow ? ri : 0;
                int tx[3] = {L - ry, L + ry, L - ry};
                int ty[3] = {L - ry, L - ry, L + ry};
                double M[3][3];
                for (int i = 0; i < 3; ++i)
                    for (int j = 0; j < 3; ++j)
                        M[i][j] = dp[3 * g + i][ty[j] * S + tx[j]];
                Gaps gp = compute_gaps(M);
                if (gp.best_p >= 3) l_acc[ri].n_odd += 1;
                else if (gp.best_p >= 1) l_acc[ri].n_even += 1;
                if (gp.Gamma > 0.0) {
                    l_acc[ri].n_pos += 1;
                    l_acc[ri].pos.push_back({gp.Gamma, gp.gt[0], gp.gt[1], gp.gc[0], gp.gc[1]});
                }
            }
        }

        #pragma omp critical
        {
            for (int t = 0; t <= N; ++t) cal[t].merge(l_cal[t]);
            for (int ri = 0; ri < K; ++ri) {
                acc[ri].n_pos += l_acc[ri].n_pos;
                acc[ri].n_odd += l_acc[ri].n_odd;
                acc[ri].n_even += l_acc[ri].n_even;
                acc[ri].pos.insert(acc[ri].pos.end(), l_acc[ri].pos.begin(), l_acc[ri].pos.end());
            }
        }
    }

    // ---- Self-calibration ----
    std::vector<double> a_cal(N + 1, 0.0), W_ref(N + 1, 0.0);
    for (int t = 1; t <= N; ++t) {
        a_cal[t] = std::sqrt(cal[t].var());
        W_ref[t] = 0.750 * std::sqrt((double)t * a_cal[t]);
    }
    const double aN = a_cal[N], WN = W_ref[N];
    std::printf("# Self-calibration (t conv steps, t-1 noise layers; W_ref = 0.750 sqrt(t a_cal)):\n");
    std::printf("#   %5s %9s %9s %10s\n", "t", "a_cal", "W_ref", "E[T]/t");
    for (int t = 2; t <= N; t *= 2)
        std::printf("#   %5d %9.4f %9.4f %10.5f\n", t, a_cal[t], W_ref[t], cal[t].mean / t);
    std::printf("# a(N)=%.5f, W_ref(N)=%.4f\n\n", aN, WN);

    if (!csv_path.empty()) {
        std::string cal_path = csv_path;
        if (cal_path.size() > 4 && cal_path.substr(cal_path.size() - 4) == ".csv")
            cal_path = cal_path.substr(0, cal_path.size() - 4);
        cal_path += "_cal.csv";
        std::ofstream cf(cal_path);
        cf << "N,samples,t,a_cal,W_ref,E_T\n";
        for (int t = 1; t <= N; ++t)
            cf << N << "," << samples << "," << t << "," << a_cal[t] << "," << W_ref[t] << "," << cal[t].mean << "\n";
    }

    // r_eff solving W_ref(r) = w, by log-log interpolation on t >= 4; returns false if capped (w > W_ref(N)).
    auto solve_reff = [&](double w, double& r_eff, double& a_true) -> bool {
        const int t0 = 4;
        if (w < W_ref[t0]) {
            double sW = std::log(W_ref[8] / W_ref[4]) / std::log(2.0);
            double sa = std::log(a_cal[8] / a_cal[4]) / std::log(2.0);
            double lr = std::log((double)t0) + std::log(w / W_ref[t0]) / sW;
            r_eff = std::exp(lr);
            a_true = a_cal[t0] * std::exp(sa * (lr - std::log((double)t0)));
            return true;
        }
        if (w >= W_ref[N]) { r_eff = N; a_true = aN; return false; }
        int t = t0;
        while (t + 1 <= N && W_ref[t + 1] <= w) ++t;  // W_ref[t] <= w < W_ref[t+1]
        double l1 = std::log((double)t), l2 = std::log((double)(t + 1));
        double f = (std::log(w) - std::log(W_ref[t])) / (std::log(W_ref[t + 1]) - std::log(W_ref[t]));
        double lr = l1 + f * (l2 - l1);
        r_eff = std::exp(lr);
        a_true = std::exp(std::log(a_cal[t]) + f * (std::log(a_cal[t + 1]) - std::log(a_cal[t])));
        return true;
    };

    std::ofstream csv;
    if (!csv_path.empty()) {
        csv.open(csv_path);
        csv << "N,samples,c_quad,mode,d_src,aN,WN,ry,r_eff,rho,a_true,q_true,P_Gpos,SE_P_Gpos,E_clip,SE_E_clip,"
               "E_vol,SE_E_vol,E_vol_half,E_vol_dbl,E_Gpos_over_aN,SE_Gpos_over_aN,"
               "E_vol_unclip_over_aN2,SE_vol_unclip_over_aN2,P_odd,P_even_nonid\n";
    }

    struct Row { int ry; double rho, q, P, clip, vol, volh, vold, gpos, vunc; bool capped; };
    std::vector<Row> rows;
    std::printf("%4s %6s %7s %7s %8s %8s %9s %9s %9s %9s %9s %10s %10s %7s %7s\n",
                "ry", "rho", "r_eff", "a_true", "q_true", "P(G>0)", "E[clip]", "E[vol]", "E[vol/2]", "E[vol*2]",
                "EG+/aN", "Evu/aN2", "SE(Evu)", "P_odd", "P_even");
    const double inv_n = 1.0 / samples;
    for (int ri = 0; ri < K; ++ri) {
        int ry = r_ys[ri];
        double r_eff = 0, a_true = 0;
        bool ok = solve_reff(2.0 * ry, r_eff, a_true);
        double q_true = a_true / aN, rho = 2.0 * ry / WN;
        const double lam[3] = {0.5, 1.0, 2.0};
        double s_clip = 0, s_clip2 = 0, s_vol[3] = {0, 0, 0}, s_vol2 = 0;
        double s_g = 0, s_g2 = 0, s_vu = 0, s_vu2 = 0;
        for (const Tuple& tp : acc[ri].pos) {
            for (int li = 0; li < 3; ++li) {
                double as = lam[li] * a_true;
                double b1 = std::min(1.0, tp.gt0 / as), b2 = std::min(1.0, tp.gt1 / as);
                double b4 = std::min(1.0, tp.gc0 / as), b5 = std::min(1.0, tp.gc1 / as);
                double vol = std::min(b1 * b2, std::min(b4 * b4, b5 * b5));
                s_vol[li] += vol;
                if (li == 1) {
                    s_vol2 += vol * vol;
                    double cl = std::min(1.0, tp.Gamma / as);
                    s_clip += cl; s_clip2 += cl * cl;
                }
            }
            s_g += tp.Gamma; s_g2 += tp.Gamma * tp.Gamma;
            double vu = std::min(tp.gt0 * tp.gt1, std::min(tp.gc0 * tp.gc0, tp.gc1 * tp.gc1));
            s_vu += vu; s_vu2 += vu * vu;
        }
        auto se = [&](double s1, double s2) {
            double m = s1 * inv_n;
            return std::sqrt(std::max(0.0, s2 * inv_n - m * m) * inv_n);
        };
        double P = acc[ri].n_pos * inv_n;
        double seP = std::sqrt(std::max(0.0, P * (1 - P)) * inv_n);
        double clip = s_clip * inv_n, seclip = se(s_clip, s_clip2);
        double vol = s_vol[1] * inv_n, sevol = se(s_vol[1], s_vol2);
        double volh = s_vol[0] * inv_n, vold = s_vol[2] * inv_n;
        double gpos = s_g * inv_n / aN, segpos = se(s_g, s_g2) / aN;
        double vunc = s_vu * inv_n / (aN * aN), sevunc = se(s_vu, s_vu2) / (aN * aN);
        double podd = acc[ri].n_odd * inv_n, peven = acc[ri].n_even * inv_n;
        rows.push_back({ry, rho, q_true, P, clip, vol, volh, vold, gpos, vunc, !ok});
        std::printf("%4d %6.3f %7.2f %7.4f %8.5f %8.5f %9.6f %9.6f %9.6f %9.6f %9.6f %10.3e %10.3e %7.4f %7.4f%s\n",
                    ry, rho, r_eff, a_true, q_true, P, clip, vol, volh, vold, gpos, vunc, sevunc, podd, peven,
                    ok ? "" : "  [rho>1: r_eff capped at N]");
        if (csv.is_open()) {
            csv << N << "," << samples << "," << c_quad << "," << mode_name << "," << (narrow ? ry : d_fixed) << ","
                << aN << "," << WN << "," << ry << "," << r_eff << "," << rho << "," << a_true << "," << q_true << ","
                << P << "," << seP << "," << clip << "," << seclip << "," << vol << "," << sevol << ","
                << volh << "," << vold << "," << gpos << "," << segpos << "," << vunc << "," << sevunc << ","
                << podd << "," << peven << "\n";
        }
    }

    std::printf("\n=== LOCAL DOUBLING SLOPES (ry -> 2*ry) ===\n");
    std::printf("Note: j_X = dlog(E[X])/dlog(q_true); s_G = dlog(E[G+]/aN)/dlog(rho); s_vu = dlog(E[vol_unclip]/aN^2)/dlog(rho).\n");
    std::printf("      Ceilings: wide j_max = (1-chi)/chi ~ 3.143, narrow 2/chi ~ 8.286. Unclipped wide: 4 alpha ~ 1.556 (j=3), ceiling 2.\n");
    auto lr = [](double a, double b) { return (a > 0 && b > 0) ? std::log(b / a) : NAN; };
    for (int i = 0; i < K; ++i)
        for (int j = i + 1; j < K; ++j) {
            if (rows[j].ry != 2 * rows[i].ry) continue;
            double dq = lr(rows[i].q, rows[j].q);
            double alpha = dq / std::log(2.0);
            std::printf("ry=%2d->%2d (rho %.3f->%.3f): alpha_true=%.4f j_clip=%.3f j_vol=%.3f j_vol_half=%.3f j_vol_dbl=%.3f j_prob=%.3f s_G=%.3f s_vu=%.3f%s\n",
                        rows[i].ry, rows[j].ry, rows[i].rho, rows[j].rho, alpha,
                        lr(rows[i].clip, rows[j].clip) / dq, lr(rows[i].vol, rows[j].vol) / dq,
                        lr(rows[i].volh, rows[j].volh) / dq, lr(rows[i].vold, rows[j].vold) / dq,
                        lr(rows[i].P, rows[j].P) / dq,
                        lr(rows[i].gpos, rows[j].gpos) / std::log(2.0), lr(rows[i].vunc, rows[j].vunc) / std::log(2.0),
                        (rows[i].capped || rows[j].capped) ? "  [capped]" : "");
        }
    return 0;
}
