#!/usr/bin/env bash
# Build and run the README "Recommended Run Plan" on this Mac.
# Usage:  ./run_plan.sh build | 1 | 2 | 3 | all
#   build : compile the three programs (Apple Clang + Homebrew libomp)
#   1     : Stage 1 sanity & scaling sweep   (~2-4 min)
#   2     : Stage 2 deep asymptotic runs     (~15-30 min, up to ~5.5 GB RAM)
#   3     : Stage 3 analyze whatever CSVs exist in out/
#   v2    : FOLLOWUP_PLAN.md Stages A+B (parabolic_triangles_v2)
#   all   : build, 1, 2, 3
# Each run's stdout goes to out/<name>.log as well as the terminal.
set -euo pipefail
cd "$(dirname "$0")"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-16}"
mkdir -p out

build() {
  local SDK OMP
  SDK=$(xcrun --show-sdk-path)
  OMP=$(brew --prefix libomp)
  # -nostdinc++ -isystem ...: works around a stale, partial
  # /Library/Developer/CommandLineTools/usr/include/c++/v1 on this machine that
  # shadows the SDK's libc++ headers ("'algorithm' file not found").
  for p in parabolic_area parabolic_stars parabolic_triangles parabolic_triangles_v2; do
    echo "building $p"
    clang++ -O3 -std=c++17 -nostdinc++ -isystem "$SDK/usr/include/c++/v1" \
      -Xpreprocessor -fopenmp -I"$OMP/include" "$p.cpp" -L"$OMP/lib" -lomp -o "$p"
  done
}

run() { # run <logname> <cmd...>
  local name=$1; shift
  echo ">>> [$(date +%H:%M:%S)] $*"
  { time "$@"; } 2>&1 | tee "out/$name.log"
}

stage1() {
  run stars_S128     ./parabolic_stars 128 800 150 0.25 0.04 101 out/stars_S128.csv
  run stars_S256     ./parabolic_stars 256 2000 80 0.25 0.025 102 out/stars_S256.csv
  run area_N128      ./parabolic_area 128 4000 0.25 0 42 out/area_N128.csv
  run area_N256      ./parabolic_area 256 3000 0.25 0 43 out/area_N256.csv
  run tri_N128_wide   ./parabolic_triangles 128 3000 0.25 0 777 out/tri_N128_wide.csv
  run tri_N128_narrow ./parabolic_triangles 128 3000 0.25 3 778 out/tri_N128_narrow.csv
}

stage2() {
  run area_N512      ./parabolic_area 512 2500 0.25 0 44 out/area_N512.csv
  run area_N1024     ./parabolic_area 1024 600 0.25 0 45 out/area_N1024.csv
  run stars_S256_v015 ./parabolic_stars 256 3000 150 0.25 0.015 103 out/stars_S256_v015.csv
  run tri_N256_wide  ./parabolic_triangles 256 2500 0.25 0 779 out/tri_N256_wide.csv
}

# FOLLOWUP_PLAN.md Stage A (wide) + Stage B (coupled narrow)
stagev2() {
  run tri2_N128_wide     ./parabolic_triangles_v2 128 5000 0.25 0 801 out/tri2_N128_wide.csv
  run tri2_N256_wide     ./parabolic_triangles_v2 256 4000 0.25 0 802 out/tri2_N256_wide.csv
  run tri2_N256_wide_d11 ./parabolic_triangles_v2 256 3000 0.25 11 803 out/tri2_N256_wide_d11.csv
  run tri2_N512_wide     ./parabolic_triangles_v2 512 2500 0.25 0 804 out/tri2_N512_wide.csv
  run tri2_N128_narrow   ./parabolic_triangles_v2 128 10000 0.25 -1 811 out/tri2_N128_narrow.csv
  run tri2_N256_narrow   ./parabolic_triangles_v2 256 6000 0.25 -1 812 out/tri2_N256_narrow.csv
}

stage3() {
  shopt -s nullglob
  local area=(out/area_N*.csv) stars=(out/stars_S*.csv) tri=(out/tri_N*.csv)
  local args=()
  ((${#area[@]}))  && args+=(--area "${area[@]}")
  ((${#stars[@]})) && args+=(--stars "${stars[@]}")
  ((${#tri[@]}))   && args+=(--triangles "${tri[@]}")
  ((${#args[@]})) || { echo "no CSVs in out/ yet"; return 1; }
  python3 analyze.py "${args[@]}" | tee out/analysis.txt
}

case "${1:-}" in
  build) build ;;
  1) stage1 ;;
  2) stage2 ;;
  3) stage3 ;;
  v2) stagev2 ;;
  all) build; stage1; stage2; stage3 ;;
  *) sed -n '2,11p' "$0"; exit 1 ;;
esac
