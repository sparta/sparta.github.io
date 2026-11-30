| Weak scaling performance, Sphere benchmark, EPYC 7763, 1M particles/node
| Performance in millions of particle-timesteps / second / node
|

+-------+------------------------------------+--+
| Nodes | EPYC 7763                          |  |
+-------+------------------------------------+--+
| 1     | 1475 (Kokkos/OMP,mpi=32,thread=4)  |  |
+-------+------------------------------------+--+
| 2     | 1362 (Kokkos/OMP,mpi=32,thread=4)  |  |
+-------+------------------------------------+--+
| 4     | 1073 (Kokkos/OMP,mpi=32,thread=4)  |  |
+-------+------------------------------------+--+
| 8     | 978.9 (Kokkos/OMP,mpi=32,thread=4) |  |
+-------+------------------------------------+--+
| 16    | 859.6 (Kokkos/OMP,mpi=32,thread=4) |  |
+-------+------------------------------------+--+
| 32    | 631 (Kokkos/OMP,mpi=32,thread=4)   |  |
+-------+------------------------------------+--+

|
| Run commands and logfile links for column EPYC 7763
|

+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 1  | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 1 -n 32 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 40 -v y 50 -v z 50 -v seed 12346 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=1.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=1.mpi=32.thread=4>`_         |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 2  | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 2 -n 64 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 50 -v y 50 -v z 80 -v seed 12347 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=2.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=2.mpi=32.thread=4>`_         |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 4  | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 4 -n 128 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 50 -v y 80 -v z 100 -v seed 12347 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=4.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=4.mpi=32.thread=4>`_       |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 8  | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 8 -n 256 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 80 -v y 100 -v z 100 -v seed 12345 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=8.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=8.mpi=32.thread=4>`_      |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 16 | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 16 -n 512 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 100 -v y 125 -v z 128 -v seed 12345 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=16.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=16.mpi=32.thread=4>`_  |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 32 | OMP\_NUM\_THREADS=4 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 32 -n 1024 --ntasks-per-node=32 -c 8 --cpu-bind=cores spa -in in.sphere.2026 -screen none -v x 125 -v y 160 -v z 160 -v seed 12345 -k on t 4 -sf kk -log `log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=32.mpi=32.thread=4 <log.sparta.date=24Sep25.model=sphere.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=32.mpi=32.thread=4>`_ |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
