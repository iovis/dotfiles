# Automates saving and restoring sessions on the default tmux server
# Use `tmux -L NAME` to skip
%if #{==:#{b:socket_path},default}
  set-hook -g @plugins-ready {
    # Save every 120 seconds
    # - #{t/d:start_time} gives the server's uptime in seconds.
    # - #{e|/:...,120} divides it by 120 using integer division (2 minutes)
    # - set-hook -gB fires whenever the result changes.
    set-hook -gB '@resurrect-autosave::#{e|/:#{t/d:start_time},120}' {
      run -b '"#{@resurrect-save-script-path}" quiet'
    }

    # Restore at initialization
    # - Check at parse time, before plugin initialization and the first session.
    %if #{==:#{server_sessions},0}
      run -b '"#{@resurrect-restore-script-path}"'
    %endif
  }
%endif
