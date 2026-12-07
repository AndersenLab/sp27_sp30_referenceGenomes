#!/bin/bash

#SBATCH -J picard	               	# Job name
#SBATCH -A eande106_bigmem                     # Allocation name
#SBATCH -p bigmem                     # Partition/Queue name
#SBATCH -t 48:00:00                     # Job walltime/duration (hh:mm:ss)
#SBATCH --mem=160G
#SBATCH -N 1                            # Number of nodes
#SBATCH -c 4                           # Number of cores

source activate picard

# Supply species number "27" or "30" as first argument, and strain ID "ECA211" or "DF5152" as the second argument
workdir="../../processed_data/read_aln/sp${1}"

picard AddOrReplaceReadGroups \
  I=$workdir/HiC_sp_${1}_alignment.sorted.bam \
  O=$workdir/HiC_sp_${1}_alignment.sorted.RG.bam \
  RGID=${2}_HiC \
  RGLB=HiC \
  RGPL=ILLUMINA \
  RGPU=${2}_HiC \
  RGSM=$2 \
  VALIDATION_STRINGENCY=SILENT

export TMPDIR=/scratch4/eande106/Lance/picard_tmp/${SLURM_JOB_ID}
mkdir -p $TMPDIR

picard -Xmx150g MarkDuplicates \
  I=$workdir/HiC_sp_${1}_alignment.sorted.RG.bam \
  O=$workdir/HiC_sp_${1}_alignment.markedDUP.bam \
  M=$workdir/HiC_sp_${1}_alignment.Picard_dup_metrics.txt \
  REMOVE_DUPLICATES=false \
  ASSUME_SORTED=true \
  VALIDATION_STRINGENCY=SILENT \
  CREATE_INDEX=true \
  TMP_DIR=$TMPDIR
