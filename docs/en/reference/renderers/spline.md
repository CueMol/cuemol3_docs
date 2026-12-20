<!-- source: ja/reference/renderers/spline.md @ 8419f7b -->

# spline

A Renderer that draws the main chain as a smoothed spline curve using lines.
Target Object: molecule (MolCoord).

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example of spline display -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### Spline

Link mode
:   How the connection of the main chain is judged (*C-N link* / *CA link*). The default is *C-N link*.
    (→ [Link mode](common.md#link-mode))

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the spline inspector section and the C++ definition -->

## See also

- [Renderer list](index.md)
- [trace](trace.md)
- [tube](tube.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.10.586*
