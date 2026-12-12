# DMR_benchmark_HOME_analysis_module

# Activation of the environment and set up:
```bash
conda env create environment.yml
source activate HOMEenv
python setup.py install
```
# Step 1: creating .lab file
for HOME input, you first need to create 'treatment_control.lab' file containing  sample names and sample paths for each replicate (TAB sep); each sample info should be in different rows.

```bash
bash create_lab.sh <indir>
```
'indir' should contain .tsv files of the samples, the samples should have either the word treatment or control in their title

# Step 2: running DMR analysis

```bash
python HOME-pairwise 	-t CG 	-i <path_to_lab_file> 	-o <outdir>
```
also needs HOME-pairwise and HOME_R.R
