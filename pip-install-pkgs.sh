#!/bin/bash
source ./bin/activate
pkg=$1
#echo $pkg
python3 -m pip install $pkg
python3 -m pip freeze | grep $pkg >> requirements.txt
