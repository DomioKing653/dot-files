-- Auto-open a second tab on startup so dual-pane is ready immediately
ya.manager_emit("tab_create", { current = true })
ya.manager_emit("tab_switch", { 0, relative = false })
