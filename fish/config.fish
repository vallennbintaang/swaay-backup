# source /usr/share/cachyos-fish-config/cachyos-config.fish

function fish_greeting
end

fish_add_path /home/vallennbintaang/.spicetify
alias spotify="spotify --disable-gpu --disable-software-rasterizer --js-flags=--max-old-space-size=256"

function wp
    set selected (command ls ~/Pictures/wallpaper/ | fzf --preview 'kitty icat --clear --transfer-mode=memory --stdin=no --place=80x80@5x2 ~/Pictures/wallpaper/{}')
    awww img ~/Pictures/wallpaper/$selected
end
set -x ANDROID_HOME $HOME/Android/Sdk
set -x ANDROID_SDK_ROOT $HOME/Android/Sdk
set -x PATH $PATH $ANDROID_HOME/platform-tools
set -x PATH $PATH $ANDROID_HOME/cmdline-tools/latest/bin
set -x CHROME_EXECUTABLE /usr/bin/chromium-browser
fish_add_path ~/flutter/bin
set -gx PATH $HOME/.local/bin $PATH
