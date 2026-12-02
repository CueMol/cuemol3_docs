# namelabel (名前ラベル)

分子ビューで原子に名前のラベルを付ける Renderer です。対象 Object: 分子 (MolCoord)。

!!! note "ラベルを付けると自動的に作成されます"
    namelabel は、分子ビューで原子をクリックして名称を表示したときに自動的に作られる
    内部用の Renderer です。シーンツリーでは名前のない `(*namelabel)` の行として表示されます
    (→ [分子を読み込んで表示する](../../tutorials/basic/loading.md))。
    New Renderer ダイアログの一覧には表示されません。

!!! info "準備中"
    表示例の図は今後追加されます。

## 概要

<!-- TODO(screenshot): namelabel の表示例 (揃え位置を変えたラベル) -->

ラベルの文字は画面上に描かれる平面の文字で、3D の形状を持ちません。このため、
プロパティインスペクタに[エッジライン](edge-lines.md)の設定は表示されません。

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Name label

| 項目 | 既定値 | 説明 |
|---|---|---|
| Format | `{chain} {resn}{resi} {name}{altsfx}` | ラベルの文字の書式 |
| Color | 黄 | ラベルの文字の色 |
| Label on top | OFF | ON にすると、手前にある形状に隠されず、常にラベルが見えます。 |
| Max labels | 50 | ラベルの数の上限 (1〜1000)。超えると古いものから消えます。 |
| Horizontal align | Left | ラベルのどの位置を原子に合わせるか (横方向: Left / Center / Right) |
| Vertical align | Bottom | ラベルのどの位置を原子に合わせるか (縦方向: Top / Middle / Bottom) |
| Offset X / Offset Y | 0 px | ラベルを原子の位置から画面上でずらす量 (-100〜100 px) |

- **Format** には、`{resn}{resi} {name}` のように `{}` で囲んだ項目名を並べます。
  使える項目名は[選択式](../selection.md)の語と同じで、`name` (原子名)・`resn` (残基名)・
  `resi` (残基番号)・`chain` (チェイン名)・`elem` (元素記号)・`bfac` (B-factor)・
  `occ` (占有率)・`alt` (altloc)・`aid` (原子 ID)・`molname` (分子名) です。
  `{altsfx}` は、代替配座 (altloc) を持つ原子のときだけ `:` と altloc の ID を出します。
  `{bfac:.2f}` のように、`:` の後ろに数値の書式を付けられます。
- **Format** は、書式を持たないラベルの既定の文字です。ラベルが個別に書式や文字を
  持っている場合 (Console の `label` コマンドで付けたものや、PyMOL セッションから読み込んだものなど) は、
  そちらが使われます。インスペクタで **Format** を変更すると、各ラベルが個別に持つ書式と文字は
  消え、すべてのラベルが **Format** に従います (1 回の Undo で元に戻ります)。
- **Horizontal align** / **Vertical align** の既定 (Left / Bottom) は、ラベルの左下が
  原子に来る従来の配置です。原子の位置を **Offset X** / **Offset Y** でずらした点が基準になります。

### Font

| 項目 | 既定値 | 説明 |
|---|---|---|
| Font size | 12 pt | 文字の大きさ (1〜72 pt) |
| Font name | sans-serif | システムにインストールされているフォントの一覧から選びます。 |
| Font style | Normal | Normal / Italic |
| Font weight | Normal | Normal / Bold |

ラベルの文字には色付きの絵文字も使うことができます (例: `Lys42 🔥`)。絵文字は **Color** に関係なく、
絵文字の本来の色で表示されます。

### Outline / Shadow / Background

文字の縁取り・影・背景の箱です。どれも既定では表示されないので、既存のシーンの見え方は変わりません。
長さの単位は画面のピクセルです。

| セクション | 項目 | 既定値 | 説明 |
|---|---|---|---|
| Outline | Width | 0 px | 文字の外側の縁取りの幅 (0〜10 px)。0 のときは縁取りを描きません。 |
| Outline | Color | 黒 | 縁取りの色。**Width** が 0 より大きいときだけ変更できます。 |
| Shadow | Shadow | OFF | ON にすると、文字に影を付けます。 |
| Shadow | Color / Opacity | 黒 / 0.5 | 影の色と不透明度 (0〜1) |
| Shadow | Offset X / Offset Y | 2 px / 2 px | 影をずらす量 (-20〜20 px)。**Offset Y** は正の値で下にずれます。両方を 0 にすると、文字の周りがぼんやり光る表示になります。 |
| Shadow | Blur | 2 px | 影のぼかしの幅 (0〜20 px) |
| Background | Background | OFF | ON にすると、文字の後ろに箱を描きます。 |
| Background | Color / Opacity | 黒 / 0.7 | 箱の色と不透明度 (0〜1) |
| Background | Padding | 2 px | 文字の周りの余白 (0〜20 px) |
| Background | Corner radius | 3 px | 箱の角の丸み (0〜20 px) |

縁取り・影・背景を付けても、**Horizontal align** / **Vertical align** で揃える位置は文字の部分のままで、変わりません。

新しく作られるラベルの色とフォントの既定は、**Settings** の **Atom Labels** で変えられます
(→ [設定項目](../settings.md#atom-labels))。

## 制限事項

- 揃え位置 (Horizontal align / Vertical align) は POV-Ray の出力にも反映されますが、
  LW viewer への出力では反映されず、ラベルは左下揃えのままです。
- [コマンドラインでのレンダリング](../cuetty.md)では、
  ラベルは描かれません。

## 関連項目

- [Renderer の一覧](index.md)
- [atomintr (計測表示)](atomintr.md) — 計測値のラベル
- [設定項目](../settings.md#atom-labels)

---

*確認対象: CueMol3 3.0.8.583*
