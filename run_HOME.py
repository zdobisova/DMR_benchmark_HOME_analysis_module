from __future__ import print_function

import argparse
import os
import shutil
import subprocess
import tarfile
import tempfile
import re
import gzip

argument_parser = argparse.ArgumentParser(description="Run simulation script")
argument_parser.add_argument("--output_dir")
argument_parser.add_argument("--name")
argument_parser.add_argument("--output")
argument_parser.add_argument("--data")

args = argument_parser.parse_args()
data_tar = args.data
output_filename = args.output.split("methods.called_DMRs=")[1]
output_dir = output_filename.replace(".bed", "")
if not os.path.isdir(output_dir):
    os.makedirs(output_dir)

# check that output_dir is empty, if not delete its contents
if os.listdir(output_dir):
    for file in os.listdir(output_dir):
        file_path = os.path.join(output_dir, file)
        try:
            if os.path.isfile(file_path) or os.path.islink(file_path):
                os.unlink(file_path)
            elif os.path.isdir(file_path):
                shutil.rmtree(file_path)
        except Exception as e:
            print("Failed to delete. Reason: {0}".format(e))

# function to run subprocess and handle errors
def run_subprocess(cmd):
    process = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    stdout, stderr = process.communicate()
    if process.returncode != 0:
        e = subprocess.CalledProcessError(process.returncode, cmd, output=stdout)
        print("Command failed with return code:", e.returncode)
        print("Command output:", stdout.decode("utf-8", "replace"))
        print("Command errors:", stderr.decode("utf-8", "replace"))
        raise e

    return stdout

# first, run setup.sh
run_subprocess(["bash", "setup.sh"])

# create temp directory for extracted data
temp_dir = tempfile.mkdtemp()
try:
    # extract the tar.gz file to directory
    print("Retrieving data from:", args.data)
    print("Extracting data to:", temp_dir)
    with tarfile.open(data_tar, "r:gz") as tar:
        tar.extractall(path=temp_dir)

    # find HOME directory in the extracted folder
    extracted_items = os.listdir(temp_dir)
    extracted_dirs = os.walk(temp_dir)
    home_dir = None
    for root, dirs, files in extracted_dirs:
        if "home" in dirs:
            home_dir = os.path.join(root, "home")
            break
    if home_dir is None:
        raise RuntimeError("Could not find a 'home' directory in the extracted data")
    print("HOME directory found at:", home_dir)

    # define groups based on filenames in the extracted directory
    groupnames = set([re.sub(r"\d", "", f.replace(".tsv", "")).strip("_") for f in os.listdir(home_dir) if f.endswith(".tsv")])
    group1, group2 = sorted(groupnames)  # sort to ensure consistent order
    print("Group 1:", group1)
    print("Group 2:", group2)

    # set up command for lab creation
    cmd = ["bash", "scripts/create_lab.sh", home_dir, group1, group2]
    run_subprocess(cmd)

    # set up command to run HOME-pairwise
    lab_file = os.listdir(home_dir)
    lab_file = [f for f in lab_file if f.endswith(".lab")][0] # get the first .lab file
    input_lab_file = os.path.join(home_dir, lab_file)

    current_working_dir = os.getcwd()
    print(current_working_dir)

    cmd = [
        "HOME-pairwise",
        "-t", "CG",
        "-i", input_lab_file,
        "-o", output_dir
    ]
    run_subprocess(cmd)

finally:
    shutil.rmtree(temp_dir)

# find output like /home/benr/msc_cbb/sta/project/DMR_benchmark/out/dataset.cyberDMR_sim/methods.home/home_predicted_DMRs/HOME_pairwise_DMRs/noh_sorted_control_sample_VS_noh_sorted_treatment_sample/HOME_DMRs_1.txt
# some HOME_DMRs_*.txt 
home_output_dir = os.path.join(output_dir, "HOME_pairwise_DMRs")
for root, dirs, files in os.walk(home_output_dir):
    for file in files:
        if file.startswith("HOME_DMRs_") and file.endswith(".txt"):
            home_output_file = os.path.join(root, file)
            break

# copy to output_filename
shutil.copy(home_output_file, output_filename)
