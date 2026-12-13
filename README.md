# DMR_benchmark_HOME_analysis_module

# Activation of the environment and set up:
```bash
conda env create -f environment.yml
source activate HOMEenv
bash scripts/environment_config.sh
python setup.py install
HOME-pairwise 	-t CG 	-i <path_to_lab_file> 	-o <outdir>
rm -r <outdir>/temp_HOME/
rm -r <outdir>/HOME_pairwise_DMRs
bash scripts/environment_config.sh
```
And now you're ready to simulate for real :)

# Step 1: creating .lab file
for HOME input, you first need to create `treatment_control.lab` file containing  sample names and sample paths for each replicate (TAB sep); each sample info should be in different rows.

```bash
bash create_lab.sh <indir> <group1> <group2>
```
`indir` should contain .tsv files of the samples

`group1` and `group2` should be contained within the title of the .tsv files

generated .lab file will be written in the input directory

# Step 2: running DMR analysis
***Very important!!! HAS TO RUN FROM `~HOME` FOLDER** 

Also, outdir has to be empty.

```bash
HOME-pairwise 	-t CG 	-i <path_to_lab_file> 	-o <outdir>
```

Output is in folder `<outdir>/HOME_pairwise_DMRs/treatment_VS_control/` 

Output file is `HOME_DMRs_1.txt` and contains: 

`chr	start	end	status	numC	mean_meth1	mean_meth2	delta	Avg_coverage1	Avg_coverage2	len`

Here, status refers to state of DMR (hyper/hypo). Mean_meth1 and mean_meth2 refers to mean 
methylation level for sample1 and 2 respectively. Delta refers to the difference in mean methylation 
level for two samples. Avg_coverage1 and avg_covereage2 gives the mean coverage for both samples.



