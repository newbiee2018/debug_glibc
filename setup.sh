#!/bin/bash
# SPDX-License-Identifier: MIT

cd /
sudo rm -r glibc
sudo mkdir glibc
cd -
sudo cp *.tar.gz /glibc

cd /glibc
ls |xargs -i sudo tar zxvf {}

sudo rm *.tar.gz
