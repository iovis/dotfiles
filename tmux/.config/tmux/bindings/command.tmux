bind -N "Command mode" l {
  switch-client -T command
}

bind -N "Open btop" -T command b {
  new-window -Sn btop btop
}

bind -N "Open neovim with current pane contents" -T command v {
  run -C 'new-window -n capture:#{window_index}.#{pane_index} "tmux capture-pane -t #{pane_id} -Jp -S- | nvim + -"'
}

bind -N "Open lazygit" -T command g {
  new-window -S -c "#{pane_current_path}" -n lazygit lazygit
}

bind -N "Open htop" -T command h {
  new-window -Sn htop htop
}

bind -N "Open oil" -T command i {
  new-pane -A -x 60% -y 60% -c "#{pane_current_path}" nvim +"Oil --preview"
  move-pane -P centre
}

bind -N "Open numbat" -T command n {
  new-window -Sn numbat numbat
}

bind -N "Run just open" -T command o {
  run -b -c "#{pane_current_path}" "just open || gh repo view --web"
}

bind -N "Browse PRs for current branch" -T command p {
  run -b -c "#{pane_current_path}" "gh pr view --web"
}

bind -N "Reload tmux" -T command r {
  source "$XDG_CONFIG_HOME/tmux/tmux.conf"
  display "Tmux reloaded!"
}

bind -N "Open Notes" -T command u {
  new-window -Sn notes notes
}

bind -N "Open yazi" -T command y {
  new-window -S -c "#{pane_current_path}" -n yazi yazi
}

bind -N "Tmux customization mode" -T command z {
  customize-mode -Z
}

## Justfile
%hidden just_available="cd #{q:pane_current_path} && just --summary >/dev/null 2>&1"

bind -N "Run just picker" -T command j {
  if $just_available {
    new-pane -A -x 50% -y 60% -c "#{pane_current_path}" just_picker
    move-pane -P centre
  } {
    display-message "No usable justfile!"
  }
}

bind -N "Run just console" -T command c {
  if $just_available {
    new-window -S -c "#{pane_current_path}" -n console "just console || tmux display-message 'just console failed'"
  } {
    display-message "No usable justfile!"
  }
}

bind -N "Run just db" -T command d {
  if $just_available {
    new-window -S -c "#{pane_current_path}" -n db "just db || tmux display-message 'just db failed'"
  } {
    display-message "No usable justfile!"
  }
}

bind -N "Run just dev" -T command s {
  if $just_available {
    new-window -S -c "#{pane_current_path}" -n dev "just dev || tmux display-message 'just dev failed'"
  } {
    display-message "No usable justfile!"
  }
}

bind -N "Run just test" -T command t {
  if $just_available {
    new-window -d -c "#{pane_current_path}" -n test "just test || tmux display-message 'just test failed'"
  } {
    display-message "No usable justfile!"
  }
}
