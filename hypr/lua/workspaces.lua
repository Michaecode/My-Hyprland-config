-- Workspace-to-monitor assignments and persistence.
-- Only workspaces 1, 2 and 3 were marked persistent in the original config.

hl.workspace_rule({
    workspace = "3",
    monitor = "HDMI-A-5",
    persistent = true,
})

hl.workspace_rule({
    workspace = "1",
    monitor = "eDP-1",
    persistent = true,
})

hl.workspace_rule({
    workspace = "2",
    monitor = "DP-1",
    persistent = true,
})
