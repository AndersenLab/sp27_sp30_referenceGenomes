#!/bin/bash

#SBATCH -A eande106_bigmem
#SBATCH -p bigmem
#SBATCH -t 8:00:00
#SBATCH -N 1
#SBATCH -c 2

source activate /data/eande106/software/conda_envs/busco
out="../../processed_data/asm/scaffolds/$1/busco"

mkdir -p $out

busco -i $file -c 2 -m genome -l /vast/eande106/data/DBs/BUSCO/nematoda_odb12/ --out_path $out
