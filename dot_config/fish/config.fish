switch (uname)
    case Darwin
        if test -x /opt/homebrew/bin/brew
            /opt/homebrew/bin/brew shellenv fish | source
        else if test -x /usr/local/bin/brew
            /usr/local/bin/brew shellenv fish | source
        end
    case Linux
        if test -r /usr/share/cachyos-fish-config/cachyos-config.fish
            source /usr/share/cachyos-fish-config/cachyos-config.fish
        end
end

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

if command -q zoxide
    zoxide init fish | source
end
if command -q starship
    starship init fish | source
end
set -gx EDITOR nvim
set -gx VISUAL nvim

# opencode
fish_add_path "$HOME/.opencode/bin"

# rive
fish_add_path ~/.rive/bin

# Bun
export BUN_INSTALL="$HOME/.bun"
fish_add_path "$BUN_INSTALL/bin"

# ZVM
set -gx ZVM_INSTALL "$HOME/.zvm/self"
if test -d "$ZVM_INSTALL"
    set -gx PATH $PATH "$HOME/.zvm/bin"
    set -gx PATH $PATH "$ZVM_INSTALL"
end
