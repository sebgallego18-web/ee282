#!/bin/bash
#EE282 Final Project Scripts
#Sebastian Gallego

# FILTERING CAZYme CLASS AND FAMILIES
# keeps cazymes with more than 2 annotation agreements for each spp.
for d in */; do
  c=${d%/}
  awk -F'\t' 'NR==1 || $6>=2' $c/overview.tsv > $c/${c}_cazymes_2tools.tsv
  echo -e "$c\t$(( $(wc -l < $c/${c}_cazymes_2tools.tsv) - 1 ))"
done

# List CAZYme classes for BombTerr
tail -n +2 BomTerr/BomTerr_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

# List the GH, CE, and PL families for BomTerr
awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' BomTerr/BomTerr_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# OsmLig CAZYme Class and family
code=OsmLign1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# HalRubi1 CAZYme Class and family
code=HalRubi1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1


# ColLati1 CAZYme Class and family
code=ColLati1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1


# AndCera1 CAZYme Class and family
code=AndCera1


tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# VesCrab1.2
code=VesCrab1.2


tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# DiaLong2
code=DiaLong2

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# Nvit_psr_1.1
code=Nvit_psr_1.1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# B_treatae_v1
code=B_treatae_v1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

# VesVulg1.1
code=VesVulg1.1

tail -n +2 ${code}/${code}_cazymes_2tools.tsv \
  | awk -F'\t' '{n=split($7,a,/[+|]/); delete seen
      for(i=1;i<=n;i++){c=a[i]; sub(/[0-9_].*/,"",c)
        if(!(c in seen)){seen[c]=1; cnt[c]++}}}
    END{for(c in cnt) print cnt[c], c}' | sort -k2

awk -F'\t' 'NR>1 {n=split($7,a,/[+|]/); delete s
    for(i=1;i<=n;i++){f=a[i]; sub(/_e[0-9]+$/,"",f)
      if(f ~ /^(GH|CE|PL)/ && !(f in s)){s[f]=1; c[f]++}}}
  END{for(f in c) print f "\t" c[f]}' ${code}/${code}_cazymes_2tools.tsv   | sort -t$'\t' -k2,2nr -k1,1

