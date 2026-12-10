<!-- source: ja/reference/renderers/molsurf.md @ 976a0af -->

# molsurf (precomputed molecular surface)

A Renderer that draws an existing molecular surface Object.
Target Object: molecular surface (MolSurfObj). This is the only molecular Renderer whose target is not a molecular Object.

A molecular surface Object is generated with **Mol surface generation...** in the Tools menu
(→ [Generating a molecular surface](../tools/mol-surface.md)).

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example of a molsurf display -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### MolSurf

Clip cap / Cap color / Cap grid
:   How the cap on the cross-section cut by the front plane of the slab is filled (*Solid color* / *Same as surface* / *Off*),
    the color used with *Solid color*, and the spacing of the grid used to compute the color with *Same as surface*. The default is *Solid color*, and
    the color is the surface color. (→ [Slab caps](common.md#slab-caps))

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the molsurf inspector section and the C++ definition -->

## See also

- [Renderer list](index.md)
- [dsurface](dsurface.md)
- [dsurf2](dsurf2.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.9.585*
