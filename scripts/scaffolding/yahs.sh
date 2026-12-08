#!/bin/bash

#SBATCH -J YaHS	               	# Job name
#SBATCH -A eande106_bigmem                     # Allocation name
#SBATCH -p bigmem                     # Partition/Queue name
#SBATCH -t 8:00:00                     # Job walltime/duration (hh:mm:ss)
#SBATCH -N 1                            # Number of nodes
#SBATCH -c 2                           # Number of cores

if [[ $1 == "27" ]]; then
	bam="../../processed_data/read_aln/sp27/HiC_sp_27_alignment.markedDUP.bam"
	asm="../../processed_data/asm/ECA211.20260208.inbred.wONT.blobFiltered.fa"
	outdir="../../processed_data/asm/scaffolds/sp27"
elif [[ $1 == "30" ]]; then
	bam="../../processed_data/read_aln/sp30/HiC_sp_30_alignment.markedDUP.bam"
        asm="../../processed_data/asm/DF5152.20260208.inbred.wONT.blobFiltered.fa"
        outdir="../../processed_data/asm/scaffolds/sp30"
else
	echo "provide either '27' or '30' as the argument"
fi

/vast/eande106/projects/Lance/THESIS_WORK/assemblies/CGC2_HiC/software/yahs/yahs $asm $bam -o $outdir/sp${1}_${2}_20261208.inbred.withONT.blobFiltered.yahs_scaffolded
