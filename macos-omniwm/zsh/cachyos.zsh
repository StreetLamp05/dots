# The look of CachyOS's zsh setup (what ../linux-niri-mango-dms/home/.zshrc loads),
# with macOS paths. Left out: pacman aliases, command auto-correction.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
_brew=/opt/homebrew/share
fpath=($_brew/zsh-completions $fpath)

export ZSH="$HOME/.oh-my-zsh"
DISABLE_MAGIC_FUNCTIONS="true"
COMPLETION_WAITING_DOTS="true"
ZSH_DISABLE_COMPFIX="true"
zstyle ':omz:update' mode disabled
plugins=(git fzf extract)
[[ -r $ZSH/oh-my-zsh.sh ]] && source $ZSH/oh-my-zsh.sh

for _f in powerlevel10k/powerlevel10k.zsh-theme \
          zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
          zsh-autosuggestions/zsh-autosuggestions.zsh \
          zsh-history-substring-search/zsh-history-substring-search.zsh; do
  [[ -r $_brew/$_f ]] && source $_brew/$_f
done
unset _brew _f

# Change the prompt with `p10k configure`; it is saved in ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Same as the Linux fish alias.
(( $+commands[eza] )) && alias tree="eza --tree"
