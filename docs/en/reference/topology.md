<!-- source: ja/reference/topology.md @ d8bd85c -->

# Residue dictionary (topology)

CueMol3 has the definitions of residues (topology) as a dictionary. A coordinate file usually contains only the names and
positions of atoms, and does not say which atoms are bonded or which residues are protein.
When a molecule is loaded, CueMol3 looks up the dictionary by residue name to decide these.

## What the dictionary decides

| Information in the dictionary | Where it is used |
|---|---|
| Residue type (protein, nucleic acid, water, sugar, etc.) | `protein` / `nucleic` / `water` / `sugar` / `ligand` in selection expressions (→ [Named macros](selection.md#named-macros)), and choosing the default Renderers |
| Bonds inside a residue | Display of bonds in [simple](renderers/simple.md), [ballstick](renderers/ballstick.md) and the like |
| Connection to the next residue | Display of the main chain in [ribbon](renderers/ribbon.md), [cartoon](renderers/cartoon.md) and the like (→ [Link mode](renderers/common.md#link-mode)) |
| Atom representing the residue (Cα for proteins, P for nucleic acids) | Positions that main-chain Renderers pass through |
| Main-chain atoms and side-chain atoms | [`bysidech` / `bymainch`](selection.md#bysidech-operator) in selection expressions |
| One-letter code | [Sequence panel](../ui/bottom-panels/sequence.md) |
| Atomic radii and charges | [Generating a molecular surface](tools/mol-surface.md), and **Use internal** of [APBS](tools/apbs.md) |

The residue type is decided only by the residue name. It does not matter whether the residue is written as ATOM or HETATM.

## Residues in the dictionary

| Type | Residue names |
|---|---|
| Protein | The 20 standard amino acids, MSE (selenomethionine), and [modified residues](#modified-residues-in-the-dictionary) |
| Nucleic acid | A / C / G / U (RNA), DA / DC / DG / DT (DNA), and [modified residues](#modified-residues-in-the-dictionary) |
| Sugar | GLC / BGC / GAL / GLA / MAN / BMA / NAG / NGA / FUC, etc. |
| Water | HOH |
| Others | PO4 / SO4 / GOL / EDO / SCN |

Other names for the same residue are also registered. For example, HSD / HSE / HSP (CHARMM) and HID / HIE / HIP (AMBER) used by
MD programs are treated as HIS, CYX as CYS, and WAT and TIP3 as HOH.

## How bonds are decided

**Inside a residue**
:   For a residue whose bonds are defined in the dictionary, bonds are decided by pairs of atom names. The distance between atoms is
    not considered, so the bonds do not change even if the coordinates are distorted. For atoms whose names are not in the dictionary, and
    for residues not in the dictionary (such as ligands), bonds are decided by the distance between atoms
    (→ [Bond distances for residues not in the dictionary](#bond-distances-for-residues-not-in-the-dictionary)).

**Between adjacent residues**
:   When two adjacent residues in the same chain are both protein or both nucleic acid, they are bonded if the following atoms are
    closer than the limit. Residues that are farther apart are not connected even if their residue numbers are consecutive.

    | Bond | Atoms | Limit (Å) |
    |---|---|---|
    | Peptide bond | C and N | 1.47 (1.50 when the next residue is PRO) |
    | Phosphodiester bond | O3' and P | 1.80 |

**Between distant residues**
:   For disulfide bonds and covalent bonds to glycans or ligands, only those written in the file become bonds.
    `SSBOND` and `LINK` of PDB files, and `_struct_conn` (`disulf` and `covale`) of mmCIF files are read.
    `CONECT` of PDB files is not used.

- Atoms in alternate conformations (altloc) are bonded to atoms of the same conformation.
- For MOL2 and SDF files, the bonds written in the file are used, and bonds are not decided by distance. However, for a MOL2 file whose type is
  PROTEIN or NUCLEIC_ACID, bonds from the dictionary and from distances are also added.
- When a PDB or mmCIF file is opened with **File &gt; Open File...** and **Auto-generate topology** is turned OFF,
  the bonds of residues not in the dictionary are not decided by distance. These residues become separate atoms without bonds.

## Modified residues in the dictionary

Commonly used modified residues are also in the dictionary and are treated as protein or nucleic acid residues. The main chain is drawn connected,
and the Sequence panel shows them with the one-letter code of the original residue (PSU is `Y`).

| Type | Residue names |
|---|---|
| Amino acid | SEP / TPO / PTR (phosphorylated) / CSO / CSD / OCS / CSS / CME / PCA / KCX / LLP / ALY / MLZ / MLY / M3L / 2MR / HYP / TYS / HIC / FME |
| Nucleotide | H2U / 1MA / 2MG / 5MC / 5MU / 7MG / M2G / OMC / OMG / PSU / YYG / 6MZ / MA6 / MIA / A2M / 1MG / 8OG / 4OC / 5CM / OMU / UR3 / 4SU |

- All except H2U through YYG were added in 3.0.11.592.
- Except for SEP / TPO / PTR, the bonds inside the residue are not in the dictionary, so they are decided by the [distances below](#bond-distances-for-residues-not-in-the-dictionary).
- In a model with only Cα atoms or only P atoms, no bonds are made to the adjacent residues, whether or not they are modified residues. To draw the
  main chain of a Cα-only model connected, set the [Link mode](renderers/common.md#link-mode) of the Renderer to *CA link*.

## Bond distances for residues not in the dictionary

For residues CueMol3 has no bond dictionary (topology) for, such as ligands, the bonds inside the residue are
decided by the distance between atoms. The upper limits of that distance can be changed with `.xml` files placed
in `~/.cuemol/toppar/`. It was added in 3.0.10.586.

```xml
<?xml version="1.0"?>
<toppar>
  <autobond>
    <!-- class pair: h / light / heavy / other -->
    <maxdist class1="light" class2="light" value="1.7"/>
    <!-- element pair: takes precedence over the class pair -->
    <maxdist elem1="C" elem2="S" value="1.9"/>
    <maxdist elem1="Zn" elem2="*" value="0"/>
  </autobond>
</toppar>
```

Two atoms are bonded when they are closer than the `maxdist` of their pair. With `value="0"`, that pair is not bonded.
A pair is given by element classes (`class1` / `class2`) or by element symbols (`elem1` / `elem2`).
One of the two element symbols can be `*` (any element).

| Class | Elements |
|---|---|
| `h` | H |
| `light` | B / C / N / O / F |
| `heavy` | Si / P / S / Cl |
| `other` | Elements heavier than Cl (metals and the like), and atoms of unknown element |

The limits used when nothing is set are as follows. Write only the pairs you want to change in the file.

| Class pair | Limit (Å) |
|---|---|
| `h` and `h` | 0.9 |
| `h` and `light` | 1.2 |
| `h` and `heavy` / `h` and `other` | 1.4 |
| `light` and `light` | 1.6 |
| Others | 2.3 |

- When several lines apply to one pair of atoms, the more specific line is used, not the order in which they are written:
  an element pair, then a pair with `*` on one side, then a class pair, then the built-in limit. For example, you can set
  `Zn` and `*` to `0` and only `Zn` and `S` to `2.6`.
- The files are read once at startup, in file-name order. When the same pair is written more than once, the value read
  later is used. To apply a change, restart CueMol3.
- A line with an error or a file that cannot be read is recorded in the log and skipped.
- Bonds are not saved in the scene file and are decided again at every load. Changing the settings changes the bonds of
  these residues even for the same scene file.
- The judgment of bonds between residues is not covered by these settings.
- There is no GUI for changing these settings. Without such a file, the bonds are the same as before.

## See also

- [MolCoord (molecule)](objects/molcoord.md)
- [Selection syntax](selection.md)
- [User directory (~/.cuemol)](dotfiles.md)
- [Common Renderer properties](renderers/common.md#link-mode) — Judging the connection of the main chain (Link mode)

---

*Verified against: CueMol3 3.0.11.592*
