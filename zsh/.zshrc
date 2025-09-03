# ============================
#   Zsh Configuration (base)
#   Location: ~/src/dotfiles/zsh/.zshrc
#   Purpose: Make your shell comfortable, consistent, and reproducible
# ============================

# --- Environment ---

# 1. Set your default text editor.
#    Many CLI tools (like git commit, crontab -e, visudo) will open whatever
#    program is named in $EDITOR. Here we point it to Neovim, which you said
#    you want to learn.
export EDITOR="nvim"

# 2. Add your personal bin directory to PATH.
#    That way, if you write small scripts and put them in ~/src/bin or ~/.local/bin,
#    you can run them just by typing their name.
export PATH="$HOME/.local/bin:$PATH"

# 3. Source a local override file, *if it exists*.
#    `[ -f "$HOME/.zshrc.local" ]` means “if this file exists and is a regular file…”
#    `&&` means “then do the next command”.
#    `source` reads the file into your shell session.
#    This is how you keep secrets or machine-specific tweaks OUT of Git.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"


# --- History (searchable, shared across terminals) ---

# 4. Where zsh writes your command history on disk.
HISTFILE=$HOME/.zsh_history

# 5. How many past commands zsh keeps in memory during a single session.
HISTSIZE=100000

# 6. How many commands to keep in the on-disk history file.
SAVEHIST=100000

# 7. Save each command to disk as soon as it’s run, not just on exit.
#    (Prevents losing history if the shell crashes.)
setopt INC_APPEND_HISTORY

# 8. Share history in real-time across multiple open terminals.
#    Example: run `ping` in one tmux pane, then press Ctrl-R in another and see it.
setopt SHARE_HISTORY

# 9. Don’t keep duplicate commands in history (keeps it clean).
setopt HIST_IGNORE_ALL_DUPS

# 10. Collapse extra spaces in commands before saving to history.
setopt HIST_REDUCE_BLANKS


# --- Quality-of-life options ---

# 11. If you type a directory name, `zsh` will automatically `cd` into it.
#     Saves keystrokes when navigating.
setopt AUTO_CD

# 12. Turn off the “beep” when you make a typo.
setopt NO_BEEP

# 13. Ask if you mistype a directory name when using `cd`.
#     Example: typing `cd /ect` will suggest `cd /etc`.
setopt CORRECT


# --- Completion system ---

# 14. Autoload the completion system function (lazy-loaded).
autoload -Uz compinit

# 15. Initialize zsh’s completion tables (TAB completion won’t work without this).
compinit

# 16. Show a selection menu when there are multiple completions.
zstyle ':completion:*' menu select

# 17. Make completion case-insensitive and a little fuzzy.
#     - `m:{a-zA-Z}={A-Za-z}` → match “doc” to “Documents”.
#     - `r:|=* l:|=*` → match substrings anywhere, not just at the start.
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=* l:|=*'


# --- Aliases (shortcuts you’ll use constantly) ---

alias cls='clear'                          # Clear screen (familiar if you used Windows)
alias ll='ls -alF'                          # Long listing with hidden files
alias la='ls -A'                            # All files except . and ..
alias gs='git status -sb'                   # Short git status with branch info
alias gp='git pull --rebase --autostash'    # Cleaner git pull
alias gl='git log --oneline --graph -n 20'  # Pretty git log
alias v='nvim'                              # Quick open neovim
alias ta='tmux attach -t main || tmux new -s main'  # Attach or create tmux session

# --- Cross-distro command name shims ---

# On Ubuntu, bat is installed as `batcat`. This alias lets you just type `bat`.
command -v batcat >/dev/null 2>&1 && alias bat='batcat'

# On Ubuntu, fd is installed as `fdfind`. This alias lets you just type `fd`.
command -v fdfind  >/dev/null 2>&1 && alias fd='fdfind'

