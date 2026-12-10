<!-- source: ja/reference/renderers/cpk.md @ 976a0af -->

# cpk (space-filling model)

A Renderer that draws a space-filling model, with each atom shown as a sphere of its van der Waals radius.
Target Object: molecule (MolCoord). The implementation class is CPK2Renderer.

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example of a cpk display -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### Atom radii

### Detail

Clip cap / Cap color
:   How the cap on the cross-section cut by the front plane of the slab is filled (*Atom colors* / *Solid color* / *Off*), and
    the color used with *Solid color*. The default is *Atom colors*, where atom spheres and bond sticks each cap themselves in their own color.
    (→ [Slab caps](common.md#slab-caps))

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the cpk inspector section and the C++ definition -->

## See also

- [Renderer list](index.md)
- [ballstick](ballstick.md)
- [dsurface](dsurface.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.9.585*
