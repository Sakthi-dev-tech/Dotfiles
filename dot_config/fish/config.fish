/opt/homebrew/bin/brew shellenv fish | source
source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting

# aliases
alias vi=nvim
alias lg=lazygit
alias l=ls

# Initialize Conda and activate its base environment on startup.
if test -x "$HOME/miniconda3/bin/conda"
    "$HOME/miniconda3/bin/conda" shell.fish hook | source
    if not set -q CONDA_PREFIX
        conda activate base
    end
end

if test -x "$HOME/anaconda3/bin/conda"
    "$HOME/anaconda3/bin/conda" shell.fish hook | source
    if not set -q CONDA_PREFIX
        conda activate base
    end
end

zoxide init fish | source
starship init fish | source
set -gx EDITOR nvim
set -gx EDITOR nvim
set -gx VISUAL nvim

# opencode
fish_add_path /home/sakthi/.opencode/bin

# rive
fish_add_path ~/.rive/bin

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# ZVM
set -gx ZVM_INSTALL "$HOME/.zvm/self"
if test -d "$ZVM_INSTALL"
    set -gx PATH $PATH "$HOME/.zvm/bin"
    set -gx PATH $PATH "$ZVM_INSTALL"
end
