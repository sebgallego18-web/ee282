#!/bin/bash
#EE282 Final Project Scripts
# Sebastian Gallego
# homework_4

## PART 2: Plots for sequence partitions

# gc% for sequences <= 100kb
zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) <= 100000 {print length($seq), gc($seq)*100}' > short_sequences.txt

# gc% for sequences > 100kb
zcat dmel-all-chromosome-r6.69.fasta.gz | bioawk -c fastx 'length($seq) > 100000 {print length($seq), gc($seq)*100}' > long_sequences.txt

# Cumulative sequence size sorted from largest to smallest sequences
# sort lengths for short seqs
awk '{print $1}' short_sequences.txt | sort -nr > short_lengths_sorted.txt

# sort lengths for long seqs
awk '{print $1}' long_sequences.txt | sort -nr > long_lengths_sorted.txt

cat > ~/bin/plotCDF_2 <<'EOF'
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

dev.off()
EOF
