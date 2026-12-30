<!-- source: ja/reference/plugins/console/pymconsole.md @ b3d1d18 -->

# PyM console

**PyM console** is a PyMOL-compatible console available in [Console](index.md).
It interprets a subset of the PyMOL command language.
Commands you used in PyMOL, such as `fetch 1crn` or `bg_color white`, can be typed as they are.
Up to 2.3.20.539 this was a separate plugin called **PyM console**.

Full compatibility with PyMOL is not a goal. The aim is that **commands you already know work**.
Command parsing and ++tab++ completion are ported from the PyMOL implementation,
and the error messages are the same.

## Enabling it

It is provided by the **PyM console** plugin, which is enabled by default together with the **Console** plugin, and the **Console** tab is the first tab of the bottom panel
(→ [Plugins](../index.md)). Choose **PyMOL** with the switch at the left end of the toolbar,
or type just `pymol` on a line and run it, to switch to PyM console (→ [Switching modes](index.md#switching-modes)).

Disabling **PyM console** in **Settings &gt; Plugins &gt; Installed** makes
**PyMOL** in the switch and `--dialect pymol` of tritium_cli unavailable.

## Input and completion

![PyM console: PyMOL selected in the toolbar, with `help` run at the `PyM>` prompt](../../../../assets/images/reference/plugins/console/pymconsole.webp){ width="604" .on-glb }

The prompt is `PyM&gt;`.

| Action | Behavior |
|---|---|
| ++enter++ | Runs the command. |
| ++shift+enter++ | Inserts a line break. |
| ++tab++ | Completes the part before the cursor; the part after the cursor is left as it is. When there are multiple candidates, a list is shown just above the prompt. Pressing the key again while the list is shown opens a menu for choosing a candidate (→ [Input and completion](index.md#input-and-completion)). |
| ++up++ / ++down++ | Browse the input history (separate from the history of native mode). |

- The behavior of ++tab++ follows PyMOL. It does not complete when the command name is already settled,
  and falls back to file name expansion when nothing matches.
- Confirming an IME composition with ++enter++ does not run the command.
- A line written in the form of a Python function call, such as `util.cbag('ligand')` or `movie.rock(10)`,
  is run as the command with the same arguments (`util.cbag ligand`). `cmd.<name>(...)` is run as
  the command `<name>`.
- **One run is grouped into one Undo step.**
- **Clear** on the toolbar clears the log area, and **Help** shows the list of PyM console commands.
- While a command is running, **Stop** appears next to "Running...". Pressing it stops before the next command
  and cancels a download in progress. Whatever has already been executed is kept.

## Scripts and logs

- `@file.pml` or `run file.pml` runs a `.pml` script. A script can call another script.
  **The whole script is grouped into one Undo step.**
- A line with a command or setting that PyMOL has but PyM console does not is **skipped with a warning**, and execution moves on to the next line
  (the same applies to a line typed at the prompt). Displays that cannot be drawn (`show mesh` / `volume`, etc.) and
  `save` to `.pse` / `.cif` are treated the same way. Names that PyMOL does not have either (misspellings), Python statements
  (`for` / `import`, etc.), and argument errors cause an error that stops the script.
- `log_open` opens a file (`log.pml` by default), and the commands typed at the prompt afterwards are
  recorded. `log_close` ends the recording. The recorded file can be re-run as it is with `@`.
  Commands run from a script are not recorded.
- A file of operations recorded in native mode (`.qax`) cannot be run in PyM console.
  Switch to native mode to run it (→ [Recording and replaying operations](../../actions.md)).

## Supported commands

The arguments of each command can be checked with `help <command>`.

| Category | Commands |
|---|---|
| Loading and saving | `load` / `fetch` / `load_traj` / `save` / `png` / `ray` / `run` / `reinitialize` |
| Object | `delete` / `set_name` / `enable` / `disable` / `get_names` / `get_chains` / `create` / `extract` / `remove` / `alter` / `pseudoatom` / `symexp` / `split_states` / `group` |
| Selection | `select` / `indicate` / `deselect` / `count_atoms` |
| Display | `show` / `hide` / `as` (`show_as`) / `cartoon` / `color` / `spectrum` / `set_color` / `bg_color` / `label` / `util.cba*` (`util.cbag`, etc.) / `util.cnc` / `util.cbc` / `util.rainbow` / `util.chainbow` / `util.color_objs` / `util.performance` / `preset.pretty` / `preset.publication` / `preset.ligand_sites` |
| Map | `isomesh` / `isosurface` / `isolevel` |
| Measurement | `distance` / `angle` / `dihedral` |
| Superposition | `align` / `super` / `cealign` / `pair_fit` |
| View | `zoom` / `center` / `orient` / `reset` / `turn` / `move` / `view` / `get_view` / `set_view` / `refresh` / `rebuild` / `scene` |
| Animation | `mplay` / `mstop` / `rewind` / `frame` / `count_states` / `movie.add_roll` / `movie.add_rock` / `movie.add_nutate` / `movie.roll` / `movie.rock` / `movie.nutate` / `movie.tdroll` / `rock` |
| Settings | `set` / `get` / `unset` / `set_bond` |
| Scripts and logs | `@` / `run` / `log_open` / `log_close` / `log` |
| Others | `undo` / `redo` / `cd` / `pwd` / `ls` / `help` / `quit` / `exit` |

- `load` accepts structure and map files, `http(s)://` URLs, `.qsc` / `.pse` scenes, and
  `.pml` scripts. A `.qsc` is opened in a new tab unless the current scene is new and empty.
  When a `.pse` is loaded, what could not be carried over is shown as warnings
  (→ [Loading PyMOL sessions](../../pymol-session.md)).
- With `multiplex=1`, `load` / `fetch` create an Object such as `<object>_0001` for each state (model).
  `split_states` creates them in the same way from an Object already loaded (the original Object is kept).
  Both apply only to PDB and mmCIF.
- `load_traj` reads MD trajectory frames into a molecule (when the **MD Tools** plugin is enabled).
  As in PyMOL, the target is the molecule named by `object`, otherwise the molecule with the same name as the file,
  otherwise the molecule loaded last. With the default `state=1` the frames replace the existing ones; with `state=0` they are appended.
  `interval` (read every Nth frame) and `selection` (read only some atoms) are supported.
  `start` / `stop` / `max` / `average` and the like are ignored with a warning. A trajectory file
  (`.dcd` / `.xtc`, etc.) given to `load` is attached to a molecule in the same way. A trajectory is treated as a molecule
  and is a target of `color` / `show` / `count_atoms` and so on.
- `fetch` downloads from RCSB. `type=pdb1` and similar fetch biological assemblies, and `type=2fofc` /
  `type=fofc` fetch density maps. Writing `1abcA` or `1abc_A` keeps only that chain.
  `fetch EMD-3489` (or `emd_3489`) fetches a cryo-EM map from EMDB. For digits only, write
  `fetch 3489, type=emd`.
- Molecules loaded with `load` / `fetch` are split and displayed as in PyMOL: proteins as
  cartoon, nucleic acids as the same ladder as PyMOL's cartoon (a tube along the phosphates and a stick for each base), ligands containing carbon as
  sticks, other ligands as spheres, and water as lines, and subsequent `show` / `hide` / `as` apply to each
  part separately.
- Colors are held per atom by the molecule, and every display is drawn with the same colors. What is displayed later also gets the same colors
  (`show sticks, lig` after `color red, lig` is red). A `color` applied to a part after `spectrum` / `util.rainbow` / `util.chainbow`
  changes only that part. Colors per display can also be specified with the `cartoon_color` / `stick_color` / `sphere_color` /
  `surface_color` / `line_color` settings.
- Redefining a built-in color name (such as `oxygen`) with `set_color` makes that color used, and it is also saved in the `.qsc`.
- The molecular surface (`show surface`) is computed from proteins and nucleic acids. Ligands and water are not covered.
  `hide surface, sel` only removes the display; the shape of the surface does not change. `show dots` draws the molecular surface as dots.
- Display names follow PyMOL. PyMOL's `cartoon` is CueMol's ribbon, and PyMOL's
  `ribbon` is rendered as a chain of spheres and cylinders connecting Cα atoms (tracestick).
- `save` decides the format by the extension. Molecules (optionally only the selected part) are saved as
  `.pdb` / `.sdf` / `.mol` / `.pqr`, scenes as `.qsc`, and views as `.png` / `.pov` / `.stl`.
- `ray` draws the view with [rendering](../../rendering.md) (GI). It can be stopped with **Stop** while running,
  and the following `png` saves that image (if the view or scene was changed in the meantime, the normal view is saved).
  `png` with `ray=1` renders and saves on the spot.
- `align` / `super` / `pair_fit` display the RMSD. Both `align` and `super` superpose with US-align and
  do not perform a sequence alignment. Along with the RMSD, the number of aligned residues and
  the TM-score are also displayed. `cealign` is also a superposition with US-align, the same as `super`.
  `pair_fit` is a least-squares superposition that pairs atoms in order.
- When `spectrum b` / `spectrum q` is given a palette of three or more colors (`rainbow`, `blue_white_red`, etc.),
  it colors the atoms with a multi-color gradient whose colors are spaced evenly over the value range, as in PyMOL.
  Only part of the selection can also be colored.
- `get_view` / `set_view` use the same 18-number format as PyMOL.
- `movie.add_roll` / `movie.add_rock` / `movie.add_nutate` / `movie.roll` / `movie.rock` /
  `movie.nutate` / `movie.tdroll` append view motions as animation elements
  ([SimpleSpin](../../animation/simplespin.md) / [RockSpin](../../animation/rockspin.md))
  at the end of the timeline. As in PyMOL, they only add the elements and do not play them (play with `mplay`).
  Write them as in `movie.roll 1, 120` (the form `movie.roll(1, 120)` is also accepted).
- `rock` toggles the swing on and off (`rock 1` starts it, `rock 0` stops it). `mstop` also stops it,
  and the loop setting is restored.
- Speed and phase only roughly match PyMOL; they are not identical.
- `label` accepts PyMOL expressions (such as `"%s%s" % (resn, resi)`).
- As in PyMOL, `distance` measures every pair of atoms of two selections, one line each (measurement between
  different Objects is also possible; up to 100 labels). With `cutoff`, only the pairs within that distance are measured;
  `mode=2` measures polar contacts, and `mode=4` a single line between the centroids. When a selection matches no atom,
  a warning is shown and execution continues. Value labels have one decimal place (this can be changed with `label_digits`).
- `zoom` / `center` / `orient` fit to all Objects that the selection matches. The `buffer` of `zoom` is also
  supported. Given the name of a measurement, they fit to the measured atoms.
- `turn` rotates the camera, as in PyMOL.
- `scene` stores and recalls scenes (the view and the display state) (`store` / `update` / `recall` / `next` /
  `previous` / `clear` / `rename`).
- `cartoon tube` / `cartoon putty` redraw the whole cartoon of the molecule as a tube (putty varies the thickness by
  B-factor), and `cartoon automatic` restores it.
- `png` does not draw the selection highlight. `png` after `set ray_opaque_background, 0` gives a transparent background.
- PyMOL keyword and positional arguments such as `quiet=1` and `async=0` are also accepted.
  Arguments that have no meaning in CueMol produce a warning and are ignored.
- PyMOL settings that have an equivalent quantity in CueMol, such as `stick_radius` / `transparency` /
  `line_width` / `solvent_radius` / `label_size` / `label_color`, are mapped to the corresponding properties.
  Values set before `show` also apply to what is displayed afterwards.
  `cartoon_side_chain_helper` / `cartoon_tube_radius` / `cartoon_discrete_colors` / `cartoon_highlight_color` /
  `valence` / `surface_type` / `label_font_id` / `label_position` / `label_outline_color` / `label_digits` /
  `dash_width` / `dash_color` / `dash_gap` / `ray_trace_mode` (drawn as outlines), and others can also be used.
- `quit` / `exit` quit CueMol3. If there are unsaved changes, a confirmation is shown.
  `quit force=true` (or `quit -f`) quits without confirmation.

## Translation of selection expressions

A PyMOL selection expression is **translated** into a CueMol [selection expression](../../selection.md) before it is run
(it is not passed through as it is). The operator precedence is the same in both,
but some symbols have different meanings. Object names can also be used inside a selection expression
(such as `1abc and chain A`).

### Corresponding terms

| Kind | PyMOL | CueMol |
|---|---|---|
| Terms that take a value | `name` (`n.`) / `elem` (`e.` / `element` / `symbol`) / `resn` (`r.` / `resname`) / `chain` (`c.`) / `alt` (`altloc`) | Terms with the same name |
| | `resi` (`i.` / `resid` / `resv`) | `resi` (ranges: see below) |
| | `id` (ranges and lists also allowed) | `aid` |
| | `index` | `aid` minus 1 |
| | `model` (`m.`) | Object name |
| | `ss H` / `ss S` / `ss L` | `helix` / `sheet` / `coil` |
| | `*` in a value (`name C*`) | Case-insensitive regular expression |
| Slash notation | `` /obj/segi/chain/resn`resi/name `` (`A/25/CA`, `////NAG`, etc.) | The corresponding combination of terms |
| Comparison | `b` / `q` with `<` / `>` / `=` (`==`) / `<=` / `>=` / `!=` | `bfac` / `occ` (`<=` and the like take the form `not (bfac > v)`) |
| Macros | `all` / `*` / `none` | `*` / `none` |
| | `protein` (`polymer.protein`) / `nucleic` (`polymer.nucleic`) / `polymer` | `protein` / `nucleic` / `(protein) or (nucleic)` |
| | `water` / `solvent` | `water` |
| | `hydro` / `hydrogens` | `hydrogen` |
| | `hetatm` | `ligand` |
| | `organic` / `inorganic` | `(ligand) and byres (elem C)` / `(ligand) and not byres (elem C)` |
| | `metals` | `elem` listing the metal elements |
| | `rep sticks+lines`, etc. | The display range of PyM console's `pym:` Renderers |
| | `backbone` / `sidechain` / `guide` | An expression listing the backbone atom names / its negation / `(protein) and (name CA)` |
| Operators | `and` (`&`) / `or` (`\|`) / `not` (`!`) / `byres` (`br.`) / `around` (`a.`) / `expand` (`x.`) / `neighbor` (`nbr.`) / `extend` (`xt.`) | The same operators |
| | `bound_to` (`bto.`) | `(X) or ((X) neighbor 1)` |
| | `bycalpha` (`bca.`) | `(byres (X)) and (name CA)` |
| | `byobject` (`bo.`) | `all` in the molecules that X matches |
| Forms taking two selections | `s1 within D of s2` (`w.`) | `(s1) and ((s2) expand D)` |
| | `s1 near_to D of s2` (`nto.`) | `(s1) and ((s2) around D)` |
| | `s1 beyond D of s2` (`be.`) | `(s1) and not ((s2) expand D)` |

- `hetatm` is a PDB record type, but CueMol does not keep it, so it is replaced with `ligand`
  (anything that is not protein, nucleic acid, or water). Different atoms are selected for modified residues.
- `backbone` is `N` / `CA` / `C` / `O` / `OXT` for proteins, and `P` / `OP1` / `OP2` /
  `O5*` / `C5*` / `C4*` / `C3*` / `O3*` for nucleic acids.

### `+` and `-`

A selection expression is split into terms by spaces and parentheses, and the meaning of `+` and `-` depends on **whether they stand alone as a term**.

| Notation | Meaning | CueMol |
|---|---|---|
| `name CA+CB` (`+` inside a term) | List of values | `name CA,CB` |
| `resi 1-10` (`-` inside a term) | Range of residue numbers | `resi 1:10` |
| `resi -5--1` | Range of negative residue numbers | `resi -5:-1` |
| `chain A + chain B` (standalone `+`) | Union (`or`) | `(chain A) or (chain B)` |
| `protein - chain A` (standalone `-`) | Difference | `(protein) and not (chain A)` |

### Object names and named selections

- A selection expression is translated for each molecule. An Object name is replaced with `all` in that molecule
  and with `none` in the other molecules. When a selection expression contains an Object name, only that molecule is targeted.
  Object names are case-insensitive, and multiple Objects can be specified with `*` / `?`, as in `1k4c_*`.
- An Object name or Renderer name that contains spaces or quotation marks is specified by the name PyMOL gives it on loading
  (each run of characters other than alphanumerics and `+` / `-` / `.` / `^` / `_` becomes a single `_`, and those at both ends are dropped:
  `lig "A"` becomes `lig_A`, `my obj` becomes `my_obj`). It can be used both in selection expressions and in command arguments.
  `get_names` and ++tab++ completion also return this name. The name on the CueMol side does not change.
- Atoms of other molecules can also be used as the distance reference of `around` / `within` and the like
  (`polymer within 5 of lig` works even when `lig` is a different Object).
- A name that names an Object, such as `select na, obj1 and resi 751`, has meaning only in that molecule.
- A term that is not an Object name is treated as a CueMol named selection. Writing `%name` has the same effect.

### What cannot be translated

The following terms cause an error that names them.

| Kind | Terms |
|---|---|
| Operators | `in` / `like` / `first` / `last` / `bysegi` / `bychain` / `bymolecule` / `gap` |
| Properties | `segi` (`s.`) / `x` / `y` / `z` / `flag` (`f`) / `color` / `pepseq` (`ps`) / `text_type` / `numeric_type` / `stereo` / `rank` / `partial_charge` / `formal_charge` |
| Macros | `donors` / `acceptors` / `visible` / `enabled` / `bonded` / `masked` / `protected` / `center` / `origin` |
| Notation | `within` without a left-hand selection, `around` without a distance, `within` without `of` |

## Limitations

- **Raw Python is not accepted.** Python scripts (`.py` / `.pym`) are rejected with a message
  that names them.
- `volume` and `isodot` are not implemented (they are skipped with a warning).
- A selection specification that is not supported is **rejected with the reason and the offending term named**,
  instead of silently selecting different atoms (such as `bymolecule` in a selection expression).
- **`angle` / `dihedral` (and `distance` with `mode=4`) produce one label per command.**
  A selection is treated as its single centroid. If each selection is a single atom, measurement is also possible between different Objects.
- `show` / `hide` do not affect Renderers created in the GUI. These commands operate only on
  Renderers whose names start with `pym:`.
- Map clipping works on one molecule.
- `movie.screw` and PyMOL's `sweep_*` settings are not supported.
- Not supported: the MD trajectory commands `intra_fit` / `smooth`, etc.,
  commands that depend on picking (`edit` / `drag`, etc.), `h_add`, and so on.
  Saving to `.cif` and `.pse` is not possible.
- `scene` stores only the view and the display state (the display ranges of Objects and `pym:` Renderers);
  colors and display types are not stored.
- The names of Objects created by `symexp` follow CueMol's table of symmetry operations, so they may differ from PyMOL.

## See also

- [Console](index.md) / [ChX console](chx_console.md) / [Plugins](../index.md) / [AI Agent](../ai-agent.md)
- [Selection expression syntax](../../selection.md) / [Loading PyMOL sessions](../../pymol-session.md)
- [Bottom panels](../../../ui/bottom-panels/index.md)

---

*Verified against: CueMol3 3.0.9.585*
