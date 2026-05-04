return {
  entry = function()
    local n = #cx.tabs
    if n < 2 then
      ya.notify({
        content = "No second tab — press 't' to open one",
        level   = "warn",
        timeout = 3,
      })
      return
    end

    -- Cut the selected/hovered items
    ya.manager_emit("yank", { cut = true })

    -- Switch to the other tab, paste, then switch back
    ya.manager_emit("tab_switch", { 1, relative = true })
    ya.manager_emit("paste", {})
    ya.manager_emit("tab_switch", { -1, relative = true })
  end,
}
