#!/bin/bash
source bin/activate
git add .
git commit -m 'update'
git status
git push -u origin mac
