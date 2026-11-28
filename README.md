<p>
  <img src="svg/gnimu-icon-default-rounded.svg" alt="Gnimu icon" height="72">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="wordmark/gnimu-labs-wordmark-transparent-white.svg">
    <img src="wordmark/gnimu-labs-wordmark-transparent-navy.svg" alt="gnimu labs" height="72">
  </picture>
</p>

# Gnimu Labs branding

The icon, wordmarks and social cards for Gnimu Labs and its Gnimu projects. This repository is the single source for these files. The Gnimu repositories and [gnimu-labs.us](https://gnimu-labs.us) reference or copy them from here.

## Names

- **Gnimu Labs** is the maker: the name on the website, and the manufacturer name the devices report over Bluetooth.
- **Gnimu** is the name of the product line, and the base of each product's name: Gnimu (the GNSS+IMU device), Gnimu-CAN, Gnimu Monitor, and the Gnimu protocol.

Use the Gnimu Labs wordmark, with the icon, at the top of the website and of every Gnimu repository's README. The Gnimu wordmark on its own is the source the Gnimu Labs wordmark is built from, and is there for places that need just the product-line name.

## Layout

```
svg/         The icon as SVG: default, dark, light and tinted, each square and rounded,
             plus the mark on a transparent background
png/         The icon as 1024px PNG: default, dark, light and tinted
wordmark/    The "gnimu" and "gnimu labs" wordmarks as SVG and PNG, in navy and white
social/      The 1200x630 social cards for Gnimu Labs and Gnimu
tools/       Scripts that generate the Gnimu Labs wordmark and social card
```

## Which file to use

| Use | File |
|---|---|
| README header icon | `svg/gnimu-icon-default-rounded.svg` |
| Gnimu Labs wordmark on a light background | `wordmark/gnimu-labs-wordmark-transparent-navy.svg` |
| Gnimu Labs wordmark on a dark background | `wordmark/gnimu-labs-wordmark-transparent-white.svg` |
| Gnimu wordmark alone, on a light background | `wordmark/gnimu-wordmark-transparent-navy.svg` |
| Gnimu wordmark alone, on a dark background | `wordmark/gnimu-wordmark-transparent-white.svg` |
| Mark on a dark background, no tile | `svg/gnimu-mark-dark-transparent.svg` |
| App icon source | `png/gnimu-icon-default-1024.png` |
| Link previews for Gnimu Labs | `social/gnimu-labs-social-card.png` |
| Link previews for a Gnimu product | `social/gnimu-social-card.png` |

## Colours

| Name | Hex |
|---|---|
| Navy | `#0B1E38` |
| Blue | `#4DA3FF` |
| Yellow | `#FFD23F` |
| Red | `#FF3B30` |
| Grey | `#C3CEDD` |
| Off-white | `#F4F6F8` |
| Cream | `#FAF7F0` |

## Using the files in another README

Reference them by absolute URL, since relative paths cannot cross repositories. Every Gnimu README starts with the icon and the Gnimu Labs wordmark:

```html
<p>
  <img src="https://raw.githubusercontent.com/c20d-us/Gnimu-branding/main/svg/gnimu-icon-default-rounded.svg" alt="Gnimu icon" height="72">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/c20d-us/Gnimu-branding/main/wordmark/gnimu-labs-wordmark-transparent-white.svg">
    <img src="https://raw.githubusercontent.com/c20d-us/Gnimu-branding/main/wordmark/gnimu-labs-wordmark-transparent-navy.svg" alt="gnimu labs" height="72">
  </picture>
</p>
```

Renaming or moving a file here breaks every README that links to it, so keep the paths stable.

## License

These files are not open source. You may use them unmodified to refer to Gnimu Labs and the Gnimu projects; see the [usage policy](LICENSE.md) for what is and is not allowed.

## The Gnimu Labs wordmark

Both wordmarks are set in [Fredoka](https://fonts.google.com/specimen/Fredoka) SemiBold, which is under the SIL Open Font License. The Gnimu wordmark uses the font at 200px per em (a scale of 0.2), with its baseline at y=156 and its letter spacing tightened by 20 font units per letter. The Gnimu Labs wordmark is the Gnimu wordmark, unchanged, followed by " labs" set the same way.

The Gnimu Labs files are generated, so regenerate them rather than editing them by hand:

```bash
swift tools/labs-wordmark.swift wordmark/gnimu-wordmark-transparent-navy.svg path/to/Fredoka-SemiBold.ttf wordmark
swift tools/rasterize.swift wordmark/gnimu-labs-wordmark-navy-on-light.svg wordmark/gnimu-labs-wordmark-navy-on-light.png 2267
swift tools/rasterize.swift wordmark/gnimu-labs-wordmark-white-on-navy.svg wordmark/gnimu-labs-wordmark-white-on-navy.png 2267
swift tools/social-card.swift png/gnimu-icon-default-1024.png wordmark/gnimu-labs-wordmark-transparent-white.svg social/gnimu-labs-social-card.png "Open-source motorsports telemetry"
```

## Silkscreen logos

The silkscreen versions of the logo live with the board designs in [Gnimu-PCB](https://github.com/c20d-us/Gnimu-PCB/tree/main/silkscreen-logos).
