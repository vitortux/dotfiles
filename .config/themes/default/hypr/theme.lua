-- The common look-and-feel module supplies the default appearance.
local active_border = {
    colors = { "rgba(33ccffee)", "rgba(00ff99ee)" },
    angle = 45,
}
local inactive_border = "rgba(595959aa)"

return {
    overrides = {
        group = {
            col = {
                border_active = active_border,
                border_inactive = inactive_border,
            },
            groupbar = {
                col = {
                    active = active_border,
                    inactive = inactive_border,
                },
            },
        },
    },
}
