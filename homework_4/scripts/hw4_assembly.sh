#!/bin/bash
#EE282 Final Project Scripts
# Sebastian Gallego
# homework_4

# PART 3. 
# start an interactive session 
srun --cpus-per-task=16 --mem=32G --time=02:00:00 --pty bash

# begin assembly 
hifiasm -o iso1_assembly -t 16 /share/fscratch/class-ecoevo282/ISO_HiFi_Shukla2025.fasta.gz

# convert GFA to FASTA
awk '$1 == "S" {print ">" $2; print $3}' iso1_assembly.bp.p_ctg.gfa > iso1_assembly.bp.p_ctg.fasta

# count the number of contigs
# grep -c "^>" iso1_assembly.bp.p_ctg.fasta

# calculate N50
# contig length
# bioawk -c fastx '{print length($seq)}' iso1_assembly.bp.p_ctg.fasta > iso1_contig_lengths.txt

# total assembly length
# awk '{sum += $1} END {print sum}' iso1_contig_lengths_sorted.txt

awk '{sum += $1; if (sum >= 79563894) {print "N50 =", $1; exit}}' iso1_contig_lengths_sorted.txt

# download the scaffold file 
wget -O ISO1.r6.scaff.fa.gz \
https://ftp.ncbi.nlm.nih.gov/genomes/all/GCA/000/001/215/GCA_000001215.4_Release_6_plus_ISO1_MT/GCA_000001215.4_Release_6_plus_ISO1_MT_genomic.fna.gz

# flybase contig FASTA 
faSplitByN ISO1.r6.scaff.fa.gz ISO1.r6.ctg.fa 10

# count the contigs
grep -c "^>" ISO1.r6.ctg.fa

# generate sorted sequence file lengths
bioawk -c fastx '{print length($seq)}' ISO1.r6.ctg.fa \
| sort -nr > flybase_contig_lengths_sorted.txt

bioawk -c fastx '{print length($seq)}' <(gunzip -c ISO1.r6.scaff.fa.gz) \
| sort -nr > flybase_scaffold_lengths_sorted.txt

bioawk -c fastx '{print length($seq)}' \
/share/fscratch/class-ecoevo282/sgalleg4/ee282/homework_4/genome_assembly/iso1_assembly.bp.p_ctg.fasta \
| sort -nr > iso1_contig_lengths_sorted.txt

# verify sequence counts
wc -l iso1_contig_lengths_sorted.txt \
flybase_contig_lengths_sorted.txt \
flybase_scaffold_lengths_sorted.txt

# generate contig plot 
mkdir -p ~/bin
nano ~/bin/plotCDF_new

#!/usr/bin/env Rscript

args <- commandArgs(trailingOnly = TRUE)

if (length(args) < 2) {
    stop("Usage: plotCDF_new infile(s) outfile")
}

infiles <- args[1:(length(args)-1)]
outfile <- args[length(args)]

dat <- lapply(infiles, function(file) {
    read.table(file, col.names = "length")
})

max_rank <- max(sapply(dat, nrow))
ymax <- max(sapply(dat, function(x) sum(x$length)))

png(filename = outfile, width = 1000, height = 700)

plot(
    0, 0,
    type = "n",
    xlim = c(-0.1, log10(max_rank)),
    ylim = c(0, ymax),
    xaxt = "n",
    xlab = "Sequence rank",
    ylab = "Cumulative sequence length (bp)"
)

xticks <- c(1, 3, 10, 30, 100, 300, 1000, 3000, 10000)
xticks <- xticks[xticks <= max_rank]

axis(1, at = log10(xticks), labels = xticks)

for (i in seq_along(dat)) {
    lengths <- dat[[i]]$length
    x <- c(-0.1, log10(seq_along(lengths)))
    y <- c(0, cumsum(lengths))
    lines(x, y, lty = i)
}

legend(
    "bottomright",
    legend = c("Hifiasm", "FlyBase contigs", "FlyBase scaffolds"),
    lty = 1:3
)

dev.off()


# chmod +x ~/bin/plotCDF_new

~/bin/plotCDF_new \
iso1_contig_lengths_sorted.txt \
flybase_contig_lengths_sorted.txt \
flybase_scaffold_lengths_sorted.txt \
iso1_vs_flybase_CDF.png

# download the diptera lineage 
compleasm download diptera

# start an interactive session
srun --cpus-per-task=8 --mem=16G --time=02:00:00 --pty bash

# run compleasm on hifiasm genome assembly
compleasm run \
-a ../genome_assembly/iso1_assembly.bp.p_ctg.fasta \
-o compleasm_iso1 \
-l diptera \
-L mb_downloads \
-t 8 \
# run compleasm on FlyBase Contigs
compleasm run \
-a ISO1.r6.ctg.fa \
-o compleasm_flybase_contigs \
-l diptera \
-L mb_downloads \
-t 8 \

# run compleasm on FlyBase Scaffolds
compleasm run \
-a ISO1.r6.scaff.fa \
-o compleasm_flybase_scaffolds \
-l diptera \
-L mb_downloads \
-t 8 \
