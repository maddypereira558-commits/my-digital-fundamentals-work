#!/bin/bash
sed "s/$2/$3/g" "$1" > "new_$1"
