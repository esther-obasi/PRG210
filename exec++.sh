#!/bin/bash
read -p "Enter the week number: " WK
read -p "Enter c++ filename (without the extension): " FILE
FILEPATH="./wk${WK}/${FILE}.cpp"
if [ -f "$FILEPATH" ]; then
    OUTPATH="./wk$WK/${FILE}.out"
    g++ "$FILEPATH" -o "$OUTPATH" 
    if [ $? -eq 0 ]; then
        echo "${FILE}.out (output file) is in your wk$WK folder"
        "$OUTPATH"
    else
        EXITCODE="$?" 
        echo "compilation failed (exit code: $EXITCODE)"
    fi
else echo "file not found."
fi