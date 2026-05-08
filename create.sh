#!/bin/bash
echo "script creation in progress.."
exit 

read -p "creating a file or folder? " CRTYPE
read -p "how many ${CRTYPE}s? " MAX
read -p "preferred ${CRTYPE} prefix: " PREFNAME
read -p "preferred path: " PREFPATH
count=1
((++MAX))
while [ "$count" -lt "$MAX" ]
do
    name="$PREFNAME$count"
    if [[ ! "$PREFPATH"  == */ ]]; then
        global PREFPATH="${PREFPATH}/"
    fi
    filepath="$PREFPATH/$name"

    if [[ ! -d "$filepath" && "${CRTYPE,,}" == "folder" ]]; then
        mkdir "$filepath"
    else if [[ ! -f "$filepath" && "${CRTYPE,,}" == "file" ]]; then
        touch "$filepath"
    else 
        EXITCODE="$?"
        echo "error creating $CRTYPE: code $EXITCODE"
    fi
    ((count++))
done