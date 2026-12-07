#!/bin/bash

#SBATCH -J bwa_hic                 # Job name
#SBATCH -A eande106_bigmem             # Allocation name
#SBATCH -p bigmem                     # Partition/Queue name
#SBATCH -t 48:00:00                     # Job walltime/duration (hh:mm:ss)
#SBATCH -N 1                            # Number of nodes
#SBATCH -c 4                           # Number of cores

output="../../processed_data/read_aln/sp${1}"
mkdir -p $output
bwa_mem2="/vast/eande106/projects/Lance/THESIS_WORK/assemblies/CGC2_HiC/software/bwa_mem2/bwa-mem2-2.2.1_x64-linux/bwa-mem2"

if [[ $1 == "27" ]]; then
	asm="../../processed_data/asm/ECA211.20260208.inbred.wONT.blobFiltered.fa"
	r1="../../data/reads/ECA211_hic_r1.fastq.gz"
	r2="../../data/reads/ECA211_hic_r2.fastq.gz"
elif [[ $1 == "30" ]]; then 
	asm="../../processed_data/asm/DF5152.20260208.inbred.wONT.blobFiltered.fa"
	r1="../../data/reads/DF5152_hic_r1.fastq.gz"
	r2="../../data/reads/DF5152_hic_r2.fastq.gz"
else
	echo "Provide argument '27' or '30'"
fi

# Alignment of Hi-C seq data to contiguous assembly
$bwa_mem2 index $asm
$bwa_mem2 mem -t 4 -5 -S -P $asm $r1 $r2 | samtools view -@ 4 -b | samtools sort -@ 4 -o $output/HiC_sp_${1}_alignment.sorted.bam
