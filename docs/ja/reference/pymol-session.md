# PyMOL セッションの読み込み (.pse)

PyMOL で保存したセッションファイル (`.pse`) を、CueMol3 のシーンとして開きます。
PyMOL での見た目 (視点・色・表示の種類・計測・ラベル・マップ) を、CueMol の Object と Renderer に
置き換えて再現します。PyMOL と完全に同じ見た目になるわけではなく、引き継げなかったものは
読み込みの後に一覧で通知されます。

## 開き方

- **File &gt; Open Scene...** (++cmd+shift+o++) で開きます。ファイルの種類の一覧に
  **PyMOL Session (\*.pse)** があります (**File &gt; Open File...** の一覧には表示されません)。
- `.pse` のファイルを CueMol3 のウィンドウにドロップしても開くことができます。**Open Recent** からも開くことができます。
- 開く先は `.qsc` と同じです。前面のシーンが新しく作ったばかりで空ならそのタブに、そうでなければ
  新しいタブに開きます。シーン名はファイル名 (拡張子を除いたもの) になります。
- [PyM console](plugins/console/pymconsole.md) の `load x.pse` でも開くことができます。

PyMOL 2.x (Python 3) と PyMOL 1.x で保存したセッションを読むことができます。

## 引き継がれるもの

### 視点と背景

- 視点 (回転・中心・距離・ズーム) と、透視投影・平行投影の別を引き継ぎます。視点は
  `__current` カメラに入ります (→ [カメラ](camera.md#__current))。
- スラブは、PyMOL の前後のクリップのどちらも切らない幅になります (クリップそのものは引き継ぎません)。
- 背景の色を引き継ぎます。

### 表示の種類

PyMOL の表示は、次の Renderer になります。Renderer の名前は `pym:<表示の名前>` です。

| PyMOL | CueMol の Renderer | 名前 |
|---|---|---|
| sticks | [ballstick](renderers/ballstick.md) | `pym:sticks` |
| spheres / nb_spheres | [cpk](renderers/cpk.md) | `pym:spheres` |
| cartoon (タンパク質) | [ribbon](renderers/ribbon.md) (すべて tube の cartoon は [tube](renderers/tube.md)) | `pym:cartoon` |
| cartoon (核酸) | [tube](renderers/tube.md) と [nucl](renderers/nucl.md) | `pym:nucltube` / `pym:nucl` |
| ribbon | [tracestick](renderers/tracestick.md) | `pym:ribbon` |
| lines / nonbonded | [simple](renderers/simple.md) | `pym:lines` |
| surface | [dsurface](renderers/dsurface.md) | `pym:surface` |
| dots | dsurface (点で描きます) | `pym:dots` |
| labels | [namelabel](renderers/namelabel.md) | `pym:labels` |
| distance / angle / dihedral | [atomintr](renderers/atomintr.md) | PyMOL の計測の Object の名前 |

- **色**: 原子ごとの色と、`set_color` で定義した色を引き継ぎます。`cartoon_color` / `stick_color` のような
  表示ごとの色も引き継ぎます。
- **cartoon**: 核酸は、PyMOL と同じく、リン酸に沿った筒 (リン原子の色) と、塩基ごとの棒 (塩基の色) で
  描きます。`cartoon_highlight_color` と `cartoon_side_chain_helper` も引き継ぎます。cartoon の `skip` が
  設定された原子は cartoon に含めません。
- **結合**: PyMOL セッションに保存された結合情報を使います。CueMol が持っていない結合 (辞書に無いリガンドなど) を足し、
  二重結合・三重結合は、PyMOL の既定と同じく 2 本・3 本の棒で描きます。
- **分子表面**: 表面の形は、タンパク質と核酸から計算します。原子ごとの透明度と `surface_type`
  (塗り / 点 / メッシュ) を引き継ぎます。
- **計測とラベル**: PyMOL と同じように描きます (文字の色と大きさ、小数 1 桁、破線の太さ)。PyMOL で
  隠していた値や線は、隠したままになります。ラベルのフォント (`label_font_id`)、位置 (`label_position`)、
  縁取り (`label_outline_color`) も引き継ぎます。

### マップ

セッションに保存されているマップを読み込みます。元のマップのファイルは必要ありません。
PyMOL のメッシュは [contour](renderers/contour.md)、表面は [isosurf](renderers/isosurf.md) の Renderer になり、
レベル・色・範囲・切り出し (carve) を引き継ぎます。

### 名前付き選択と表示の状態

- PyMOL の名前付き選択は、シーンの名前付き選択になります。読み込んだ後に Console で
  `show sticks, domainA` のように使うことができます。`sele` と `_` で始まる名前は作りません。
- 複数の状態 (state) を持つ Object は、PyMOL で表示していた状態を読み込みます。
- 非表示の Object と、非表示のグループの中の Object は、非表示になります。グループそのものは作りません。

## 引き継げなかったもの

読み込みで引き継げなかったものは、種類ごとに 1 行で表示されます。

- **File &gt; Open Scene...** などで開いたときは、警告の通知 (`<ファイル名>: some of the file could not be read.`)
  が表示され、詳細に一覧が並びます。
- PyM console の `load` では、各行が警告として Console に表示されます。

主に次のものが一覧に表示されます。

- 読み込まない Object の種類 (CGO、callback、カラーランプ、volume、slice、alignment など) と、
  読み込めなかった Object
- 複数の状態を持つ分子の、読み込まなかった状態 (読み込むのは 1 つの状態だけです)
- 描けない表示 (mesh 表示・ellipsoids など)、ribbon で代わりに描いた cartoon の形 (loop / oval など)
- データ値に応じて動的に決まる色 (カラーランプなど。白で表示されます)
- 作れなかった名前付き選択 (CueMol に同じ名前の選択があるもの、別の Object の原子も選んでしまうもの)
- 原子ごと・結合ごとの設定 (`cartoon_transparency` など) と、見た目を変える設定

読み込めない Object があっても、その Object だけを飛ばしてほかは読み込みます。ファイル全体が
読めないときは、**Open Scene failed** のエラーが表示されます。

## 制限事項

- 読み込んだシーンは CueMol2 のシーンと同じく、Legacy mode の見た目 (陰影と ribbon の幅) で開きます
  (→ [Scene の Compatibility](scene.md#compatibility))。
- 原子ごとの `cartoon_transparency` と、一部だけ tube や loop にした cartoon は引き継ぎません。
- 書き出した PNG では、ラベルが PyMOL より小さく見えます。
- `.pse` には保存できません。**File &gt; Save Scene** は、シーンファイル (`.qsc`) に保存します
  (→ [シーンの保存](save-scene.md))。

## 関連項目

- [PyM console](plugins/console/pymconsole.md)
- [シーンの保存 (Save Scene)](save-scene.md) / [シーンファイル (.qsc)](qsc-format.md)
- [File メニュー](../menu/file.md)

---

*確認対象: CueMol3 3.0.8.583*
