#!/bin/bash
PYTHON_DIR="$CONDA_PREFIX/lib/python2.7"

# Fix Python configuration
if [ -f "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" ]; then
    cp "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" "$PYTHON_DIR/_sysconfigdata_x86_64_conda_linux_gnu.py"
fi

# install HOME
python scripts/setup.py install

# Create HOME scripts directory and copy R script (needed for some godforsaken reason)
mkdir -p "$CONDA_PREFIX/lib/python2.7/site-packages/HOME-1.0.0-py2.7.egg/HOME/scripts"
if [ ! -f "$CONDA_PREFIX/lib/python2.7/site-packages/HOME-1.0.0-py2.7.egg/HOME/scripts/HOME_R.R" ]; then
    echo "Copying HOME_R.R script to HOME package scripts directory..."
    cp scripts/HOME_R.R "$CONDA_PREFIX/lib/python2.7/site-packages/HOME-1.0.0-py2.7.egg/HOME/scripts/HOME_R.R"
fi

# IN PYTHON FILE #
# Create lab file
# bash scripts/create_lab.sh input_data treatment control

# run HOME-pairwise
# HOME-pairwise -t CG -i input_data/control_treatment.lab -o output_data