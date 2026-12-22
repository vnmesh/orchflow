mkdir klc

cd klc

echo "Download klc"
curl -O https://vnmesh.github.io/klc/download/klc_lastest.tar.gz
rm -fr klc
tar xzf klc_lastest.tar.gz
cd klc

echo "Compile KLC"
./build_ko.sh

echo "Load KLC to kernel"
cd bin
sudo ./loadklc.sh

cd ../../..

