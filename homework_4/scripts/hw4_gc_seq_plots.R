
# Import files
short <- read.table("~/Desktop/short_sequences.txt",
                    col.names = c("length", "GC"))

long <- read.table("~/Desktop/long_sequences.txt",
                   col.names = c("length", "GC"))

# head(short)
# head(long)

# sequence length distributions <= 100 kb
hist(log10(short$length),
     breaks = 30,
     main = "Sequence Length Distribution (≤100 kb)",
     xlab = "log 10 Sequence Length (bp)",
     ylab = "Frequency",
     col = "purple")

# sequence length distributions > 100 kb
hist(log10(long$length),
     breaks = 15,
     main = "Sequence Length Distribution (>100 kb)",
     xlab = "log 10 Sequence Length (bp)",
     ylab = "Frequency",
     col = "orange")

# GC% distribution <= 100 kb
hist(short$GC,
     breaks = 30,
     main = "GC% Distribution (≤100 kb)",
     xlab = "GC Content (%)",
     ylab = "Frequency",
     col = "purple")

# GC% distribution > 100 kb
hist(long$GC,
     breaks = 10,
     main = "GC% Distribution (>100 kb)",
     xlab = "GC Content (%)",
     ylab = "Frequency",
     col = "orange")



