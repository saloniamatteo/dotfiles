# Launch tmux if available, and if TERM is not screen or tmux
# Make sure Claude doesn't use tmux either
if command -v tmux &> /dev/null && [[ ! "$TERM" == linux ]] && [[ ! "$TERM" =~ screen ]] && [[ ! "$TERM" =~ tmux ]] && [[ ! "$TERM_PROGRAM" == claude-desktop ]] && [ -z "$CLAUDECODE" ] && [ -z "$TMUX" ]; then
  exec tmux
fi

#> HELPERS

# Source the first file in the list that exists (lets one .zshrc work on every distro/macOS)
_source_first() {
  local f
  for f in "$@"; do
    [[ -r $f ]] && { source "$f"; return 0 }
  done
  return 1
}

# Find Homebrew if `brew shellenv` hasn't already set HOMEBREW_PREFIX
if [[ -z $HOMEBREW_PREFIX ]]; then
  for _p in /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew; do
    [[ -x $_p/bin/brew ]] && { HOMEBREW_PREFIX=$_p; break }
  done
  unset _p
fi

#> EXPORTS

# Colored LS output (also used for completion colors below)
export LS_COLORS='rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=01;05;37;41:mi=01;05;37;41:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arc=01;31:*.arj=01;31:*.taz=01;31:*.lha=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.tlz=01;31:*.txz=01;31:*.tzo=01;31:*.t7z=01;31:*.zip=01;31:*.z=01;31:*.dz=01;31:*.gz=01;31:*.lrz=01;31:*.lz=01;31:*.lzo=01;31:*.xz=01;31:*.zst=01;31:*.tzst=01;31:*.bz2=01;31:*.bz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tz=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.war=01;31:*.ear=01;31:*.sar=01;31:*.rar=01;31:*.alz=01;31:*.ace=01;31:*.zoo=01;31:*.cpio=01;31:*.7z=01;31:*.rz=01;31:*.cab=01;31:*.wim=01;31:*.swm=01;31:*.dwm=01;31:*.esd=01;31:*.avif=01;35:*.jpg=01;35:*.jpeg=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.cfg=00;32:*.conf=00;32:*.diff=00;32:*.doc=00;32:*.ini=00;32:*.log=00;32:*.patch=00;32:*.pdf=00;32:*.ps=00;32:*.tex=00;32:*.txt=00;32:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:*~=00;90:*#=00;90:*.bak=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.swp=00;90:*.tmp=00;90:*.dpkg-dist=00;90:*.dpkg-old=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:'

# Colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'
export CC="gcc"

# Preferred editor: If neovim is found, use it; otherwise use vim
(( $+commands[nvim] )) && export EDITOR='nvim' || export EDITOR='vim'

# Language: messages/sorting in English (en_US), formats in Italian (it_IT)
export LANG="en_US.UTF-8"
export LC_NUMERIC="it_IT.UTF-8"
export LC_TIME="it_IT.UTF-8"
export LC_MONETARY="it_IT.UTF-8"
export LC_PAPER="it_IT.UTF-8"
export LC_NAME="it_IT.UTF-8"
export LC_ADDRESS="it_IT.UTF-8"
export LC_TELEPHONE="it_IT.UTF-8"
export LC_MEASUREMENT="it_IT.UTF-8"
export LC_IDENTIFICATION="it_IT.UTF-8"

# Colored man pages (& less colors) — raw escapes, no tput subprocesses
export LESS_TERMCAP_mb=$'\e[1;32m'     # bold green
export LESS_TERMCAP_md=$'\e[1;35m'     # bold purple
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;33;44m'  # bold yellow on blue
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;37m'   # bold underlined white
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_mr=$'\e[7m'        # reverse
export LESS_TERMCAP_mh=$'\e[2m'        # dim
export GROFF_NO_SGR=1                  # For Konsole and Gnome-terminal

# Extend PATH (earlier entries win). typeset -U drops duplicates,
# so nested shells (e.g. inside tmux) don't keep growing it.
typeset -U path PATH
path=(
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/opt/gnu-getopt/bin}  # gnu-getopt (macOS)
  ~/.config/scripts                                        # Local scripts
  ~/.local/bin                                             # Local scripts
  $path
)

# Key timeout for Vim mode
export KEYTIMEOUT=1

# History: huge, timestamped, written immediately, no dupes
HISTFILE=~/.zsh_history
HISTSIZE=1000000000
SAVEHIST=$HISTSIZE
setopt extended_history       # Save timestamps
setopt inc_append_history     # Write each command as soon as it's run
setopt hist_ignore_dups       # Don't record a command twice in a row
setopt hist_ignore_space      # Commands starting with a space aren't saved

# Set default Browser
(( $+commands[librewolf-bin] )) && export BROWSER="librewolf-bin"

# Tell GPG which terminal to show its passphrase prompt in
export GPG_TTY=$TTY
# To log into servers with a GPG key add `enable-ssh-support` to ~/.gnupg/gpg-agent.conf
#export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)

# SSH askpass (Linux only). macOS doesn't need one: passphrases are kept in the
# Keychain via `UseKeychain yes` + `AddKeysToAgent yes` in ~/.ssh/config,
# then run 'ssh-add --apple-use-keychain ~/.ssh/id_rsa'
(( $+commands[lxqt-openssh-askpass] )) && export SSH_ASKPASS="$commands[lxqt-openssh-askpass]"

# Xauthority
# Uncomment this line if you DON'T use a display manager
# (as in, you run "startx", or the DE/WM directly.)
#export XAUTHORITY=$HOME/.Xauthority

# CTRL-R -> Paste the selected command from history onto the command-line
# Change "copyq copy -" if you don't use CopyQ as your clipboard implementation
# with something like "xclip", "xsel", or "pbcopy".
export FZF_CTRL_R_OPTS="
  --bind 'ctrl-y:execute-silent(echo -n {2..} | copyq copy -)+abort'
  --color header:italic
  --header 'Press CTRL-Y to copy command into clipboard'"

# Use 'qq' as the completion trigger instead of '**'
export FZF_COMPLETION_TRIGGER='qq'

# Options for path completion (e.g. vim qq<TAB>)
#export FZF_COMPLETION_PATH_OPTS='--walker file,dir,follow,hidden'
export FZF_COMPLETION_PATH_OPTS='--walker file,dir,follow'

# Options for directory completion (e.g. cd qq<TAB>)
export FZF_COMPLETION_DIR_OPTS='--walker dir,follow'

# zsh-autosuggestions configuration (plain shell variables; the plugin reads them directly)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="bg=#dedede,fg=black"  # Style
ZSH_AUTOSUGGEST_STRATEGY=(history completion)          # How to generate suggestions

# Just in case
export DISABLE_TELEMETRY=1
export DO_NOT_TRACK=1

#> FUNCTIONS

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments ($@) to fzf.
_fzf_comprun() {
  local cmd=$1
  shift

  case "$cmd" in
    cd)           fzf --preview 'tree -C {} | head -200'   "$@" ;;
    export|unset) fzf --preview "eval 'echo \$'{}"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview 'bat -n --color=always {}' "$@" ;;
  esac
}

# Create a directory (and any parents) and cd into it
mkcd() {
  mkdir -p -- "$1" && cd -- "$1"
}

# Uninstall APKs on android phone using ADB
rm-apk() {
  adb uninstall --user 0 "$1"
}

rm-apk-safe() {
  adb shell cmd package uninstall -k "$1"
}

restore-apk() {
  adb shell cmd package install-existing "$1"
}

#< END FUNCTIONS

#> OPTIONS & KEYS

# Vim mode (set before plugins, so their key bindings aren't overridden)
bindkey -v

# Change directory without typing cd
setopt autocd

#> COMPLETIONS

# Kubernetes completions: generated once into a cache dir and regenerated only
# when the tool is updated, instead of running `<tool> completion zsh` every startup
_comp_cache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/completions"
[[ -d $_comp_cache ]] || mkdir -p "$_comp_cache"
fpath=("$_comp_cache" $fpath)
for _prog in cilium helm kubeadm kubectl; do
  if (( $+commands[$_prog] )) && [[ ! -s $_comp_cache/_$_prog || $commands[$_prog] -nt $_comp_cache/_$_prog ]]; then
    $_prog completion zsh >| "$_comp_cache/_$_prog" 2>/dev/null
  fi
done
unset _prog _comp_cache

zstyle ':completion:*' completer _extensions _complete _approximate                   # Enable all completers
zstyle ':completion:*' group-name ''                                                  # Group results
zstyle ':completion:*:*:-command-:*:*' group-order alias builtins functions commands  # Group order
zstyle ':completion:*' menu select                                                    # Show a menu
zstyle ':completion:*' squeeze-slashes true                                           # Expand // to /
zstyle ':completion:*:*:*:*:corrections' format '%F{yellow}!- %d (errors: %e) -!%f'   # Show corrections
zstyle ':completion:*:*:*:*:descriptions' format '%F{green}-- %d --%f'                # Show kind
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}                         # Add colors
zstyle ':completion:*:messages' format ' %F{magenta} -- %d --%f'                      # Show messages
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'             # Show warnings (none found)
zstyle ':completion::complete:*' use-cache 1                                          # Enable cache

autoload -Uz compinit && compinit
zmodload zsh/complist

# Bind Shift+TAB to go back in menu completions
bindkey -M menuselect '^[[Z' reverse-menu-complete

#> SOURCES

# Aliases
[[ -f ~/.aliases ]] && source ~/.aliases

# Command-not-found
#
# Arch: sudo pacman -S pkgfile
# Debian: sudo apt install command-not-found; sudo apt-file update
# Gentoo: install https://github.com/Nowa-Ammerlaan/command-not-found-gentoo
_source_first \
  /usr/share/doc/pkgfile/command-not-found.zsh \
  /etc/zsh_command_not_found \
  /etc/bash/bashrc.d/command-not-found.sh \
  ${HOMEBREW_REPOSITORY:-$HOMEBREW_PREFIX}/Library/Homebrew/command-not-found/handler.sh

# fzf: tab completions & reverse history search (https://github.com/junegunn/fzf)
# Falls back to the distro's files if 'fzf --zsh' doesn't work
#
# Arch: sudo pacman -S fzf
# Debian: sudo apt install fzf
# Gentoo: sudo emerge -a fzf
# MacOS: brew install fzf
if (( $+commands[fzf] )); then
  if _fzf_init="$(fzf --zsh 2>/dev/null)"; then
    eval "$_fzf_init"
  else
    _source_first /usr/share/fzf/key-bindings.zsh /usr/share/doc/fzf/examples/key-bindings.zsh
    _source_first /usr/share/fzf/completion.zsh /usr/share/doc/fzf/examples/completion.zsh
  fi
  unset _fzf_init
fi

# zsh-autosuggestions: fish-like autosuggestions (https://github.com/zsh-users/zsh-autosuggestions)
#
# Arch: sudo pacman -S zsh-autosuggestions
# Debian: sudo apt install zsh-autosuggestions
# Gentoo: git clone https://github.com/zsh-users/zsh-autosuggestions ~/software/zsh-autosuggestions
# macOS: brew install zsh-autosuggestions
_source_first \
  ~/software/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh \
  /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh}

# Fast Syntax Highlighting
#
# Arch, Debian, Gentoo: git clone https://github.com/zdharma-continuum/fast-syntax-highlighting ~/software/fsh
# macOS: brew install zsh-fast-syntax-highlighting
_source_first \
  ~/software/fsh/fast-syntax-highlighting.plugin.zsh \
  /usr/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh \
  ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh}

#< END SOURCES

# Keychain (ssh-agent management) — https://github.com/funtoo/keychain
# Uncomment to only run keychain outside the linux console, if ssh-agent is already running:
#if [[ $TERM != linux ]] && pidof ssh-agent &> /dev/null; then
#  eval "$(keychain --eval --agents ssh id_rsa)"
#fi

unset -f _source_first

# Starship prompt (https://starship.rs/guide)
# NOTE: your terminal must have a Nerd Font font, otherwise
# the symbols will not display properly.
#
# Arch: sudo pacman -S starship
# Debian: sudo apt install starship
# Gentoo: sudo emerge -a starship
# macOS: brew install starship
(( $+commands[starship] )) && eval "$(starship init zsh)"
