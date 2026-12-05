
#!/bin/bash
#EE282 Final Project Scripts

# Sebastian Gallego
# Homework 4
# PART 1: Summarize partitions of a genome assembly

# download the all-chromosomes fasta and md5checksum
wget -c "https://s3ftp.flybase.org/genomes/dmel/dmel_r6.69_FB2026_03/fasta/dmel-all-chromosome-r6.69.fasta.gz" 
wget -c "https://s3ftp.flybase.org/genomes/dmel/dmel_r6.69_FB2026_03/fasta/md5sum.txt" 

md5sum -c --ignore-missing md5sum.txt

# calculate total nucleotides, Ns, and total sequences for partition sequences at or below 100 kb
zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) <= 100000 {nt += length($seq)} END {print nt}'

zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) <= 100000 {n += gsub(/[Nn]/, "", $seq)} END {print n}'

zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) <= 100000 {count++} END {print count}'


# calculate total nucleotides, Ns, and total sequences for partition sequences > 100 kb
zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) > 100000 {nt += length($seq)} END {print nt}' 

zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) > 100000 {n += gsub(/[Nn]/, "", $seq)} END {print n}'

zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) > 100000 {count++} END {print count}'

zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) {count++} END {print count}'
