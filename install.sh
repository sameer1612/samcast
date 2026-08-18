rm -rf ~/Applications/sam-launcher.app
mkdir -p ~/Applications/sam-launcher.app/Contents/MacOS
mkdir -p ~/Applications/sam-launcher.app/Contents/Resources

cp .build/release/sam-launcher ~/Applications/sam-launcher.app/Contents/MacOS/sam-launcher
cp ./resources/Info.plist ~/Applications/sam-launcher.app/Contents/Info.plist
