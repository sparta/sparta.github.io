#!/bin/bash
# Build SPARTA as for the 2026 benchmark results (perlmutter, alpine).
#
#   bash build_sparta.sh MACHINE [SPARTA_SRC] [BUILD_DIR]
#   MACHINE: perlmutter-gpu | perlmutter-cpu-omp | perlmutter-cpu-mpi | alpine-h200 | alpine-rtx6000 | alpine-l40
#
# SPARTA git af66be394ef31c63a76781ae6c5dd7854a3b5d1d (24 Sep 2025), bundled Kokkos 5.0.2, CMake
# presets from cmake/presets, CMAKE_BUILD_TYPE=Release, -O3.  The executable is BUILD_DIR/src/spa_*.
# Module names are those of the two systems in November 2026.
#
# Perlmutter note: the CPU builds were made with the GPU modules of the login environment still
# loaded (craype-accel-nvidia80, cudatoolkit), as recorded in the build logs; unload them for a
# clean CPU build (the timings did not depend on it as far as we know).
set -euo pipefail
MACHINE="${1:?machine}"
SRC="${2:-$PWD/sparta}"
BUILD="${3:-$PWD/build-${MACHINE}}"
git -C "${SRC}" checkout af66be394ef31c63a76781ae6c5dd7854a3b5d1d

ARCH=()
EXTRA=()
case "${MACHINE}" in
  perlmutter-gpu)
    module load PrgEnv-gnu cudatoolkit craype-accel-nvidia80 cray-mpich cmake   # PrgEnv-gnu/8.7.0, cudatoolkit/13.2, cray-mpich/9.1.0
    PRESET=kokkos_cuda; ARCH=(-D Kokkos_ARCH_AMPERE80=ON -D Kokkos_ARCH_ZEN3=ON); EXTRA=(-D MPI_CXX_COMPILER=CC) ;;
  perlmutter-cpu-omp)
    module load PrgEnv-gnu cray-mpich cmake
    PRESET=kokkos_omp; ARCH=(-D Kokkos_ARCH_ZEN3=ON); EXTRA=(-D CMAKE_CXX_COMPILER=CC -D CMAKE_C_COMPILER=cc) ;;
  perlmutter-cpu-mpi)
    module load PrgEnv-gnu cray-mpich cmake
    PRESET=mpi; EXTRA=(-D CMAKE_CXX_COMPILER=CC -D CMAKE_C_COMPILER=cc) ;;
  alpine-h200|alpine-rtx6000|alpine-l40)
    # CUDA 12.8 toolkit (Blackwell needs >= 12.8; we used a local install of the runfile toolkit)
    module load gcc/14.2.0 cmake openmpi/5.0.6
    : "${CUDA_ROOT:?set CUDA_ROOT to a CUDA 12.8 toolkit}"
    export PATH="${CUDA_ROOT}/bin:${PATH}"
    EXTRA=(-D "CUDAToolkit_ROOT=${CUDA_ROOT}")
    PRESET=kokkos_cuda
    case "${MACHINE}" in
      alpine-h200)    ARCH=(-D Kokkos_ARCH_HOPPER90=ON) ;;
      alpine-rtx6000) ARCH=(-D Kokkos_ARCH_BLACKWELL120=ON) ;;
      alpine-l40)     ARCH=(-D Kokkos_ARCH_ADA89=ON) ;;
    esac ;;
  *) echo "unknown machine ${MACHINE}"; exit 1 ;;
esac

cmake -S "${SRC}/cmake" -B "${BUILD}" -C "${SRC}/cmake/presets/${PRESET}.cmake" \
  -D CMAKE_BUILD_TYPE=Release -D CMAKE_CXX_FLAGS="-O3" "${ARCH[@]}" "${EXTRA[@]}"
cmake --build "${BUILD}" -j 16
ls -l "${BUILD}"/src/spa_*
