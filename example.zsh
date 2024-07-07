# Put files in this folder to add your own custom functionality.
# See: https://github.com/ohmyzsh/ohmyzsh/wiki/Customization
#
# Files in the custom/ directory will be:
# - loaded automatically by the init script, in alphabetical order
# - loaded last, after all built-ins in the lib/ directory, to override them
# - ignored by git by default
#
# Example: add custom/shortcuts.zsh for shortcuts to your local projects
#
# brainstormr=~/Projects/development/planetargon/brainstormr
# cd $brainstormr

# QT5 fix
export QT_QPA_PLATFORMTHEME="qt5ct"

VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
VI_MODE_SET_CURSOR=true
PROMPT="$PROMPT\$(vi_mode_prompt_info)"
RPROMPT="\$(vi_mode_prompt_info)$RPROMPT"

# Wayland Fix
#export QT_QPA_PLAYFORM=wayland
#export XDG_CURRENT_DESKTOPO=sway
#export XDG_SESSION_DESKTOP=sway
#export XDG_CURRENT_SESSION_TYPE=wayland
#export GDK_BACKEND="wayland,x11"
#export MOZ_ENABLE_WAYLAND=1

export PATH=$PATH:~/bin
# export PATH=$PATH:~/build_linux/bin
export PATH=$PATH:$(ruby -e 'puts Gem.user_dir')/bin
export PATH=$PATH:~/.dotnet/tools
export PATH=$PATH:~/.local/bin
export npm_config_prefix="$HOME/.local"
export DOCKER_BUILDKIT=1
export EDITOR=nvim
export DIFFPROG=nvim\ -d

# bun completions
[ -s "/home/casper/.bun/_bun" ] && source "/home/casper/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# alias config=~/.config
# alias website=~/projects/my-website
alias vim=nvim

# alias gs='git status '
# alias ga='git add '
# alias gc='git commit -m '
# alias gp='git push'
# alias gb='git branch '
# alias go='git checkout '
# alias gm='git merge '
# alias gpl='git pull'
# alias gl='git log'
alias unityscripts='~/unity/Game/Assets/Scripts'
alias books='cd ~/.config/Books/'
alias logs='cd /var/log/'
alias df='df -h'
alias du='du -hs'
alias more='less'
alias rb='cd ~/projects/ruby'
alias js='cd ~/projects/js'
alias py='cd ~/projects/python'
alias bhp='cd ~/projects/python/bhp'
alias ghp='cd ~/projects/python/ghp'
alias mount='sudo mount'
alias unmount='sudo umount'
alias Xreload='xrdb ~/.Xresources'
alias shred='shred -uvz'
alias xterm='xterm -bg white -fg black'
alias Purge='sudo pacman -Rns $(pacman -Qtdq)'
alias poweroff='systemctl poweroff'
alias start="systemctl start libvirtd.service"
alias stop="systemctl stop  libvirtd.service"
alias i3='vim ~/.config/i3/config'
alias ls='ls --color=auto'
alias l='ls -lh --color=auto'
alias ll='ls -lha --color=auto'
alias grep='grep --color=auto --line-number'
alias egrep='egrep --color=auto --line-number'
alias fgrep='fgrep --color=auto --line-number'
alias images='cd /var/lib/libvirt/images'

# # ex - archive extractor
# # usage: ex <file>
ex ()
{
  if [ -f $1 ] ; then
    case $1 in
      *.tar.bz2)   tar xjf $1   ;;
      *.tar.gz)    tar xzf $1   ;;
      *.bz2)       bunzip2 $1   ;;
      *.rar)       unrar x $1   ;;
      *.gz)        gunzip $1    ;;
      *.tar)       tar xf $1    ;;
      *.tbz2)      tar xjf $1   ;;
      *.tgz)       tar xzf $1   ;;
      *.zip)       unzip $1     ;;
      *.Z)         uncompress $1;;
      *.7z)        7z x $1      ;;
      *.xz)        xz -vd $1    ;;
      *)           echo "'$1' cannot be extracted via ex()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}
# if [ -z $DISPLAY ] && [ "$(tty)" = "/dev/tty1" ]; then
#   exec sway
# fi

# if [ -z "${DISPLAY}" ] && [ "${XDG_VTNR}" -eq 1 ]; then
#   exec startx
# fi
