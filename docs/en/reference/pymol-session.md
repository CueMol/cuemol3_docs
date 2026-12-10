<!-- source: ja/reference/pymol-session.md @ 976a0af -->

# Loading PyMOL sessions (.pse)

Session files saved by PyMOL (`.pse`) are opened as CueMol3 scenes.
The PyMOL appearance (view, colors, representations, measurements, labels, and maps) is reproduced by
converting it into CueMol Objects and Renderers. The result does not look exactly the same as in PyMOL, and
anything that could not be carried over is listed after loading.

## Opening

- Open the file with **File &gt; Open Scene...** (++cmd+shift+o++). The file type list includes
  **PyMOL Session (\*.pse)** (it does not appear in the list of **File &gt; Open File...**).
- A `.pse` file can also be opened by dropping it onto the CueMol3 window, or from **Open Recent**.
- It opens in the same place as a `.qsc` file: in the front tab if that scene has just been created and is empty,
  otherwise in a new tab. The scene name is the file name (without the extension).
- It can also be opened with `load x.pse` in the [PyM console](plugins/console/pymconsole.md).

Sessions saved by PyMOL 2.x (Python 3) and PyMOL 1.x can be read.

## What is carried over

### View and background

- The view (rotation, center, distance, zoom) and the choice of perspective or orthographic projection are
  carried over. The view goes into the `__current` camera (→ [Camera](camera.md#__current)).
- The slab is set to a width that cuts neither of PyMOL's front and back clipping planes (the clipping itself is not carried over).
- The background color is carried over.

### Representations

PyMOL representations become the following Renderers. Each Renderer is named `pym:<representation name>`.

| PyMOL | CueMol Renderer | Name |
|---|---|---|
| sticks | [ballstick](renderers/ballstick.md) | `pym:sticks` |
| spheres / nb_spheres | [cpk](renderers/cpk.md) | `pym:spheres` |
| cartoon (protein) | [ribbon](renderers/ribbon.md) ([tube](renderers/tube.md) for a cartoon that is all tube) | `pym:cartoon` |
| cartoon (nucleic acid) | [tube](renderers/tube.md) and [nucl](renderers/nucl.md) | `pym:nucltube` / `pym:nucl` |
| ribbon | [tracestick](renderers/tracestick.md) | `pym:ribbon` |
| lines / nonbonded | [simple](renderers/simple.md) | `pym:lines` |
| surface | [dsurface](renderers/dsurface.md) | `pym:surface` |
| dots | dsurface (drawn as dots) | `pym:dots` |
| labels | [namelabel](renderers/namelabel.md) | `pym:labels` |
| distance / angle / dihedral | [atomintr](renderers/atomintr.md) | Name of the PyMOL measurement Object |

- **Colors**: Per-atom colors and colors defined with `set_color` are carried over. Per-representation colors
  such as `cartoon_color` / `stick_color` are also carried over.
- **cartoon**: Nucleic acids are drawn as in PyMOL, with a tube along the phosphates (in the color of the phosphorus atoms) and
  a stick for each base (in the color of the base). `cartoon_highlight_color` and `cartoon_side_chain_helper` are also carried over.
  Atoms with the cartoon `skip` set are not included in the cartoon.
- **Bonds**: The bonds in the session are used. Bonds that CueMol does not have (for ligands not in the dictionary, for example) are added,
  and double and triple bonds are drawn as two and three sticks, as in PyMOL's default.
- **Molecular surfaces**: The surface shape is computed from proteins and nucleic acids. Per-atom transparency and `surface_type`
  (solid / dots / mesh) are carried over.
- **Measurements and labels**: These are drawn as in PyMOL (text color and size, one decimal place, dash width). Values and lines
  hidden in PyMOL stay hidden. The label font (`label_font_id`), position (`label_position`),
  and outline (`label_outline_color`) are also carried over.

### Maps

Maps stored in the session are loaded. The original map files are not needed.
PyMOL meshes become [contour](renderers/contour.md) Renderers and surfaces become [isosurf](renderers/isosurf.md) Renderers,
with the level, color, extent, and carve carried over.

### Named selections and display state

- PyMOL named selections become named selections of the scene. After loading, they can be used in the Console,
  as in `show sticks, domainA`. Names `sele` and names starting with `_` are not created.
- For Objects with multiple states, the state displayed in PyMOL is loaded.
- Hidden Objects and Objects inside hidden groups are hidden. The groups themselves are not created.

## What could not be carried over

Anything that could not be carried over is reported with one line per kind.

- When the file is opened with **File &gt; Open Scene...** or similar, a warning notification (`<file name>: some of the file could not be read.`)
  is shown, with the list in its details.
- With `load` in the PyM console, each line is shown as a warning in the Console.

The list mainly includes the following.

- Object types that are not loaded (CGO, callback, color ramps, volume, slice, alignment, and so on), and
  Objects that could not be loaded
- States of a molecule with multiple states that were not loaded (only one state is loaded)
- Representations that cannot be drawn (mesh representation, ellipsoids, and so on), and cartoon shapes drawn with ribbon instead (loop / oval, and so on)
- Colors that PyMOL decides at drawing time (color ramps and so on; shown in white)
- Named selections that could not be created (those whose name is already used by a selection in CueMol, and those that would also select atoms of another Object)
- Per-atom and per-bond settings (such as `cartoon_transparency`), and settings that change the appearance

If an Object cannot be loaded, only that Object is skipped and the rest is loaded. When the whole file
cannot be read, an **Open Scene failed** error is shown.

## Limitations

- Like CueMol2 scenes, a loaded scene opens with the Legacy mode appearance (shading and ribbon widths)
  (→ [Scene Compatibility](scene.md#compatibility)).
- Per-atom `cartoon_transparency` and cartoons with only part set to tube or loop are not carried over.
- In exported PNG images, labels look smaller than in PyMOL.
- Saving to `.pse` is not possible. **File &gt; Save Scene** saves to a scene file (`.qsc`)
  (→ [Saving the scene](save-scene.md)).

## See also

- [PyM console](plugins/console/pymconsole.md)
- [Saving the scene (Save Scene)](save-scene.md) / [Scene file (`.qsc`)](qsc-format.md)
- [File menu](../menu/file.md)

---

*Verified against: CueMol3 3.0.8.583*
