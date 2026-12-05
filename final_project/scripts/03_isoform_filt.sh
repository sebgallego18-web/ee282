#!/bin/bash
#EE282 Final Project Scripts 
#Sebastian Gallego

# FILTERING ISOFORMS & TAGGING HEADERS
# this step is necessary to avoid the overestimation of CAZYmes, testing with one sample, then repeating each step for each spp. 
 
# Step 1. Isolating proteins and building a gene table
zcat GCF_910591885.1_iyBomTerr1.2_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > BomTerr_prot2gene.tsv
  
# check that the protein counts match in the newly created .tsv and calculate the total number of unique genes. 

# head -3 BomTerr_prot2gene.tsv
# wc -l BomTerr_prot2gene.tsv
# zcat GCF_910591885.1_iyBomTerr1.2_protein.faa.gz | grep -c '>'
# cut -f2 BomTerr_prot2gene.tsv | sort -u | wc -l

# Step 2. get each protein length from the FASTA
zcat GCF_910591885.1_iyBomTerr1.2_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > BomTerr_prot_len.tsv

# check
# head -3 BomTerr_prot_len.tsv
# wc -l BomTerr_prot_len.tsv

# Step 3. Combine the tables
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 BomTerr_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 BomTerr_prot_len.tsv) \
  > BomTerr_prot_gene_len.tsv

# Step 4. Pick the longest protein per gene
LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 BomTerr_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > BomTerr_longest.tsv
  
# check
# wc -l BomTerr_longest.tsv
# cut -f2 BomTerr_longest.tsv | sort | uniq -d | wc -l
# head -3 BomTerr_longest.tsv

# step 5. Extract longest proteins from the fasta.
cut -f1 BomTerr_longest.tsv > BomTerr_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' BomTerr_keep_ids.txt <(zcat BomTerr_protein.faa.gz) \
     > BomTerr_longest.faa
     
# Step 6.  Tag headers
sed 's/^>/>BomTerr_/' BomTerr_longest.faa > BomTerr_tagged.faa





# Osmia lignaria
prefix=GCF_051020975.1_iyOsmLign1
code=OsmLign1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Halictus rubicundus
prefix=GCF_050948215.1_iyHalRubi1_principal
code=HalRubi1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Colletes latitarsis
prefix=GCF_051014445.1_iyColLati1
code=ColLati1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Andrena cerasifolii
prefix=GCF_050908995.1_iyAndCera1_principal
code=AndCera1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Vespa crabro
prefix=GCF_910589235.1_iyVesCrab1.2
code=VesCrab1.2

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Diachasmimorpha longicaudata
prefix=GCF_034640455.1_iyDiaLong2
code=DiaLong2

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Nasonia vitripennis
prefix=GCF_009193385.2_Nvit_psr_1.1
code=Nvit_psr_1.1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Belonocnema kinseyi
prefix=GCF_010883055.1_B_treatae_v1
code=B_treatae_v1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa

# Vespula vulgaris 
prefix=GCF_905475345.1_iyVesVulg1.1
code=VesVulg1.1

zcat ${prefix}_genomic.gff.gz \
  | grep -v '^#' \
  | awk -F'\t' '$3=="CDS"' \
  | cut -f9 \
  | sed -n 's/.*GeneID:\([0-9]*\).*protein_id=\([^;]*\).*/\2\t\1/p' \
  | sort -u > ${code}_prot2gene.tsv
  
zcat ${prefix}_protein.faa.gz \
  | awk '/^>/ {if (id) print id "\t" len; id=substr($1,2); len=0; next} {len+=length($0)} END {print id "\t" len}' \
  | sort -k1,1 > ${code}_prot_len.tsv
  
join -t $'\t' \
  <(LC_ALL=C sort -k1,1 ${code}_prot2gene.tsv) \
  <(LC_ALL=C sort -k1,1 ${code}_prot_len.tsv) \
  > ${code}_prot_gene_len.tsv

LC_ALL=C sort -t $'\t' -k2,2n -k3,3nr -k1,1 ${code}_prot_gene_len.tsv \
  | awk -F'\t' '!seen[$2]++' > ${code}_longest.tsv

cut -f1 ${code}_longest.tsv > ${code}_keep_ids.txt

awk 'NR==FNR {keep[$1]; next}
     /^>/ {id=substr($1,2); p=(id in keep)}
     p' ${code}_keep_ids.txt <(zcat ${prefix}_protein.faa.gz) \
     > ${code}_longest.faa
     
sed "s/^>/>${code}_/" ${code}_longest.faa > ${code}_tagged.faa
