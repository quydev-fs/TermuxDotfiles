# TermuxDotfiles

> my awesomewm termux dotfile
## Ingredients
- __Window Manager__: `awesomewm` (obviously!)
- __Bar__: `polybar`
- __Terminal__: `kitty`
- __App Runner__: `rofi`
- __Compositor__: `picom`
- __Theme__: Gruvbox

## Installation

first, u need to install all the dependencies:
```bash
pkg up -y # do update and upgrade at the same time
pkg i x11·repo tur-repo
pkg i pulseaudio awesomewm polybar kitty rofi picom cava git
```

and clone the repo
```bash
git clone https://github.com/quydev-fs/TermuxAwesomeWM .config
```
