-- Krystallos (κρύσταλλος, ice): the sea of glass like crystal before the Throne (Rev 4:6).
-- A look: its palette with the blue as the accent and the cyan as the second highlight,
-- translucent backgrounds, its fonts and shared values, dark (`look`) and light
-- (`light_look`). What it changes in single apps of the base is kosm_krystallos_base's.

-- Everything Krystallos' look sets. The functions below only hand them on.
local values = {
    palette = {
        black = "#041c26",
        white = "#a3c5cc",
        red = "#993d48",
        orange = "#995b2e",
        yellow = "#7a993d",
        green = "#3d9960",
        cyan = "#2e9990",
        blue = "#2e8799",
        purple = "#4d7399",
        magenta = "#845c99",
    },
    mode = "dark",
    -- The light palette swaps black and white, so the deep blue-black is the text and the ice
    -- its background, raised to OKLCH lightness 0.93. Every hue is 0.12 darker, chroma and hue
    -- kept, so it stays readable on the light background.
    light_palette = {
        black = "#041c26",
        white = "#d8ecf1",
        red = "#721829",
        orange = "#743903",
        yellow = "#587510",
        green = "#08743e",
        cyan = "#00756d",
        blue = "#006375",
        purple = "#2c5175",
        magenta = "#613a74",
    },
    -- Alpha of every app's background, where its program can show one.
    background_alpha = 0.5,
    font = {
        -- The first is the main font; apps that support fallbacks get the rest too.
        families = { "Maple Mono NFP", "Cascadia Code NF", "Adwaita Mono" },
        size = 13,
    },
    border = { size = 2, rounding = 10, rounding_power = 2.5 },
    gaps = { inner = 5, outer = 10 },
    -- Space between a terminal's text and its window edge, in pixels.
    padding = 10,
    -- No name: the cursor app's theme, Bibata in the look's colors.
    cursor = { size = 24 },
    -- How translucent windows blur what is behind them: whether at all, how far in pixels and
    -- how many passes, for every app that blurs.
    blur = { enabled = true, size = 20, passes = 4 },
    shadow = { range = 5, render_power = 4 },
    glow = { range = 5, render_power = 4 },
}

-- `palette` in `mode` with the blue as the accent and the cyan as the second highlight.
local function themeFor(palette, mode, name)
    local theme = kosm.Theme.from({
        palette = palette,
        mode = mode,
        roles = { accent = palette.blue, secondary = palette.cyan, link = palette.cyan },
        -- Blue and cyan instead of the default orange and green.
        code = { number = palette.blue, constant = palette.blue, string = palette.cyan },
    })
    theme.name = name
    theme.background_alpha = values.background_alpha
    return theme
end

-- Focused windows, menus, the launcher and notifications in the accent, the others in the
-- second highlight, dimmed so they read as unfocused; shadows and glows match them.
local active = { role = "accent" }
local inactive = { inactive_role = "secondary" }

-- Krystallos' look in `theme`: its fonts and shared values.
local function lookFor(theme)
    return {
        theme = theme,
        fonts = { families = values.font.families, size = values.font.size },
        values = {
            border_size = values.border.size,
            borders = { active = active, inactive = inactive },
            rounding = values.border.rounding,
            rounding_power = values.border.rounding_power,
            gaps = { inner = values.gaps.inner, outer = values.gaps.outer },
            padding = values.padding,
            shadow = { range = values.shadow.range, render_power = values.shadow.render_power, active = active, inactive = inactive },
            -- A null glow color is the borders'.
            glow = { range = values.glow.range, render_power = values.glow.render_power },
            cursor = values.cursor,
            blur = values.blur,
        },
    }
end

return {
    --- Krystallos' look: dark, translucent, blue and cyan on a deep blue-black.
    look = kosm.value(kosm_look.Look, function() return lookFor(themeFor(values.palette, values.mode, "Krystallos")) end),
    --- Krystallos' light look: the same, in its light palette.
    light_look = kosm.value(kosm_look.Look, function() return lookFor(themeFor(values.light_palette, "light", "Krystallos Light")) end),
}
