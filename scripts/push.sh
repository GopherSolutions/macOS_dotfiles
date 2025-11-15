#!/bin/bash

cd 

cd Library/Mobile\ Documents/iCloud~md~obsidian/Documents/noteWeb
hugo

cd public
git add .
git commit -m "new"
git push -u origin main

