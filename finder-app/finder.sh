#!/bin/bash

filesdir=$1
searchstr=$2

#echo "Directory path: ${filesdir}"
#echo "Text String: ${searchstr}"

if [ "$#" -lt 2 ]
then
    echo "Error: Missing required arguments"
    echo "Usage: $0 <filesdir> <searchstr>"
    exit 1
fi

if [ ! -d "$filesdir" ]
then
    echo "Error: $filesdir is not a valid directory"
    exit 1
fi

numfiles=$(find "$filesdir" -type f | wc -l)
nummatched=$(grep -rF -- "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $numfiles and the number of matching lines are $nummatched"
