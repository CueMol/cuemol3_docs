<!-- source: ja/reference/renderers/isosurf.md @ 976a0af -->

# isosurf (isosurface)

A Renderer that draws a scalar field such as an electron density map as an isosurface (surface).
Target Objects: density map (DensityMap) and electrostatic potential map (ElePotMap).

!!! info "In preparation"
    This page is only a skeleton. Details of each property will be added later.

## Overview

<!-- TODO(screenshot): example of an isosurf display -->

## Properties

For the common properties, see [Common Renderer properties](common.md).

### Isosurf

<!-- TODO(content): build the property table (inspector label / property name / default /
     description) from the isosurf inspector section and the C++ definition -->

Map kind
:   The kind of this map (*Crystallographic* / *Cryo-EM*). Read-only; it shows the result of the.
    **Map type** detection of the [DensityMap](../objects/densitymap.md#map-type)

Region
:   The range to display. *Auto* (default) becomes *Box around center* for crystallographic maps
    and *Full map* for cryo-EM maps.
    *Box around center* draws only the area around the view center and follows the movement of the viewpoint.
    *Full map* draws the entire map.

Level of detail
:   How many grid points to skip between reads. With *Auto* (default), when **Region** is *Full map*
    it picks the smallest value (a power of 2) at which the number of grid points in the drawn range fits within
    **LoD budget**; when **Region** is *Box around center* it uses all grid points.
    You can also specify a value directly, from *1 (full resolution)* to *8*

LoD budget
:   The number of grid points that *Auto* **Level of detail** tries to stay within. The unit, 1 Mcell, is
    about one million grid points. A larger value gives finer detail but makes drawing slower
    (default: 16 Mcell). Shown only when **Region** is *Full map*.

Refine on zoom
:   When ON (default), the drawn range is narrowed to the area around the viewpoint and redrawn in finer detail accordingly.
    When zoomed out, the whole map is drawn coarsely, and the part you zoom in on becomes finer.
    Shown only when **Region** is *Full map*.

Cap mode
:   Whether to close with a face the places where the isosurface is cut at the boundary of the displayed range. With *Auto* (default),
    the surface is closed when **Region** is *Full map* and for generated surface Objects, and is left open when
    **Region** is *Box around center*. *On* always closes it, and *Off* always leaves it open

Hide dust
:   When ON, small fragments (dust) of the isosurface that are separated from the main body are hidden (default: OFF).
    When turned ON, **Dust size** is 5. Turning it OFF again shows all fragments.

Dust size / Dust metric
:   The size of the fragments to hide, and how it is measured. Can be changed only when **Hide dust** is ON.
    When **Dust metric** is *Size* (default; the longest side of the box enclosing the fragment, in Å), *Area* (area, Å²),
    or *Volume* (volume, Å³), fragments whose value is **Dust size** or less are hidden.
    With *Largest N by size* / *Largest N by area* / *Largest N by volume*,
    only the **Dust size** largest fragments are kept.
    The size is measured on the isosurface after it is cut out by the displayed range (**Region**) and **Level of detail**.
    For this reason, with *Box around center*, a large density cut off at the edge of the range may be hidden
    as a small fragment.

Clip cap / Cap color / Cap grid
:   How the cap on the cross-section cut by the front plane of the slab is filled (*Solid color* / *Same as surface* / *Off*),
    the color used with *Solid color*, and the spacing of the grid used to compute the color with *Same as surface*. The default is *Solid color*, and
    the color is the surface color. (→ [Slab caps](common.md#slab-caps))

**Max grid size** and **Use periodic boundary** are shown only when **Region** is
*Box around center*.

The default color is light gray ([contour](contour.md), the contour mesh, is blue).

## See also

- [Renderer list](index.md)
- [contour](contour.md)
- [Material](material.md) / [Edge lines](edge-lines.md)

---

*Verified against: CueMol3 3.0.9.585*
