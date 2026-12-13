#!/bin/bash

PYTHON_DIR="$CONDA_PREFIX/lib/python2.7"

# Fix Python configuration
if [ -f "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" ]; then
    cp "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" \
       "$PYTHON_DIR/_sysconfigdata_x86_64_conda_linux_gnu.py"
fi

mkdir -p "$CONDA_PREFIX/lib/python2.7/site-packages/HOME-1.0.0-py2.7.egg/HOME/scripts"

cp scripts/HOME_R.R \
"$CONDA_PREFIX/lib/python2.7/site-packages/HOME-1.0.0-py2.7.egg/HOME/scripts/HOME_R.R"