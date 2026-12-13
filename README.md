# krystallos

Krystallos (κρύσταλλος, ice), a look for kosm: a deep blue-black with ice-white text, the blue
as the accent and the cyan as the second highlight, translucent backgrounds at alpha 0.5,
Maple Mono at 13, rounded corners and a soft glow. It is plain data (`kosm_look.Look`), so it
dresses anything that reads a look: the base's apps, a Starlight site, a project's own apps.

| Value | Gives |
|---|---|
| `look` | the dark look |
| `light_look` | the light look: the ice as the background, the hues 0.12 darker in OKLCH lightness |

```lua
local look = krystallos.look()
local base = kosm_base.from(look, "all")
local site = kosm_starlight.fromLook(krystallos.look())
```

What Krystallos changes in single apps of the base (Hyprland's blur colors, kitty's cursor
trail, ...) is in `krystallos_base`.

## The look

| Part | Value |
|---|---|
| palette | black `#041c26`, white `#a3c5cc`, red `#993d48`, orange `#995b2e`, yellow `#7a993d`, green `#3d9960`, cyan `#2e9990`, blue `#2e8799`, purple `#4d7399`, magenta `#845c99`; light: white `#d8ecf1`, the hues darker |
| roles | accent blue, secondary cyan, link cyan; code numbers and constants blue, strings cyan |
| translucency | `background_alpha` 0.5 |
| fonts | Maple Mono NFP, Cascadia Code NF, Adwaita Mono, at 13 |
| borders | 2 px; focused in the accent, unfocused in the second highlight dimmed; shadows and glows the same |
| shapes | rounding 10, rounding power 2.5, gaps 5 inside and 10 outside, padding 10 |
| depth | shadow range 5 and power 4, glow range 5 and power 4, blur 20 px in 4 passes |
| cursor | 24 px, the cursor app's own theme |

# ☦

```
   Ὤ
 Ὁ   Ν
Ι̅Ϲ̅ │ Χ̅Ϲ̅
───┼───
ΝΙ │ ΚΑ
   ☦
```

Εἰς δόξαν τοῦ Θεοῦ<br>
*To the glory of God*

Τῇ Ὑπεραγίᾳ Θεοτόκῳ δόξα<br>
*Glory to the Most Holy Theotokos*

Δόξα τῷ Θεῷ πάντων ἕνεκεν<br>
*Glory to God for all things*

ΑΜΗΝ

☦
