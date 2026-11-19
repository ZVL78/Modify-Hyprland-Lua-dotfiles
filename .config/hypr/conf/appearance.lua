--  █████╗ ██████╗ ██████╗ ███████╗ █████╗ ██████╗  █████╗ ███╗   ██╗ ██████╗███████╗
-- ██╔══██╗██╔══██╗██╔══██╗██╔════╝██╔══██╗██╔══██╗██╔══██╗████╗  ██║██╔════╝██╔════╝
-- ███████║██████╔╝██████╔╝█████╗  ███████║██████╔╝███████║██╔██╗ ██║██║     █████╗
-- ██╔══██║██╔═══╝ ██╔═══╝ ██╔══╝  ██╔══██║██╔══██╗██╔══██║██║╚██╗██║██║     ██╔══╝
-- ██║  ██║██║     ██║     ███████╗██║  ██║██║  ██║██║  ██║██║ ╚████║╚██████╗███████╗
-- ╚═╝  ╚═╝╚═╝     ╚═╝     ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝╚══════╝
-------------------------------------------------------------------------------------


hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 5,

        border_size = 1,

        col = {
            active_border = "rgba(282828ff)",
            inactive_border = "rgba(202020ff)",
        },

        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 3,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(000000cc)",
        },

        blur = {
            enabled = false,
            size = 1,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
        },
    },

    -- Plugin settings are retained from the original config.
--    plugin = {
--        hyprbars = {
--            bar_height = 2,
--            bar_color = "rgba(707070ff)",
--            bar_title_enabled = false,
--        },
--    },
})

-- Layer rules from the original appearance.conf.
-- The source contains the Waybar blur rule twice; both copies are retained.
hl.layer_rule({
    match = { namespace = "waybar" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "waybar" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "waybar" },
    ignore_alpha = 0.2,
})

hl.layer_rule({
    match = { namespace = "logout_dialog" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    ignore_alpha = 0.2,
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    ignore_alpha = 0.2,
})
