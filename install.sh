rm -rf ~/Applications/samcast.app
mkdir -p ~/Applications/samcast.app/Contents/MacOS
mkdir -p ~/Applications/samcast.app/Contents/Resources

cp .build/release/samcast ~/Applications/samcast.app/Contents/MacOS/samcast
cp ./resources/Info.plist ~/Applications/samcast.app/Contents/Info.plist
