# Adapted from StreetLamp05/dots. Linux-only parts run only if present.
test -x /opt/homebrew/bin/brew; and /opt/homebrew/bin/brew shellenv fish | source
test -f /usr/share/cachyos-fish-config/cachyos-config.fish; and source /usr/share/cachyos-fish-config/cachyos-config.fish

fish_add_path --path $HOME/.local/bin

if status --is-interactive; and type -q rbenv
    rbenv init - fish | source
end
