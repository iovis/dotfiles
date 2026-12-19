local widgets = {}

function widgets.toggle(command, opts)
  local class = (opts and opts.class) or command
  local selector = ("class:^widget\\.%s$"):format(class)
  local launch = ("kitty --class=widget.%s -e %s"):format(class, command)

  return function()
    local window = hl.get_window(selector)
    if window then
      hl.dispatch(hl.dsp.window.close({ window = window }))
    else
      hl.exec_cmd(launch)
    end
  end
end

return widgets
