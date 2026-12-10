<!-- source: ja/reference/renderers/common.md @ ba3916c -->

# Common Renderer properties

These properties are shared by all Renderers. They appear in the **Basic settings** and **Edge lines** sections
at the top of the **Properties** tab of the property inspector
(→ [Property inspector](../../ui/inspector.md)).

## Basic settings

Name
:   The name of the Renderer. It must be unique within the scene.

Selection
:   A [selection expression](../selection.md) that specifies the range drawn by this Renderer.
    Effective only for Renderers that target molecules (MolCoord).

Visible
:   Toggles visibility. Linked to the eye icon in the scene tree.

Locked
:   Lock. When ON, the Renderer is excluded from editing operations.

## Material and opacity

Material
:   Specifies the material. The default is empty (not specified), in which case `default` is applied
    → [Material](material.md)

Opacity
:   Opacity. 1 is fully opaque; the closer to 0, the more transparent.

### How translucent Renderers overlap

A Renderer whose Opacity is below 1 is composited over the background in the molecular view with the same method as
in the rendering window (Umbreon).

- Within one Renderer, only the frontmost surface is visible. Its own back faces do not show through
  as a mottled pattern.
- When translucent Renderers overlap, the color is the same regardless of the order in which they are drawn.
- Labels with **Label on top** turned ON stay displayed on top of translucent Renderers.
- Translucent Renderers do not cast ambient occlusion shading. Wrapping a molecule in a translucent surface
  does not darken the structure inside. Ambient occlusion is not applied to the translucent Renderer itself
  either.

For the compositing settings in the rendering window, see **Transparency** in
[Rendering](../rendering.md#transparency).

## Slab caps

When the molecule is cut by the front plane of the slab, the cut can be closed with a flat face (a cap).
The inside no longer looks hollow, and the cut looks like the cross-section of a solid object.

![The molecular surface of hemoglobin (4HHB) cut by the slab. From left: Slab caps OFF, Clip cap Solid color (Cap color gray), and Same as surface](../../../assets/images/reference/renderers/common/slab-caps.webp){ .on-glb }

Whether caps are added is switched by a single switch for the scene. Turn ON **Slab caps** in the
[View panel](../../ui/side-panels.md#view-panel) in the Explorer (default: OFF).
How the caps are filled is set per Renderer.

![The Slab caps switch in the View panel of the Explorer](../../../assets/images/reference/renderers/common/view-slab-caps.webp){ width="304" .on-glb }

The Renderers that get caps are listed below. Each Renderer's own section (**Detail** for cpk,
**Nucleic acid** for nucl, and the section named after the Renderer for the others) has the **Clip cap** and **Cap color** rows.

| Renderer | Clip cap choices (first is the default) | Cap color default |
|---|---|---|
| [isosurf](isosurf.md) / [dsurface](dsurface.md) / [molsurf](molsurf.md) | *Solid color* / *Same as surface* / *Off* | Surface color |
| [cpk](cpk.md) / [ballstick](ballstick.md) / [tracestick](tracestick.md) | *Atom colors* / *Solid color* / *Off* | White |
| [tube](tube.md) / [ribbon](ribbon.md) / [cartoon](cartoon.md) / [nucl](nucl.md) | *Solid color* / *Off* | White |

Clip cap
:   How the cap is filled. *Solid color* fills it with the single color of **Cap color**. *Same as surface* fills it the same way
    as the surface, with the color of the atoms at the position of the cut (for `multigrad` / `potential` coloring, the color of the map value).
    With *Atom colors*, atom spheres and bond sticks each cap themselves in their own color. *Off* adds no caps
    for this Renderer only. It can be set even when **Slab caps** is OFF (it takes effect when ON).

Cap color
:   Color of the cap with *Solid color*. For surface Renderers, the surface color is used while it is not set.

Cap grid
:   Spacing of the grid used to compute the cap color with *Same as surface* (0.1-10 Å, default 1 Å).
    Only surface Renderers have it.

- Translucent surfaces also get caps with the same transparency as the surface.
- The ring plates of ballstick also get caps. Overlapping atom spheres and cartoon elements get caps as a single shape.
- Clicking a cap of a surface or tube selects nothing (nor does the back face seen through the cut).
  Clicking a cap of an atom sphere or bond stick selects that atom.
- Images in the rendering window (Umbreon) get the same caps as the molecular view.
- In ChX console, caps are switched with `surface cap true` / `surface cap false`.

!!! note "When caps are not added"
    - Images exported with POV-Ray
    - Isosurfaces with small fragments hidden (**Hide dust**), and isosurfaces that show only the area around the molecule
    - Tubes whose end shape is *none*, when **Segment-end fade out** is ON, and wireframe display

    For large molecules, adding caps can make rotation slow.

## Edge lines

Edge type
:   Type of edge line (None / Edges / Silhouette)

Width
:   Width of the edge line (in Å)

Color
:   Color of the edge line

Renderers that have no faces (simple / trace / spline / contour / gpu_mapmesh, selection highlight,
unit cell, [namelabel](namelabel.md)) do not show the edge line settings.
→ [Edge lines](edge-lines.md)

!!! info "In preparation"
    A list of the default value, value range and property name (key in the Generic tab)
    of each property will be added later.

<!-- TODO(content): Build the property table (inspector label / property name / type / default)
     from RendererCommonSection.tsx and the C++ Renderer.qif -->

## See also

- [Renderer list](index.md)
- [Material](material.md) / [Edge lines](edge-lines.md)
- [Selection expression syntax](../selection.md)

---

*Verified against: CueMol3 3.0.9.585*
