ZGEN_DIR="$XDG_DATA_HOME/zsh/zgenom"
ZGEN_SRC="$ZGEN_DIR/zgenom.zsh"

[ -d "$ZGEN_DIR" ] || git clone https://github.com/jandamm/zgenom "$ZGEN_DIR"
ZGEN_CUSTOM_COMPDUMP=$ZSH_CACHE/zcompdump
ZGEN_AUTOLOAD_COMPINIT=0 # We run compinit ourselves to track changes better.
source $ZGEN_SRC
zgenom autoupdate --background
if ! zgenom saved; then
    print "Creating a zgenom save"
    zgenom load hlissner/zsh-autopair autopair.zsh
    zgenom load zsh-users/zsh-history-substring-search
    [ -z "$SSH_CONNECTION" ] && zgenom load zdharma-continuum/fast-syntax-highlighting
    zgenom save
fi

autoload -Uz compinit && compinit -d $ZGEN_CUSTOM_COMPDUMP

# TODO: Is this run twice?
autopair-init

eval "$(zoxide init zsh)"
