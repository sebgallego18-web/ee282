homework_4

## PART 1: Summarize sequence partitions of a genome assembly

1. Total number of nucleotides? 
**ANS:* 6178042 nucleotides for sequences at or below 100 kb.
**ANS:* 137547960 nucleotides for sequences greater than 100 kb. 

2. Total number of Ns
**ANS:* 662593 Ns for sequences at or below 100 kb.
**ANS:* 490385 Ns for sequences greater than 100 kb. 

3. Total number of sequences
**ANS:* 1863 sequences at or below 100 kb. 
**ANS:* 7 sequences greater than 100 kb. 

## PART 2: Plots for sequence partitions

1. Sequence length distribution
**ANS:*.
![Sequence Length Distribution - Short Sequences](images/seq_ld_short.png)
**ANS:*.
![Sequence Length Distribution - Long Sequences](images/seq_ld_long.png)

2. Sequence GC% distribution
**ANS:*.
![GC Distribution - Short Sequences](images/gc_dis_short.png)
**ANS:*.
![GC Distribution - Long Sequences](images/gc_dis_long.png)

3. Cumulative sequence size sorted from largest to smallest sequences
**ANS:*.
![CDF - Short Sequences](images/short_cdf_2.png)
**ANS:*.
![CDF - Long Sequences](images/long_cdf_2.png)


## PART 3: Genome assembly, assessment, and completness. 

1. N50 length
**ANS:* N50 = 21715751
2. 
**ANS:*![Iso1 vs. FlyBase CDF](images/iso1_vs_flybase_CDF.png)

3. Calculate scores of both assemblies using compleasm and compare them
**ANS:*
compleasm for hifiasm genome assembly
S:99.43%, 5037
D:0.34%, 17
F:0.16%, 8
I:0.00%, 0
M:0.08%, 4
N:5066

compleasm for FlyBase contigs 
S:99.43%, 5037
D:0.41%, 21
F:0.16%, 8
I:0.00%, 0
M:0.00%, 0
N:5066

compleasm for FlyBase scaffolds 
S:99.45%, 5038
D:0.39%, 20
F:0.16%, 8
I:0.00%, 0
M:0.00%, 0
N:5066
