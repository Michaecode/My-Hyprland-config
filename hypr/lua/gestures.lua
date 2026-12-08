-- Three-finger horizontal workspace swipe

hl.config({
    gestures = {
        workspace_swipe_distance = 800,
        workspace_swipe_invert = true,
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
