#!/bin/bash

# (a) Create top-level study directory
mkdir -p ~/nobackup/archive/BIDS_example

# (b) Loop through subjects sub-001 to sub-050
for i in $(seq -f "%03g" 1 50); do
    subj=sub-$i
    
    # (c) Create anat and func directories inside each subject
    mkdir -p ~/nobackup/archive/BIDS_example/$subj/{anat,func}
    
    # (d) Create text files named after the subject inside each directory
    echo "This is the anat file for $subj" > ~/nobackup/archive/BIDS_example/$subj/anat/${subj}_anat.txt
    echo "This is the func file for $subj" > ~/nobackup/archive/BIDS_example/$subj/func/${subj}_func.txt
done

