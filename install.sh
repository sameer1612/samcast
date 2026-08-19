launchctl bootout gui/$(id -u)/com.sameer.sam-launcher 2>/dev/null

rm -rf ~/Applications/sam-launcher.app
mkdir -p ~/Applications/sam-launcher.app/Contents/MacOS
mkdir -p ~/Applications/sam-launcher.app/Contents/Resources
mkdir -p ~/Library/LaunchAgents

cp .build/release/sam-launcher ~/Applications/sam-launcher.app/Contents/MacOS/sam-launcher
cp ./resources/Info.plist ~/Applications/sam-launcher.app/Contents/Info.plist
sed "s|/Users/sameer.kumar2|/Users/$(whoami)|g" ./resources/sam-launcher.plist > ~/Library/LaunchAgents/com.sameer.sam-launcher.plist

launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.sameer.sam-launcher.plist
