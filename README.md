# sam-launcher

App launcher with global hotkeys for macOS.

## Configure

Copy `config-sample.json` to `~/.config/sam-launcher/config.json` and edit the shortcuts.

## Build & install

```sh
swift build -c release
chmod +x ./install.sh
./install.sh
```

Installs to `~/Applications/sam-launcher.app` and registers a launch agent.
