| Weak scaling performance, Free benchmark, EPYC 7763, 1M particles/node
| Performance in millions of particle-timesteps / second / node
|

+-------+------------------------------------+--+
| Nodes | EPYC 7763                          |  |
+-------+------------------------------------+--+
| 1     | 1762 (Kokkos/OMP,mpi=16,thread=8)  |  |
+-------+------------------------------------+--+
| 2     | 1577 (Kokkos/OMP,mpi=16,thread=8)  |  |
+-------+------------------------------------+--+
| 4     | 1477 (Kokkos/OMP,mpi=16,thread=8)  |  |
+-------+------------------------------------+--+
| 8     | 1258 (Kokkos/OMP,mpi=16,thread=8)  |  |
+-------+------------------------------------+--+
| 16    | 976.4 (Kokkos/OMP,mpi=16,thread=8) |  |
+-------+------------------------------------+--+
| 32    | 751.3 (Kokkos/OMP,mpi=16,thread=8) |  |
+-------+------------------------------------+--+

|
| Run commands and logfile links for column EPYC 7763
|

+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 1  | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 1 -n 16 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 40 -v y 50 -v z 50 -v statsevery 100 -v seed 12347 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=1.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=1.mpi=16.thread=8>`_        |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 2  | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 2 -n 32 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 50 -v y 50 -v z 80 -v statsevery 100 -v seed 12346 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=2.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=2.mpi=16.thread=8>`_        |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 4  | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 4 -n 64 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 50 -v y 80 -v z 100 -v statsevery 100 -v seed 12346 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=4.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=4.mpi=16.thread=8>`_       |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 8  | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 8 -n 128 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 80 -v y 100 -v z 100 -v statsevery 100 -v seed 12345 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=8.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=8.mpi=16.thread=8>`_     |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 16 | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 16 -n 256 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 100 -v y 125 -v z 128 -v statsevery 100 -v seed 12345 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=16.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=16.mpi=16.thread=8>`_ |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
| 32 | OMP\_NUM\_THREADS=8 OMP\_PROC\_BIND=spread OMP\_PLACES=threads srun -N 32 -n 512 --ntasks-per-node=16 -c 16 --cpu-bind=cores spa -in in.free.2026 -screen none -v x 125 -v y 160 -v z 160 -v statsevery 100 -v seed 12345 -k on t 8 -sf kk -log `log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos\_omp.kind=weak.size=1M.node=32.mpi=16.thread=8 <log.sparta.date=24Sep25.model=free.machine=perlmutter.pkg=kokkos_omp.kind=weak.size=1M.node=32.mpi=16.thread=8>`_ |
+----+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+
