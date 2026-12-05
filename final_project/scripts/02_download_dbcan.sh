#!/bin/bash
#EE282 Final Project Scripts
#Sebastian Gallego

# DOWNLOADING DBCAN DATABASE
# Step 1. Download dbcan(v5.2.9) files, 7.4 Gb
run_dbcan database --db_dir ./dbcan_db --aws_s3

# Successful output should look like this..

# (/pub/sgalleg4/conda_envs/dbcan) [sgalleg4@login-i16:/share/fscratch/class-ecoevo282/sgalleg4/ee282/final_project] $run_dbcan database --db_dir ./dbcan_db --aws_s3
# Downloading CAZy.dmnd: 100%|█████████████| 2.18G/2.18G [00:26<00:00, 81.0MiB/s]
# Downloading dbCAN.hmm: 100%|███████████████| 130M/130M [00:01<00:00, 87.7MiB/s]
# Downloading dbCAN-sub.hmm: 100%|█████████| 5.13G/5.13G [01:13<00:00, 69.7MiB/s]
# Downloading fam-substrate-mapping.tsv: 100%|█████| 94.4k/94.4k [00:00<00:00, 503MiB/s]
# Downloading TCDB.dmnd: 100%|█████████████████████| 13.8M/13.8M [00:00<00:00, 137MiB/s]
# Downloading TF.hmm: 100%|████████████████████████| 7.74M/7.74M [00:00<00:00, 135MiB/s]
# Downloading TF.dmnd: 100%|███████████████████████| 84.5k/84.5k [00:00<00:00, 407MiB/s]
# Downloading STP.hmm: 100%|███████████████████████| 11.1M/11.1M [00:00<00:00, 105MiB/s]
# Downloading PUL.dmnd: 100%|█████████████████████| 4.22M/4.22M [00:00<00:00, 61.3MiB/s]
# Downloading dbCAN-PUL.xlsx: 100%|██████████████████| 126k/126k [00:00<00:00, 527MiB/s]
# Downloading dbCAN-PUL.tar.gz: 100%|███████████████| 154k/154k [00:00<00:00, 21.8MiB/s]
# Extracting files: 100%|█████████████████████████| 1268/1268 [00:00<00:00, 3718.46it/s]
# Downloading peptidase_db.dmnd: 100%|██████████████| 333M/333M [00:04<00:00, 81.8MiB/s]
# Downloading sulfatlas_db.dmnd: 100%|██████████████| 103M/103M [00:01<00:00, 82.9MiB/s]




