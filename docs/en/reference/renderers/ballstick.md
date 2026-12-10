<!-- source: ja/reference/renderers/ballstick.md @ 976a0af -->

# ballstick

A Renderer that draws atoms as spheres and bonds as cylinders.
Target Object: molecule (MolCoord).

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example display of ballstick -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### Ball and stick

Clip cap / Cap color
:   How the cap on the cross-section cut by the front plane of the slab is filled (*Atom colors* / *Solid color* / *Off*), and
    the color used with *Solid color*. The default is *Atom colors*, where atom spheres and bond sticks each cap themselves in their own color.
    (→ [Slab caps](common.md#slab-caps))

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the ballstick inspector section and the C++ definition -->

## See also

- [Renderer list](index.md)
- [cpk](cpk.md)
- [simple](simple.md)
- [anisou](anisou.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.9.585*
