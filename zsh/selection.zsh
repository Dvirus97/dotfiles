# Enable standard Shift+Arrow text selection and replacement in Zsh command line

function _select_with_shift() {
    if (( !REGION_ACTIVE )); then
        zle set-mark-command
    fi
    zle "$1"
}

function _move_without_shift() {
    REGION_ACTIVE=0
    zle "$1"
}

function _delete_selected_region() {
    if (( REGION_ACTIVE )); then
        zle kill-region
    else
        zle backward-delete-char
    fi
}

zle -N _delete_selected_region

for widget in backward-char forward-char backward-word forward-word beginning-of-line end-of-line; do
    eval "function _sel_$widget() { _select_with_shift $widget; }"
    eval "function _mov_$widget() { _move_without_shift $widget; }"
    zle -N "_sel_$widget"
    zle -N "_mov_$widget"
done

# Standard Arrow keys (clear selection and move)
bindkey '^[[D'  _mov_backward-char
bindkey '^[[C'  _mov_forward-char
bindkey '^[b'   _mov_backward-word
bindkey '^[f'   _mov_forward-word
bindkey '^A'    _mov_beginning-of-line
bindkey '^E'    _mov_end-of-line

# Shift + Arrow keys (select characters, words, or lines)
bindkey '^[[1;2D' _sel_backward-char
bindkey '^[[1;2C' _sel_forward-char
bindkey '^[[1;4D' _sel_backward-word
bindkey '^[[1;4C' _sel_forward-word
bindkey '^[[1;9D' _sel_beginning-of-line
bindkey '^[[1;9C' _sel_end-of-line

# Backspace deletes selected text if active
bindkey '^?' _delete_selected_region

# Multi-step Undo (Cmd+Z) and Redo (Cmd+Shift+Z)
bindkey '^[[201~' undo
bindkey '^[[202~' redo
