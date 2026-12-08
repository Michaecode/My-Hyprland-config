-- Keyboard layouts and touchpad behavior

hl.config({
    input = {
        kb_layout = "us,es,it",
        kb_options = "grp:win_space_toggle",
        follow_mouse = 1,

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },
})
