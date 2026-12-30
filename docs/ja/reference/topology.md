# 残基の辞書 (トポロジー)

CueMol3 は、残基の定義 (トポロジー) を辞書として持っています。座標のファイルには、ふつう原子の名前と
位置だけが書かれていて、どの原子どうしが結合しているか、どの残基がタンパク質かは書かれていません。
CueMol3 は分子を読み込むと、残基名で辞書を引いてこれらを決めます。

## 辞書で決まること

| 辞書にある情報 | 使われるところ |
|---|---|
| 残基の種類 (タンパク質・核酸・水・糖など) | 選択式の `protein` / `nucleic` / `water` / `sugar` / `ligand` (→ [名前付きマクロ](selection.md#名前付きマクロ))、既定の Renderer の描き分け |
| 残基の中の結合 | [simple](renderers/simple.md) や [ballstick](renderers/ballstick.md) などの結合の表示 |
| 隣の残基とのつながり | [ribbon](renderers/ribbon.md) や [cartoon](renderers/cartoon.md) などの主鎖の表示 (→ [主鎖のつながりの判定](renderers/common.md#主鎖のつながりの判定-link-mode)) |
| 残基を代表する原子 (タンパク質は Cα、核酸は P) | 主鎖を描く Renderer が通る位置 |
| 主鎖の原子と側鎖の原子 | 選択式の [`bysidech` / `bymainch`](selection.md#bysidech-演算子) |
| 1 文字表記 | [Sequence パネル](../ui/bottom-panels/sequence.md) |
| 原子の半径と電荷 | [分子表面の作成](tools/mol-surface.md)、[APBS](tools/apbs.md) の **Use internal** |

残基の種類は残基名だけで決まります。ATOM と HETATM のどちらで書かれているかは関係しません。

## 辞書にある残基

| 種類 | 残基名 |
|---|---|
| タンパク質 | 標準のアミノ酸 20 種、MSE (セレノメチオニン)、[修飾残基](#辞書にある修飾残基) |
| 核酸 | A / C / G / U (RNA)、DA / DC / DG / DT (DNA)、[修飾残基](#辞書にある修飾残基) |
| 糖 | GLC / BGC / GAL / GLA / MAN / BMA / NAG / NGA / FUC など |
| 水 | HOH |
| そのほか | PO4 / SO4 / GOL / EDO / SCN |

同じ残基の別の名前も登録されています。たとえば、MD のプログラムが使う HSD / HSE / HSP
(CHARMM) や HID / HIE / HIP (AMBER) は HIS、CYX は CYS、WAT や TIP3 は HOH として扱われます。

## 結合の決まり方

**残基の中**
:   辞書に結合の定義がある残基では、原子の名前の組で結合を決めます。原子間の距離は見ないので、
    座標が歪んでいても結合は変わりません。辞書に無い名前の原子と、辞書に無い残基 (リガンドなど) では、
    原子間の距離で決めます (→ [辞書に無い残基の結合の距離](#辞書に無い残基の結合の距離))。

**隣の残基とのあいだ**
:   同じチェインで隣り合う残基が、どちらもタンパク質か、どちらも核酸のときに、次の原子が上限より
    近ければ結合します。離れているところは、残基番号が続いていてもつながりません。

    | 結合 | 原子 | 上限 (Å) |
    |---|---|---|
    | ペプチド結合 | C と N | 1.47 (次の残基が PRO のときは 1.50) |
    | ホスホジエステル結合 | O3' と P | 1.80 |

**離れた残基とのあいだ**
:   ジスルフィド結合や、糖鎖・リガンドとの共有結合は、ファイルに書かれているものだけを結合にします。
    読み込むのは、PDB の `SSBOND` と `LINK`、mmCIF の `_struct_conn` (`disulf` と `covale`) です。
    PDB の `CONECT` は使いません。

- 別配座 (altloc) の原子は、同じ配座の原子どうしで結合します。
- MOL2 と SDF のファイルでは、ファイルに書かれている結合を使い、距離では決めません。ただし、種類が
  PROTEIN か NUCLEIC_ACID の MOL2 では、辞書と距離による結合も加わります。
- PDB と mmCIF を **File &gt; Open File...** で開くときに **Auto-generate topology** を OFF にすると、
  辞書に無い残基の結合を距離で決めません。この残基は結合の無い、ばらばらの原子になります。

## 辞書にある修飾残基

よく使われる修飾残基も辞書にあり、タンパク質・核酸の残基として扱われます。主鎖がつながって描かれ、
Sequence パネルにも元の残基の 1 文字表記で表示されます (PSU は `Y` です)。

| 種類 | 残基名 |
|---|---|
| アミノ酸 | SEP / TPO / PTR (リン酸化) / CSO / CSD / OCS / CSS / CME / PCA / KCX / LLP / ALY / MLZ / MLY / M3L / 2MR / HYP / TYS / HIC / FME |
| ヌクレオチド | H2U / 1MA / 2MG / 5MC / 5MU / 7MG / M2G / OMC / OMG / PSU / YYG / 6MZ / MA6 / MIA / A2M / 1MG / 8OG / 4OC / 5CM / OMU / UR3 / 4SU |

- ヌクレオチドのうち H2U から YYG を除くものと、アミノ酸は 3.0.11.592 で加わりました。
- SEP / TPO / PTR 以外は、残基の中の結合が辞書に無いので、[下の距離](#辞書に無い残基の結合の距離)で決めます。
- Cα 原子や P 原子だけのモデルでは、修飾残基かどうかによらず、隣の残基との結合はできません。Cα 原子だけの
  モデルの主鎖をつなげて描くには、Renderer の [Link mode](renderers/common.md#主鎖のつながりの判定-link-mode) を
  *CA link* にします。

## 辞書に無い残基の結合の距離

リガンドなど、CueMol3 が結合の辞書 (トポロジー) を持っていない残基では、残基の中の結合を
原子間の距離で決めます。その距離の上限を、`~/.cuemol/toppar/` に置いた `.xml` ファイルで変更できます。
3.0.10.586 で加わりました。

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

2 つの原子は、その組の `maxdist` より近いときに結合します。`value="0"` にすると、その組は結合しません。
組は、元素の分類 (`class1` / `class2`) か元素記号 (`elem1` / `elem2`) で指定します。
元素記号の片方は `*` (任意の元素) にできます。

| 分類 | 元素 |
|---|---|
| `h` | H |
| `light` | B / C / N / O / F |
| `heavy` | Si / P / S / Cl |
| `other` | Cl より重い元素 (金属など) と、元素が不明の原子 |

設定しないときの上限は次のとおりです。ファイルには、変更したい組だけを書きます。

| 分類の組 | 上限 (Å) |
|---|---|
| `h` と `h` | 0.9 |
| `h` と `light` | 1.2 |
| `h` と `heavy` / `h` と `other` | 1.4 |
| `light` と `light` | 1.6 |
| それ以外 | 2.3 |

- 1 つの原子の組に複数の行が当てはまるときは、書いた順ではなく、より具体的な行が使われます。
  元素記号の組、片方が `*` の組、分類の組、組み込みの上限の順です。たとえば `Zn` と `*` を `0` にして
  `Zn` と `S` だけを `2.6` にすることができます。
- ファイルは起動時に 1 回、ファイル名の順に読み込みます。同じ組を複数回書いたときは、後に読んだ値が
  使われます。変更を反映するには、CueMol3 を起動し直します。
- 誤りのある行や読み込めないファイルは、ログに記録して飛ばします。
- 結合はシーンファイルに保存されず、読み込むたびに決め直します。設定を変えると、同じシーンファイルでも
  これらの残基の結合が変わります。
- 残基と残基のあいだの結合の判定は、この設定の対象ではありません。
- この設定を変更する GUI はありません。ファイルを置かなければ、これまでと同じ結合になります。

## 関連項目

- [MolCoord (分子)](objects/molcoord.md)
- [選択式](selection.md)
- [ユーザーディレクトリ (~/.cuemol)](dotfiles.md)
- [Renderer 共通プロパティ](renderers/common.md#主鎖のつながりの判定-link-mode) — 主鎖のつながりの判定 (Link mode)

---

*確認対象: CueMol3 3.0.11.592*
