# Coloring

Renderer をどのような規則で着色するかを決める設定です。
サイドパネルの **Color** パネルで、Renderer 単位 (または Object 単位) に設定します。

このページは各 Coloring のパラメータを網羅するリファレンスです。
パネルの操作の流れは [サイドパネル](../ui/side-panels.md) を参照してください。

## Coloring の種類

| 種類 | 内容 | 対象 |
|---|---|---|
| [Molecule color](#分子側の着色-molcol) | 分子側の着色に従う | Renderer のみ |
| [Paint](#paint) | 選択範囲と色の組を表で指定する | すべて |
| [Solid](#solid) | 単一の色で塗る | すべて |
| [CPK](#cpk) | 元素ごとに色を割り当てる | すべて |
| [Bfac/Occ](#bfacocc) | 温度因子・占有率などの値に応じたグラデーション | すべて |
| [Rainbow](#rainbow) | 残基番号などに沿って虹色に変化させる | すべて |
| [静電ポテンシャル](#静電ポテンシャル) | 静電ポテンシャルマップの値で塗る | 分子表面系のみ |
| [Multi-gradient](#multi-gradient) | 複数の色を経由するグラデーション | マップ系・分子表面系 |
| [Reset to default style](#reset-to-default-style) | 既定のスタイルの着色に戻す | すべて |

色を扱えない Renderer (選択のハイライト、原子ラベル、[atomintr](renderers/atomintr.md) など)
は Color パネルの対象一覧に表示されません。

!!! info "準備中"
    各 Coloring のパラメータの詳細は今後追加されます。

## Paint

選択範囲と色の組を表で指定します。上の行から順に評価され、
最初にマッチした行の色が使われます。

Coloring の種類で **Paint coloring** を選ぶとサブメニューが開き、どの配色の Paint で始めるかを選びます。
どれを選んでも、二次構造ごとの塗り分けの行が入った表で始まります。

| 項目 | 内容 |
|---|---|
| **CueMol2 default** | CueMol2 と同じ 4 色 (sheet が SteelBlue、helix が khaki、nucleic が yellow、それ以外が FloralWhite) |
| **CueMol1 (woody)** | CueMol1 の既定の 3 色 (sheet が薄い緑、helix が薄い赤、それ以外が薄い黄) |
| パレットのテーマ | テーマごとのサブメニューから、分子の主色にする色を選びます (下記)。 |
| 単色のプリセット | Red / Orange / Yellow / Green / Cyan / Blue / Purple (色相の順)。**Renderer のみ** |

パレットのテーマには、色覚の多様性に配慮した **Okabe-Ito**、Paul Tol の **Tol bright** /
**Tol vibrant** / **Tol muted** / **Tol light**、ColorBrewer の **Brewer Set2** / **Brewer Dark2**、
**Tableau 10** があり、各色が名前と色見本付きで並びます。選んだ色を主色にして、helix と sheet は
主色そのまま、nucleic は色相を少しずらした色、`*` (コイルなど) は白っぽくした色で塗ります
(sheet / helix / nucleic / `*` の 4 行)。

**Molecule color** は Renderer の色を分子側の着色に従わせるスタイルで、Paint ではありません
(→ [分子側の着色](#分子側の着色-molcol))。Coloring の種類の先頭にあり、ribbon / cartoon / tube の
Renderer はこの状態で作られます。

分子を読み込んだときには、分子ごとに色が自動で付きます。シーンに読み込んだ順に、Okabe-Ito の
色を 1 つずつ分子に割り当て、上と同じ規則で塗ります (同じ色をメニューから選んだときと同じ結果です)。
使った色はシーンに保存されるので、保存したシーンを開き直しても色は変わりません。

[Legacy mode](scene.md#compatibility) のシーン (CueMol2 で作ったシーンを含む) では、読み込んだときの
着色は CueMol2 default と同じ 4 色で、分子ごとには変わりません。

<!-- TODO(content): 行の追加・削除・並べ替え、選択式の指定、色の指定、
     マテリアル修飾子との組み合わせを記載 (ColorPane.tsx の Paint 表を参照) -->

色の記法は [色の記法](color-syntax.md)、選択範囲の書き方は
[選択式の文法](selection.md) を参照してください。

## Solid

Renderer 全体を単一の色で塗ります。分子表面 (molsurf / isosurf / dsurface) でも
同じように使用できます。

色に `$molcol` を指定すると、分子 Object 側の着色に従います
(→ [分子側の着色](#分子側の着色-molcol))。これは Paint に (`*`, `$molcol`) の 1 行だけを
置いたのと同じ結果になります。Solid ですべてを同じ `$molcol` で塗っても、`$molcol` が指す
分子側の色は原子ごとに違うので、結果として原子ごとに色が変わります。

## CPK

元素ごとにあらかじめ決められた色を割り当てます。
C / N / O / S / P / H とその他について、それぞれ色を指定できます。

<!-- TODO(content): 各元素の既定色 (default_style.xml の DefaultCPKColoring) -->

## Bfac/Occ

温度因子 (B-factor) や占有率などの値に応じて、色を連続的に変化させます。

| 項目 | 説明 |
|---|---|
| **Mode** | 色を決める値。**B-factor** / **Occupancy** (占有率) / **Distance from center** (分子の中心からの距離) |
| **Multi-colour gradient** | 複数の色を経由するグラデーションに切り替えます (下記)。 |
| **Low** / **High** (色) | 値の下限・上限での色。その間は 2 色を補間します。 |
| **Auto** | 下限・上限の値の決め方。**Manual** (下の Low / High の値) / **Auto (by mol)** (分子全体の値の範囲) / **Auto (by rend)** (その Renderer が描く原子の値の範囲) |
| **Low** / **High** (値) | 下限・上限の値。**Auto** が **Manual** のときだけ編集できます。 |

### 多色のグラデーション

**Multi-colour gradient** を ON にすると、2 色の補間の代わりに、複数の色を経由する
グラデーションで塗ります。ON にした直後は、いまの 2 色と同じ両端の 2 点のグラデーションになるので、
見た目は変わりません。ON の間は **Low** / **High** 以下の行が隠れ、代わりにグラデーションの
編集欄が表示されます。OFF に戻すと、2 色の補間に戻ります。

編集欄の操作は [Multi-gradient](#multi-gradient) と同じです。ヒストグラムには原子の値
(B-factor か占有率) の分布が表示されます。**Distance from center** ではヒストグラムは表示されません。

- ストップの値は B-factor・占有率・距離そのものの値です。**Auto** の設定は使われません。
  範囲の外の値は、近い端のストップの色になります。
- プリセットには、Rainbow / Resmap / Heatmap に加えて **AlphaFold pLDDT** があります。
  AlphaFold の予測の信頼度 (pLDDT、0〜100) を ChimeraX と同じ色で塗ります。

| pLDDT | 色 |
|---|---|
| 0 | 赤 |
| 50 | 橙 |
| 70 | 黄 |
| 90 | 水色がかった青 |
| 100 | 青 |

[Get PDB](get-pdb.md#alphafold-db) で AlphaFold DB から取得した構造は、この色で表示されます
(AlphaFold のモデルは B-factor の欄に pLDDT を持っています)。

編集は 1 回の操作ごとに Undo で戻せ、シーンに保存されます。

## Rainbow

残基番号などの並び順に沿って、色相を連続的に変化させます。

<!-- TODO(content): モード・基準・開始 / 終了色相・明度・彩度を記載 -->

## 静電ポテンシャル

静電ポテンシャルマップ ([ElePotMap](objects/elepot.md)) の値に応じて分子表面を塗ります。
**分子表面系の Renderer でのみ**選択できます。

計算には APBS / PDB2PQR が必要です
(→ [外部ツールの設定](../install/external-tools.md))。

<!-- TODO(content): 対象マップの指定、SAS 着色の可否、低 / 中 / 高の値と色を記載 -->

## Multi-gradient

マップの値に応じて、複数の色を経由するグラデーションで塗ります。
密度マップなどのマップ系の Renderer と、分子表面系の Renderer (molsurf / dsurface) で選択できます。

設定欄には対象マップのヒストグラムとグラデーションバーが表示され、
バー上のストップ (色の区切り) を直接操作して編集します。

- ストップはドラッグで移動します。バーの空きをクリックすると追加、下方向へ
  ドラッグすると削除されます。
- 選択したストップの値と色は、入力欄からも編集できます。
- プリセット (Rainbow / Resmap / Heatmap) から始めることもできます。

編集は分子ビューに即座に反映され、1 回の操作ごとに Undo で戻すことができます。

<!-- TODO(content): 対象マップの指定と既定値、各プリセットの内容を記載 -->

## Reset to default style

Renderer の着色を、既定のスタイルで定義された状態に戻します
(→ [スタイル](styles.md))。

## 分子側の着色 (`$molcol`)

Renderer ごとではなく分子 Object 側に着色を持たせ、複数の Renderer で共有することも
できます。この場合、Renderer 側の色指定に `$molcol` を使用してください
(→ [色の記法](color-syntax.md#分子色表記))。

分子表面の Renderer では、[Solid](#solid) の色として `$molcol` を選ぶとこの形になります。

## 関連項目

- [色の記法](color-syntax.md)
- [選択式の文法](selection.md)
- [スタイル](styles.md)
- [サイドパネル](../ui/side-panels.md)

---

*確認対象: CueMol3 3.0.6.577*
