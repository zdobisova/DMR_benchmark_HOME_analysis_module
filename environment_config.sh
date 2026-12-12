#!/bin/bash

PYTHON_DIR="$CONDA_PREFIX/lib/python2.7"

if [ -f "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" ]; then
    cp "$PYTHON_DIR/_sysconfigdata_x86_64_conda_cos6_linux_gnu.py" \
       "$PYTHON_DIR/_sysconfigdata_x86_64_conda_linux_gnu.py"
fi