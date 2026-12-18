bind -N "flash.tmux" -T copy-mode-vi C-f run flash_tmux
bind -N "flash.tmux" -n C-f if "$forward_keys" {
  send 'C-f'
} {
  run flash_tmux
}

bind -N "Search command prompts" -T copy-mode-vi C-, send ,
bind -N "Search command prompts" -T copy-mode-vi , {
  send -X search-backward "(❯|❮)(.*[^[:space:]])?"
}

bind -N "Search command prompts" -n C-, if "$forward_keys" {
  send C-,
} {
  copy-mode -e
  send ,
  send n
}
