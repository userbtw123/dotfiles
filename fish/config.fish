if status is-interactive
# Commands to run in interactive sessions can go here
end

function fish_greeting
end

alias ls="lsd"
alias n="nvim"

fish_add_path ~/bin
fish_add_path ~/.config/emacs/bin

if status is-interactive
    cat ~/.cache/wal/sequences &
end
