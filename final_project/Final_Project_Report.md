# EE282 Final Project Report
## Sebastian Gallego

## How do bees digest pollen?
Pollen feeding ("palynivory") is a trait that likely facilitated the evolution of bees from carnivorous wasp ancestors. Although palynivory is recognized as a key evolutionary innovation, we know surprisingly little about how bees digest pollen. Pollen nutrients are enclosed within a highly recalcitrant cell wall, presenting a formidable digestive challenge. One hypothesized mechanism involves plant cell wall-degrading enzymes (PCWDEs), which may weaken the cell wall and release nutrients. However, whether bees employ this mechanism remains largely untested. Comparative genomics provides an opportunity to investigate whether differences in feeding ecology between bees and wasps are associated with the evolution of digestive enzymes. Here, I aim to **(1) identify candidate plant cell wall-degrading enzymes (PCWDEs)** and **(2) compare their diversity and abundance between bees (n=5) and wasps (n=5) using genomic data**. I hypothesize that bee species will possess a greater diversity and abundance of PCWDEs than carnivorous wasps, reflecting their adaptation to pollen feeding. Including taxa from five major bee families will also shed light on whether particular PCWDE families are shared or taxon specific.

## Methods 
### Genomic Datasets 
For this project, I selected publicly available reference genomes from five bee species (_Bombus terrestris_, _Osmia lignaria_, _Halictus rubicundus_, _Colletes latitarsis_, and _Andrena cerasifolii_) and five wasp species (_Vespa crabro_, _Diachasmimorpha longicaudata_, _Nasonia vitripennis_, _Belonocnema kinseyi_, and _Vespula vulgaris_). These species represent nine hymenopteran families, providing a broad taxonomic representation for comparing diversity and abundance of PCWDEs. Genome assemblies were identified through NCBI RefSeq and selected based on assembly completeness, assembly level, annotation availability, and taxonomy. All genomes are assembled at the chromosome level and have high BUSCO completeness scores (93.1-98.9%), evaluated using the same lineage dataset (hymenoptera_odb10). Additionally, all genomes were annotated using NCBI's Eukaryotic Genome Annotation Pipeline (EGAP). For each species, I downloaded the protein FASTA, GFF3 annotation file, and md5checksum files followed by integrity checks (`01_ncbi_downloads`).  

### dbCAN annotation
Using bash scripting on HPC3, I retained one protein isoform per gene to avoid overestimating PCWDE gene abundance downstream. Briefly, for each species I extracted the protein and gene IDs from the GFF3 annotation file, calculated the amino acid sequence length for each protein from the protein FASTA file, and selected the longest isoform for each gene (`03_isoform_filt.sh`). After initial data preparation, I downloaded dbCAN's (v5.2.9) required reference databases within a conda environment (`02_download_dbcan.sh`), and submitted a Slurm array job to annotate the filtered protein FASTA files (`04_dbcan_annotation.sh`). To improve annotation confidence, I only retained CAZymes identified by at least two of the three dbCAN annotation methods (HMMER, DIAMOND, and dbCAN-sub) following Zhang et al. (2018). For each species, I quantified gene abundance within each CAZyme class and individual glycoside hydrolase (GH), carbohydrate esterase (CE), and polysaccharide lyase (PL) family (`05_caz_class_fam_filt.sh`). 

### R Analysis
To identify candidate PCWDEs, I manually verified the known activities of each CAZyme family using existing literature (McKenna et al. 2019, Shin et al. 2026), specifically Supplementary Table 2. from Zheng et al. 2023. Families with known plant cell wall-degrading activity were classified as hemicellulolytic, pectinolytic, and/or cellulolytic based on their substrate specificities (e.g., xylan, xyloglucan, pectin, and cellulose). Candidate PCWDE data were imported into R (4.6.1) for normalization, statistical analysis, and visualization. For each species, PCWDE abundance was normalized by dividing the total number of candidate PCWDE genes by the total number of genes after isoform filtering and multiplying by 1,000. I performed a Wilcoxon rank-sum test to compare normalized PCWDE abundance between bees and wasps. To visualize PCWDE abundance and family diversity across species, I created a Bar chart and heat map using ggplot2 (v.0.3) in R (`06_barchart.R, 07_heatmap.R`). 

### Results 
Isoform filtering reduced the 22,047-34,173 proteins per species to 9,996-14,488 genes. dbCAN annotation, retaining CAZymes supported by at least two of the three tools, identified 202-348 CAZymes per species. These CAZymes fell into 37 distinct parent GH, CE, and PL families. Filtering to candidate PCWDE families (GH1, GH2, GH5, GH9, GH16, GH31, GH35, CE4, PL1, and PL4) left 10-15 candidate PCWDE genes in bees and 15-20 in wasps, with the exception of _B. kinseyi_, which had 48 (Figure 1). GH2 and GH35 were similar across all species, GH1 was higher in wasps, and GH5, PL1 and PL4 occurred only in _B. kinseyi_ (Figure 1). Seven of the ten candidate families were present in every species except _A. cerasifolii__ (six; no GH9) and _B. kinseyi_ (all ten). After normalizing by gene count, bees had 0.93-1.32 candidate PCWDEs per 1,000 genes and wasps had 1.38-3.31 (Figure 2). Normalized PCWDE abundance differed significantly between bees and wasps (Wilcoxon rank-sum test, W=0, p=0.0079). The difference remained significant after excluding _B. kinseyi_ (W=0, p=0.016).

Figure 1.
![Figure 1. Candidate PCWDE family counts per species.](figures/pcwde_heatmap.png)

Figure 2.
![Figure 2. Candidate PCWDE proteins per 1,000 genes in bees and wasps. ](figures/pcwde_normalized_labeled.png)

## Discussion 
The Wilcoxon rank-sum test showed a significant difference in normalized PCWDE abundance between bees and wasps, but this should be interpreted with caution. With five species per group, the test has little statistical power, and the species are not independent because of their shared ancestry. _B. kinseyi_ was a strong outlier (3.31/ 1,000 genes). Without it, the test was still significant, but the remaining wasps (1.38-1.67) were only modestly above the bees (0.93-1.32), and the closest values (_H. rubicundus_, 1.32, and _D. longicaudata_, 1.38) almost overlapped. Most of the gap came from GH1 and GH31 (Figure 1), which are broad families that may include enzymes with roles other than degrading plant cell walls. 

This result is opposite to my hypothesis. I expected pollen-feeding bees to have more PCWDEs than wasps, most of which are predators or parasitoids. One explanation is that bees extract pollen contents by other mechanisms. Beyond endogenous PCWDEs, bees may be digesting pollen via an osmotic shock mechanism. The osmotic shock hypothesis posits that when pollen grains are consumed they enter the nectar filled crop (high osmolarity), pass through a valve into the midgut (low osmolarity). This sudden change in osmolarity may also weaken and rupture the pollen cell-wall, releasing nutrients for absorption (Kroon et al. 1974). Similar to the PCWDE hypothesis, the osmotic shock mechanism remains unresolved.

Interestingly, _B. kinseyi_ had the highest number of candidate PCWDEs (48) and was the only species with polysaccharide lyases (PL1 and PL4). This may reflect its life history as an oak gall wasp. The family Cynipidae consists entirely of plant-galling wasps, and the best known among them are the Cynipini, which induce galls on oak trees (Ronquist et al. 2001, Cambier et al. 2019). Females induce galls by ovipositing in host tissue, and the larval chamber is lined with nutritive plant tissue on which the larva feeds (Cambier et al. 2019). Studies of other oak gall wasps support a role for PCWDEs in this lifestyle. In the oak gall wasp _Biorhiza pallida_, larvae expressed genes encoding multiple PCWDEs, which have functional orthologues in other gall-inducing cynipids but not in the sister group of parasitoid wasps, and the sequences suggested these genes were acquired from bacteria by horizontal gene transfer (Hearn et al. 2019). My results are consistent with this, but because only one gall wasp was included, I cannot separate an effect of the gall-wasp lifestyle from a species-specific effect, and the genomes alone do not show that these genes are expressed or functional. Because PL1 and PL4 were found only in this species, they could have been acquired through horizontal gene transfer, or they could reflect contamination in the assembly. Distinguishing between these possibilities was outside the scope of this project.

Because of the short timeline of this project, the analyses have several limitations. Candidate PCWDE families were chosen at the family level from a substrate table, without subfamily-level evidence, so some of these families may have other roles that are not reported here. Genomes were annotated separately, and differences in annotation could contribute to differences in counts. Wasps in this dataset tended to have more PCWDE-family genes per 1,000 genes than bees, and a larger sample with a phylogenetic comparative method would be needed to test whether this reflects differences in diet or ancestry. Overall, this project allowed me to refine my bioinformatics skills and create a preliminary workflow for my future research.

## References
Cambier S, Ginis O, Moreau SJM, Gayral P, Hearn J, Stone GN, Giron D, Huguet E, Drezen J-M. 2019. Gall wasp transcriptomes unravel potential effectors involved in molecular dialogues with oak and rose. Front. Physiol. 10: 926. doi:10.3389/fphys.2019.00926

Hearn J, Blaxter M, Schönrogge K, Nieves-Aldrey J-L, Pujade-Villar J, Huguet E, Drezen J-M, Shorthouse JD, Stone GN. 2019. Genomic dissection of an extended phenotype: Oak galling by a cynipid gall wasp. PLoS Genet. 15: e1008398. doi:10.1371/journal.pgen.1008398

Kroon GH, van Praagh JP, Velthuis HHW. 1974. Osmotic shock as a prerequisite to pollen digestion in the alimentary tract of the worker honeybee. J. Apic. Res. 13: 177–181.

McKenna DD, Shin S, Ahrens D, Balke M, Beza-Beza C, Clarke DJ, Donath A, Escalona HE, Friedrich F, Letsch H, Liu S, Maddison D, Mayer C, Misof B, Murin PJ, Niehuis O, Peters RS, Podsiadlowski L, Pohl H, Scully ED, Yan EV, Zhou X, Ślipiński A, Beutel RG. 2019. The evolution and genomic basis of beetle diversity. Proc Natl Acad Sci USA 116: 24729–24737. https://doi.org/10.1073/pnas.1909655116

Ronquist F, Liljeblad J. 2001. Evolution of the gall wasp–host plant association. Evolution 55: 2503–2522. doi:10.1111/j.0014-3820.2001.tb00765.x

Shin NR, Kirsch R, Vogel H, Riedel A, Kaltenpoth M, Pauchet Y. 2026. Evolutionary dynamics of plant cell wall-degrading enzymes reflects feeding ecology in weevils. Commun Biol 9: 1243. https://doi.org/10.1038/s42003-026-10927-0

Zhang H, Yohe T, Huang L, Entwistle S, Wu P, Yang Z, Busk PK, Xu Y, Yin Y. 2018. dbCAN2: a meta server for automated carbohydrate-active enzyme annotation. Nucleic Acids Res 46: W95–W101. https://doi.org/10.1093/nar/gky418

Zheng J, Hu B, Zhang X, Ge Q, Yan Y, Akresi J, Piyush V, Huang L, Yin Y. 2023. dbCAN-seq update: CAZyme gene clusters and substrates in microbiomes, Nucleic Acids Research 51: D557–D563, https://doi.org/10.1093/nar/gkac1068














