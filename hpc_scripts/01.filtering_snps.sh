#!/bin/bash 
#SBATCH -p compute 
#SBATCH -t 0-3 
#SBATCH -c 16 
#SBATCH --mem=32G 
#SBATCH --job-name=filtering_scores 
#SBATCH --output=filtering_scores_job.out 
#SBATCH --mail-type=END,FAIL 
#SBATCH --mail-user=elliottandrew.schmidt@oist.jp

### Environment ###
#DIR="./path/to/your/directory"

#cp /bucket/$DIR/gatk/gatk.vcf.gz /flash/$DIR/
#cp /bucket/$DIR/gatk/gatk.vcf.gz.tbi /flash/$DIR/ 

module use /apps/unit/RavasiU/.modulefiles
module load bioinfo-ugrp-modules

module load bcftools

#bcftools stats gatk.vcf.gz | grep "^SN" 
#
#bcftools filter -g 5 --threads 20 -O z gatk.vcf.gz -o gatk.indel5bp.vcf.gz 
#bcftools stats gatk.indel5bp.vcf.gz | grep "^SN"
#
#bcftools filter -e 'QD<2 | QUAL<30 | SOR>3 | FS>60 | MQ<40 | MQRankSum<-12.5 | ReadPosRankSum<-8' -O z gatk.indel5bp.vcf.gz  -o gatk.indel5b.hardfilter.vcf.gz

bcftools query -f '%QD\n' gatk.vcf.gz > QD_values.txt
bcftools query -f '%QUAL\n' gatk.vcf.gz > QUAL_values.txt
bcftools query -f '%SOR\n' gatk.vcf.gz > SOR_values.txt
bcftools query -f '%FS\n' gatk.vcf.gz > FS_values.txt
bcftools query -f '%MQ\n' gatk.vcf.gz > MQ_values.txt
bcftools query -f '%MQRankSum\n' gatk.vcf.gz > MQRankSum_values.txt
bcftools query -f '%ReadPosRankSum\n' gatk.vcf.gz > RPRS_values.txt  

bcftools query -f '%QD\n' gatk.indel5b.hardfilter.vcf.gz > QD_values_filter.txt
bcftools query -f '%QUAL\n' gatk.indel5b.hardfilter.vcf.gz > QUAL_values_filter.txt
bcftools query -f '%SOR\n' gatk.indel5b.hardfilter.vcf.gz > SOR_values_filter.txt
bcftools query -f '%FS\n' gatk.indel5b.hardfilter.vcf.gz > FS_values_filter.txt
bcftools query -f '%MQ\n' gatk.indel5b.hardfilter.vcf.gz > MQ_values_filter.txt
bcftools query -f '%MQRankSum\n' gatk.indel5b.hardfilter.vcf.gz > MQRankSum_values_filter.txt
bcftools query -f '%ReadPosRankSum\n' gatk.indel5b.hardfilter.vcf.gz > RPRS_values_filter.txt
