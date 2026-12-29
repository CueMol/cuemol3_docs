<!-- source: ja/reference/tools/surface-cutter.md @ d8bd85c -->

# Cutting by the slab plane (Cut by slab plane)

Cuts a Renderer or a molecular surface at the current near slab plane.
Choose **Tools &gt; Cut by slab plane...** to open the **Cut by slab plane** dialog.

![The Cut by slab plane dialog with Clip renderer selected](../../../assets/images/reference/tools/surface-cutter/dialog.webp){ width="380" .on-glb }

Choose the way of cutting with **Method**.

| Method | Description |
|---|---|
| **Clip renderer** (default) | Fixes the cutting plane to a Renderer. The Object is not modified, so the plane can be removed later. It can be used for any type of Renderer. |
| **Cut surface** | Cuts the molecular surface (MolSurfObj) itself and creates a mesh for the cross section. |
| **Remove clip** | Removes the plane fixed with **Clip renderer**. |

## Defining the cutting plane

The cutting plane is the **near slab plane** of the molecular view. Before opening the dialog, adjust the viewing direction, the viewpoint position and the slab so that the slab cuts the target and you can see inside
(see [Mouse and trackpad input](../../ui/mouse-input.md)).

## Cutting a Renderer (Clip renderer)

![Only the molecular surface of hemoglobin (4HHB) is cut. The cartoon and the hemes remain uncut](../../../assets/images/reference/tools/surface-cutter/clip-renderer.webp){ width="500" .on-glb }

| Item | Default | Description |
|---|---|---|
| **Target renderer** | — | The Renderer or Renderer group to cut. |
| **Cross section** | Renderer setting | How the cap on the cross section is filled. *Renderer setting* keeps the **Clip cap** setting of the Renderer. The other choices depend on the type of Renderer, and *No section* adds no cap. It is not shown for groups and for types of Renderer that get no caps. |

When you widen the slab after clicking **OK**, only the target Renderer remains cut. The plane is fixed to the Renderer,
so the position of the cut does not change when you rotate the molecule. How the cap is filled can be changed later with
**Clip cap** in the inspector.

To change the position of the cut, adjust the slab again and run the tool once more (the previous plane is replaced).
To revert, choose **Remove clip** and specify the Renderer in **Target renderer**. Both cutting and
removing can be undone with a single Undo.

For the properties and limitations of a Renderer that has been cut, see
[Clip plane of a Renderer](../renderers/common.md#clip-plane-of-a-renderer).

## Cutting a molecular surface (Cut surface)

| Item | Default | Description |
|---|---|---|
| **Target surface** | — | The molecular surface Object to cut |
| **Cross section** | Complete | How the cross section is handled (see the table below) |
| **Section mesh density (/A)** | 5.0 | Density of the triangle mesh created for the cross section. A larger value gives a finer mesh but takes longer to compute. |

The choices for **Cross section** are as follows.

| Cross section | Description |
|---|---|
| **Complete** | Puts the cut surface and the cross section in the same Object. |
| **Separately** | Puts the cut surface and the cross section in separate Objects. The cross section becomes a new Object named `sect_<original name>`. Use this when you want to color only the cross section differently. |
| **Section only** | Keeps only the cross section. |
| **No section** | Keeps only the cut surface (a surface with a hole and no cross section). |

Click **OK** to cut the surface at the current slab plane. The cut can be undone with a single Undo.

Right after you click OK, the cut can overlap with the clipping by the slab, so it may look as if nothing happened.
Rotate the molecule or widen the slab to confirm that the surface has been cut.

![A molecular surface cut with Cut surface](../../../assets/images/reference/tools/surface-cutter/cut-surface.webp){ width="500" .on-glb }

If you save the scene as a `.qsc` file, the cut surface is saved in its cut state.

!!! warning "Save the scene before cutting"
    If you cut again with a plane that interferes with a surface that has already been cut, an error may occur and the cross section may not be created.

## Using it from the Console

In the native mode of the [Console](../plugins/console/index.md), the following commands perform the same operations.

- `clip_renderer` fixes a plane to a Renderer. `cap` (`solid` / `surface` / `off`) specifies how the cap is filled, and
  `normal` and `point` specify a plane other than the slab. `remove_clip_plane` removes it.
- `cut_surface` cuts a molecular surface. `mode` specifies how the cross section is handled
  (`full` / `separate` / `sect` / `body`).

For each command, see the [Console command list](../plugins/console/commands.md).

## See also

- [Tools menu](../../menu/tools.md)
- [Generating a molecular surface](mol-surface.md) / [MolSurfObj (molecular surface)](../objects/molsurf.md)

---

*Verified against: CueMol3 3.0.11.592*
