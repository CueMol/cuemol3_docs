<!-- source: ja/reference/objects/densitymap.md @ d8bd85c -->

# DensityMap (density map)

An Object that holds a three-dimensional scalar field such as an electron density map.

!!! info "In preparation"
    The list of properties will be added later.

## Creating

Load a density map file or a structure factor file with **Open File...** in the File menu,
or fetch one with **Get PDB...**. Get PDB can also fetch cryo-EM maps from EMDB
(→ [File menu](../../menu/file.md), [Fetching from the PDB](../get-pdb.md)).

## Properties

<!-- TODO(content): write the densitymap property table (name / type / description)
     from the C++ qif definition and the inspector -->

### Map type

Crystallographic maps (periodic) and cryo-EM maps (non-periodic) are handled separately.
The type is detected automatically from the file header, and it determines the default display range
(→ **Region** of [contour](../renderers/contour.md) / [isosurf](../renderers/isosurf.md)),
the unit of the contour level (see [below](#level-units)), and the default style applied to the Renderer (*Default* / *Cryo-EM*).

To change the detected type, specify **Map type** on the options screen shown when opening the file (for CCP4/MRC) as one of
*Auto (from header)* / *Crystallographic (periodic)* / *Cryo-EM (whole map, level of detail)*
(→ [File menu](../../menu/file.md)). After loading, it can be changed with
**Map type** in the **Density map** section of the **Properties** tab of the property inspector.
The detection result is shown in **Effective kind** in the same section.
When Map type is changed, the contour / isosurf styles are also switched between *Default* and *Cryo-EM*
(a Renderer that you have set to a different style is left unchanged).

### Level units

The contour level is held in a unit that depends on the map type. For crystallographic maps it is σ
(the unit in which the standard deviation of the map is 1; default 1.1), and for cryo-EM maps it is the top percentage
of grid point values to be enclosed (default: top 1 %). **Level** in the Density map panel also accepts
other units (→ [Side panels](../../ui/side-panels.md#density-map-panel)).

| Unit | Maps | Meaning |
|---|---|---|
| σ | Both | Multiple of the standard deviation of the map |
| abs | Both | Density value of the map (absolute value) |
| % | Cryo-EM | Top percentage of grid point values to be enclosed |
| kDa | Cryo-EM | Mass of protein corresponding to the volume enclosed by the isosurface (1.21 Å³ per Da) |

Use kDa only as a guide. The volume enclosed at the level recommended by the depositors is usually much smaller than the
volume of the model, so entering the actual molecular weight gives a rather low level. The level moves in 256 steps, so a value
entered in % or kDa becomes the value of the nearest step. σ and kDa chosen for a cryo-EM map are not saved in the scene.

### Origin

The ORIGIN of MRC files is also read, so a map whose origin is not 0 overlaps correctly
with a model fitted to it.

### Blurring and sharpening (Filter)

A B-factor filter can be applied to a map to blur it or to sharpen its details.
Set it with **Filter** in the Density map panel, or in the **Filter** section of the property inspector.

B-factor
:   A positive value blurs the map, and a negative value sharpens the details (-200 to 200 Å²). 0 means no filter.
    Blurring a cryo-EM map reduces noise and makes the overall shape easier to see.

Resolution limit (Res. limit in the panel)
:   When sharpening, removes the components at a higher resolution than this. With 0 (default), it is decided automatically.
    For a map calculated from the structure factors of an MTZ or mmCIF file, it is the resolution of the data.
    Map files such as cryo-EM maps carry no resolution information, so the value is decided from the grid spacing, and
    noise is sharpened as well. Enter the reported resolution.

- The filter is a setting of the map. It is covered by Undo and saved in the scene. The original data is kept, so it can be reverted at any time.
- It can be used for maps of up to 64 million grid points (equivalent to a grid of 400 on each side). For a large map,
  the display follows dragging more slowly.
- In the [Console](../plugins/console/index.md), it can be set with `set_map_filter` in native mode, and with
  `volume gaussian` / `volume sharpen` in ChX console.

## Supported Renderers

[contour](../renderers/contour.md) / [isosurf](../renderers/isosurf.md) /
[gpu_mapmesh](../renderers/gpu_mapmesh.md)

The display range and contour level can also be adjusted from the Density map panel
(→ [Side panels](../../ui/side-panels.md)).

## See also

- [List of Objects](index.md)
- [Renderers](../renderers/index.md)

---

*Verified against: CueMol3 3.0.11.592*
