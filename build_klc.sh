#!/bin/sh

mkdir klc

cd klc

echo "Download klc"
curl -O https://vnmesh.github.io/klc/download/klc_lastest.tar.gz
rm -fr klc
tar xzf klc_lastest.tar.gz
cd klc

echo "Compile KLC"
./build_ko.sh

cd ../..

