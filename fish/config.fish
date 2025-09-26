# Set values
#Hide welcome message
set fish_greeting
set VIRTUAL_ENV_DISABLE_PROMPT 1
set -x MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -x BROWSER /usr/bin/firefox
set -x EDITOR /usr/bin/nvim
set -x VISUAL "$EDITOR"

# Environment setup
# Apply .profile: use this to put fish compatible .profile stuff in
if test -f ~/.fish_profile
    source ~/.fish_profile
end

# Add ~/.local/bin to PATH
if test -d ~/.local/bin
    if not contains -- ~/.local/bin $PATH
        set -p PATH ~/.local/bin
    end
end

# Add depot_tools to PATH
if test -d ~/Applications/depot_tools
    if not contains -- ~/Applications/depot_tools $PATH
        set -p PATH ~/Applications/depot_tools
    end
end

# zoxide setup
zoxide init fish | source

# jj setup
jj util completion fish | source

# Starship prompt
if status --is-interactive
    # Atuin Setup
    atuin init fish | source

    # Mcfly Setup
    /usr/local/bin/mcfly init fish | source

    source ("/usr/bin/starship" init fish --print-full-init | psub)
end

## Functions
# Functions needed for !! and !$ https://github.com/oh-my-fish/plugin-bang-bang
function __history_previous_command
    switch (commandline -t)
        case "!"
            commandline -t $history[1]
            commandline -f repaint
        case "*"
            commandline -i !
    end
end

function __history_previous_command_arguments
    switch (commandline -t)
        case "!"
            commandline -t ""
            commandline -f history-token-search-backward
        case "*"
            commandline -i '$'
    end
end

if [ "$fish_key_bindings" = fish_vi_key_bindings ]
    bind -Minsert ! __history_previous_command
    bind -Minsert '$' __history_previous_command_arguments
else
    bind ! __history_previous_command
    bind '$' __history_previous_command_arguments
end

# Fish command history
function history
    builtin history --show-time='%F %T '
end

function backup --argument filename
    cp $filename $filename.bak
end

# Copy DIR1 DIR2
function copy
    set count (count $argv | tr -d \n)
    if test "$count" = 2; and test -d "$argv[1]"
        set from (echo $argv[1] | trim-right /)
        set to (echo $argv[2])
        command cp -r $from $to
    else
        command cp $argv
    end
end

# Git Clone 
function gclone
    if begin
            set url $argv[1]
            string match -r '^https?://|^git@' $url >/dev/null
        end
        git clone $url
    end
end

## Useful aliases
# Replace ls with exa
alias ls='exa -al --color=always --group-directories-first --icons' # preferred listing
alias la='exa -a --color=always --group-directories-first --icons' # all files and dirs
alias ll='exa -l --color=always --group-directories-first --icons' # long format
alias lt='exa -aT --color=always --group-directories-first --icons' # tree listing
alias l.="exa -a | egrep '^\.'" # show only dotfiles
alias ip="ip -color"

# Replace some more things with better alternatives
alias cat='bat'
# [ ! -x /usr/bin/yay ] && [ -x /usr/bin/paru ] && alias yay='paru'

# Common use
alias grubup="sudo update-grub"
alias fixpacman="sudo rm /var/lib/pacman/db.lck"
alias tarnow='tar -acf '
alias untar='tar -xvf '
alias wget='wget -c '
alias rmpkg="sudo pacman -Rdd"
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias upd='/usr/bin/garuda-update'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias hw='hwinfo --short' # Hardware Info
alias big="expac -H M '%m\t%n' | sort -h | nl" # Sort installed packages according to size in MB
alias gitpkg='pacman -Q | grep -i "\-git" | wc -l' # List amount of -git packages

# User defined
alias hx='helix'
alias altserver='~/Downloads/AltServerData/AltServer-x86_64'
alias pgadmin='pgadmin.sh'

# Get fastest mirrors
alias mirror="sudo reflector -f 30 -l 30 --number 10 --verbose --save /etc/pacman.d/mirrorlist"
alias mirrord="sudo reflector --latest 50 --number 20 --sort delay --save /etc/pacman.d/mirrorlist"
alias mirrors="sudo reflector --latest 50 --number 20 --sort score --save /etc/pacman.d/mirrorlist"
alias mirrora="sudo reflector --latest 50 --number 20 --sort age --save /etc/pacman.d/mirrorlist"

# Help people new to Arch
alias apt='man pacman'
alias apt-get='man pacman'
alias please='sudo'
alias tb='nc termbin.com 9999'

# Cleanup orphaned packages
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'

# Get the error messages from journalctl
alias jctl="journalctl -p 3 -xb"

# Recent installed packages
alias rip="expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl"

# PHP/Larvel
alias artisan="php artisan"

# SeaOrm
alias sorm="sea-orm-cli"
alias sorm-mf="sea-orm-cli migrate fresh"
alias sorm-ge="sea-orm-cli generate entity -o entity/src -l"
alias sorm-gm="sea-orm-cli migrate generate"

# lazysql
alias lazysql="~/Downloads/lazysql"

# gcloud firestore emulator
alias firestore_emulator="gcloud emulators firestore start --host-port=localhost:8172"

# Docker
alias docker="sudo docker"
alias docker_stop_postgres_and_pgadmin="sudo docker stop postgres && sudo docker stop pgadmin4"
alias docker_start_postgres_and_pgadmin="sudo docker start postgres && sudo docker start pgadmin4"
alias docker_stop_mongodb="sudo docker stop mongodb"
alias docker_start_mongodb="sudo docker start mongodb"
alias dsm="sudo docker start mongo"
alias dpm="sudo docker stop mongo"

# nvim
alias anvim="NVIM_APPNAME=AstroNvim nvim"
alias nv="NVIM_APPNAME=NvChad nvim"

## SSH  
alias ssh-sandbox-sink="ssh airsmat@20.90.118.89 -i /home/will/config/keys/airsmat-sink-sandbox -o IdentitiesOnly=yes"
alias ssh-prod-sink="ssh airsmat@20.117.115.26 -i /home/will/config/keys/airsmat-prod-sink -o IdentitiesOnly=yes"
alias ssh-airsmat-prod="ssh airsmat@81.130.176.178 -i /home/will/config/keys/airsmat-prod -o IdentitiesOnly=yes"
alias ssh-airsmat-prod-gateway="ssh airsmat@81.130.176.180 -i /home/will/config/keys/airsmat-prod-gateway -o IdentitiesOnly=yes"
alias ssh-airsmat-sandbox-gateway="ssh airsmat@81.130.176.177 -i /home/will/config/keys/airsmat-sandbox-gateway -o IdentitiesOnly=yes"
alias ssh-airsmat-sandbox="ssh airsmat@20.77.2.58 -i /home/will/config/keys/airsmat-sandbox -o IdentitiesOnly=yes"
alias ssh-platform-dev="ssh airsmat@4.234.179.158 -i /home/will/config/keys/platform-server-dev -o IdentitiesOnly=yes"
alias ssh-prem-sink="ssh airsmat@81.130.176.179 -i /home/will/config/keys/sink-prem-prod -o IdentitiesOnly=yes"
alias ssh-eric="ssh root@172.234.30.34 -i /home/will/config/keys/eric-server-main -o IdentitiesOnly=yes"
alias ssh-on-prem-database="ssh airsmat@airsmat-database.netbird.selfhosted -i /home/will/config/keys/on-prem-database -o IdentitiesOnly=yes"
alias ssh-on-prem-backup="ssh airsmat@airsmat-backup-srv.netbird.selfhosted -i /home/will/config/keys/on-prem-backup-srv -o IdentitiesOnly=yes"
alias ssh-on-prem-sandbox-dev-application-vm="ssh airsmat@airsmat-sandbox-dev-application.netbird.selfhosted -i /home/will/config/keys/on-prem-sandbox-application-vm -o IdentitiesOnly=yes"
alias ssh-on-prem-production-application-vm="ssh airsmat@airsmat-production-application.netbird.selfhosted -i /home/will/config/keys/on-prem-production-application-vm -o IdentitiesOnly=yes"

# Abbreviations 
abbr --add gco git checkout
abbr --add gbM git branch -M
abbr --add gra git remote add origin
abbr --add gpuo git push -u origin

# keybindings
bind \cF fzf

export PATH="$PATH:/home/will/.foundry/bin"
export PATH="$PATH:/home/will/.cargo/bin"
export SYSROOT="/home/will/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu"

# Wasmer
export WASMER_DIR="/home/will/.wasmer"
[ -s "$WASMER_DIR/wasmer.sh" ] && source "$WASMER_DIR/wasmer.sh"

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/home/will/google-cloud-sdk/path.fish.inc' ]
    . '/home/will/google-cloud-sdk/path.fish.inc'
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

set -gx PATH /run/user/1000/fnm_multishells/110984_1731180657834/bin $PATH
set -gx FNM_MULTISHELL_PATH /run/user/1000/fnm_multishells/110984_1731180657834
set -gx FNM_VERSION_FILE_STRATEGY local
set -gx FNM_DIR "/home/will/.local/share/fnm"
set -gx FNM_LOGLEVEL info
set -gx FNM_NODE_DIST_MIRROR "https://nodejs.org/dist"
set -gx FNM_COREPACK_ENABLED false
set -gx FNM_RESOLVE_ENGINES false
set -gx FNM_ARCH x64

if status --is-interactive
    set -Ux PYENV_ROOT $HOME/.pyenv
    fish_add_path $PYENV_ROOT/bin

    pyenv init - | source
end
set -gx GOPATH $HOME/go
set -gx PATH $PATH $GOPATH/bin
set -x CHROME_EXECUTABLE /usr/bin/chromium-browser
set -g PATH /usr/local/bin/flutter/bin $PATH
set -g PATH ~/.pub-cache/bin $PATH
alias claude="/home/will/.claude/local/claude"
