#!/bin/bash

settings=$1
script_name=$2

# get row corresponding to given script and return 2nd col
grep "^$script_name," "$settings" | cut -d',' -f2
