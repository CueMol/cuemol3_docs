<!-- source: ja/reference/renderers/trace.md @ 8419f7b -->

# trace (Cα trace)

A Renderer that draws the pivot atoms of the main chain (Cα in proteins) connected by lines.
Target Object: molecule (MolCoord). Its settings are the line width, shared with [simple](simple.md), and Link mode.

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example display of trace -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### Trace

Link mode
:   How the connection of the main chain is judged (*C-N link* / *CA link*). The default is *C-N link*.
    (→ [Link mode](common.md#link-mode))

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the trace inspector section and the C++ definition -->

## See also

- [Renderer list](index.md)
- [simple](simple.md)
- [spline](spline.md)
- [tube](tube.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.10.586*
