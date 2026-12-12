# DMR_benchmark_HOME_analysis_module

# Activation of the environment and set up:
```bash
conda env create environment.yml
source activate HOMEenv
bash environment_config.sh
python setup.py install
```
# Step 1: creating .lab file
for HOME input, you first need to create 'treatment_control.lab' file containing  sample names and sample paths for each replicate (TAB sep); each sample info should be in different rows.

```bash
bash create_lab.sh <indir> <group1> <group2>
```
'indir' should contain .tsv files of the samples, the samples should have either the word treatment or control in their title

'group1' and 'group2' should be contained within the title of the .tsv files

generated .lab file will be written in the input directory

# Step 2: running DMR analysis

```bash
python HOME-pairwise 	-t CG 	-i <path_to_lab_file> 	-o <outdir>
```
also needs HOME-pairwise and HOME_R.R
