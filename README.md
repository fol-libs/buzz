# buzz

High-precision text, shaping, fallback, and font engine written in FOL.

## Features

- **Zero-C-shim bindings** (`binds.fol`) via FOL `pkg_config` C imports for FreeType2, Fontconfig, and HarfBuzz.
- **Unicode foundation** (`src/unicode/`): UTF-8/UTF-32 codecs, UAX #11 East Asian & emoji width, UAX #29 grapheme clusters, UAX #24 script detection, UAX #9 BiDi run resolution, UAX #14 line breaking, and semantic glyph categories.
- **Font specification & configuration** (`src/spec/`): Kitty-style `FontSpec` parser, PostScript-scoped OpenType feature tags, variable font axes, `symbol_map`, and `narrow_symbols`.
- **Metric & cell calibration** (`src/metrics/`, `src/constraint/`): Exact `pt`→`px` sizing, cell geometry, per-face fallback calibration (text, CJK, Nerd Font icons, symbols, emoji), and zero-clipping cell placement rules.
- **Font database & 8-tier fallback** (`src/fontdb/`): FreeType2 + Fontconfig + HarfBuzz face pool, stem darkening, deterministic 8-tier resolution (primary never shadowed, script-keyed cache, negative lookup cache).
- **Multi-font shaping** (`src/shape/`): BiDi-aware run itemizer, HarfBuzz shaping for both primary and fallback faces, OpenType features, and variable axes.
- **Native rasterization & analytical sprites** (`src/raster/`, `src/sprites/`): Native FreeType vector-fit, area-weighted fractional box downscaling, synthetic bold/italic, CBDT/SBIX/COLR color emoji, opt-in LCD subpixel rendering, Kitty OSC 66 sized text, and analytical pixel-exact sprites (Box Drawing, Block Elements, Powerline, Braille, Legacy Computing sextants/octants).
- **Caching, terminal grid, and rich text layout** (`src/cache/`, `src/grid/`, `src/layout/`): O(1) LRU `GlyphCache` + multi-plane `AtlasPacker` (R8, RGBA8, RGB3), O(1) ASCII fast-path terminal row shaper, and multi-line `TextBuffer` wrapping with cursor hit-testing and selection rectangles.
- **Diagnostic CLI** (`src/cli/`): `list`, `metrics`, `resolve`, `shape`, `render` (ASCII + pure-FOL PNG export), and `selftest`.

## Commands

```sh
oslo make verify        # fmt-check + typecheck + 76 unit tests + 59 native tests
oslo make test          # pure-FOL headless unit suite (zero C dependencies)
oslo make test-native   # live FreeType2/HarfBuzz/Fontconfig integration suite
oslo make build         # build release binary to .fol/install/bin/buzz
oslo make fmt           # format all .fol sources
```

## CLI Usage

```sh
buzz list
buzz metrics --font Goku --size 13
buzz resolve --font Goku --size 13 "a❄─مرحبا"
buzz shape   --font "DejaVu Sans Mono" --size 13 --features +liga,-calt "fn -> a !== b"
buzz render  --font Goku --size 13 --png out.png "a❄"
buzz selftest
```
