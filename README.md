# DMR_benchmark_HOME_analysis_module

## Running HOME:

Create environment:
```bash
conda env create -f environment.yml
conda activate HOMEenv
```

Run setup script (configures certain packages, copies script to HOME package dir and installs HOME locally).
```bash
bash setup.sh
```

for HOME input, you first need to create `treatment_control.lab` file containing sample names and sample paths for each replicate (TAB sep); each sample info should be in different rows. (`group1` and `group2` should be contained within the title of the .tsv files)

```bash
bash scripts/create_lab.sh <indir> <group1> <group2>
```

Ensure output directory is fully empty, then run HOME-pairwise:
```bash
rm -r <outdir>/temp_HOME/
rm -r <outdir>/HOME_pairwise_DMRs
HOME-pairwise -t CG -i <path_to_lab_file> -o <outdir>
```

Output is in folder `<outdir>/HOME_pairwise_DMRs/treatment_VS_control/` 

Output file is `HOME_DMRs_1.txt` and contains: 

`chr	start	end	status	numC	mean_meth1	mean_meth2	delta	Avg_coverage1	Avg_coverage2	len`

Here, status refers to state of DMR (hyper/hypo). Mean_meth1 and mean_meth2 refers to mean 
methylation level for sample1 and 2 respectively. Delta refers to the difference in mean methylation 
level for two samples. Avg_coverage1 and avg_covereage2 gives the mean coverage for both samples.


## Omnibenchmark
For omnibenchmark, the entrypoint `run_HOME.py` does all above steps (except for the environment installation).

Debugging script:
```
python run_HOME.py --output_dir none --name home --output methods.called_DMRs=output_data/dataset_neurons.home_predicted_DMRs.gz --data input_data/neurons/neurons.tar.gz
```
