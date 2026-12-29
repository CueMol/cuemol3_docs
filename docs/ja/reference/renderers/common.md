# Renderer 共通プロパティ

すべての Renderer が持つプロパティです。プロパティインスペクタの **Properties** タブの
先頭にある **Basic settings** と **Edge lines** のセクションに表示されます
(→ [プロパティインスペクタ](../../ui/inspector.md))。

## 基本設定

Name
:   Renderer の名前。シーン内で一意である必要があります。

Selection
:   この Renderer が描画する範囲を指定する[選択式](../selection.md)。
    分子 (MolCoord) を対象とする Renderer のみで有効です。

Visible
:   表示 / 非表示の切り替え。シーンツリーの目のアイコンと連動します。

Locked
:   ロック。ON にすると編集操作の対象から外れます。

## 質感と透明度

Material
:   質感を指定します。既定は空 (指定なし) で、この場合 `default` が適用されます。
    → [マテリアル](material.md)

Opacity
:   不透明度。1 で完全に不透明、0 に近づくほど透明になります。

Clip cap / Clip cap color / Clip cap grid
:   スラブの手前の面で切れた断面のふたの塗り方。ふたが付く Renderer にだけ表示されます。
    → [Slab caps](#スラブの断面のふた-slab-caps)

### 半透明の Renderer の重なり方

Opacity を 1 より小さくした Renderer は、分子ビューでも、レンダリングウィンドウ (Umbreon) と
同じ方式で背景に重ねられます。

- 1 つの Renderer の中では、いちばん手前の面だけが見えます。自分の裏側の面が透けて
  まだらに見えることはありません。
- 半透明の Renderer どうしが重なっても、描く順番によらず同じ色になります。
- ラベルの **Label on top** を ON にしたものは、半透明の Renderer の上に表示されたままになります。
- 半透明の Renderer はアンビエントオクルージョンの陰影を落としません。分子を半透明の表面で
  包んでも、中の構造が暗くなりません。半透明の Renderer 自身にも、アンビエントオクルージョンは
  掛かりません。

レンダリングウィンドウでの重ね方の設定は、[レンダリング](../rendering.md#transparency) の
**Transparency** を参照してください。

## スラブの断面のふた (Slab caps)

スラブの手前の面で分子が切れたとき、切り口を平らな面 (ふた) で閉じることができます。
中が空洞に見えず、中身の詰まった立体の断面のように見えます。

![ヘモグロビン (4HHB) の分子表面をスラブで切った例。左から Slab caps が OFF、Clip cap が Solid color (Clip cap color は灰色)、Same as surface](../../../assets/images/reference/renderers/common/slab-caps.webp){ .on-glb }

ふたを付けるかどうかは、シーンに 1 つのスイッチで切り替えます。Explorer の
[View パネル](../../ui/side-panels.md#view-パネル)の **Slab caps** を ON にします (既定は OFF)。
ふたの塗り方は Renderer ごとに設定します。

![Explorer の View パネルの Slab caps のスイッチ](../../../assets/images/reference/renderers/common/view-slab-caps.webp){ width="304" .on-glb }

ふたが付く Renderer は次のとおりです。これらの Renderer では、**Basic settings** の末尾
(**Opacity** の次) に **Clip cap** と **Clip cap color** の行があります。

| Renderer | Clip cap の選択肢 (先頭が既定) | Clip cap color の既定 |
|---|---|---|
| [isosurf](isosurf.md) / [dsurface](dsurface.md) / [molsurf](molsurf.md) | *Solid color* / *Same as surface* / *Off* | 表面の色 |
| [cpk](cpk.md) / [ballstick](ballstick.md) / [tracestick](tracestick.md) | *Atom colors* / *Solid color* / *Off* | 白 |
| [tube](tube.md) / [ribbon](ribbon.md) / [cartoon](cartoon.md) / [nucl](nucl.md) | *Solid color* / *Off* | 白 |

Clip cap
:   ふたの塗り方。*Solid color* は **Clip cap color** の 1 色で塗ります。*Same as surface* は表面と同じ
    塗り方で、切り口の位置の原子の色 (`multigrad` / `potential` の着色ではマップの値の色) になります。
    *Atom colors* は、原子の球と結合の棒がそれぞれ自分の色でふたをします。*Off* はこの Renderer だけ
    ふたを付けません。**Slab caps** が OFF のときも設定できます (反映されるのは ON のときです)。

Clip cap color
:   *Solid color* のときのふたの色。**Clip cap** が *Solid color* のときだけ表示されます。
    表面の Renderer では、設定しない間は表面の色になります。

Clip cap grid
:   *Same as surface* のときに、ふたの色を求める格子の間隔 (0.1〜10 Å、既定 1 Å)。
    表面の Renderer だけにあります。

- 半透明の表面にも、表面と同じ透明度のふたが付きます。
- nucl では、主鎖のチューブと塩基の両方にふたが付きます。
- ballstick の環の板にもふたが付きます。重なった原子の球や cartoon の要素は、1 つの形としてふたが付きます。
- 表面やチューブのふたをクリックしても、何も選ばれません (切り口から見える裏側の面も選ばれません)。
  原子の球や結合の棒のふたをクリックすると、その原子が選ばれます。
- レンダリングウィンドウ (Umbreon) の画像にも、分子ビューと同じふたが付きます。
- ChX console では `surface cap true` / `surface cap false` で切り替えられます。

!!! note "ふたが付かない場合"
    - POV-Ray で書き出した画像
    - 小さな破片を隠した (**Hide dust**) 等値面、分子の周囲だけを表示している等値面
    - 末端の形状が *none* のチューブ、**Segment-end fade out** が ON のとき、ワイヤーフレーム表示

    大きな分子では、ふたを付けると回転が遅くなることがあります。

## Renderer を切る面 (Clip plane)

Renderer ごとに、切る面を 1 枚固定することができます。スラブはシーン全体を切りますが、この面は
その Renderer だけを切るので、分子表面を切って中の cartoon やリガンドを見せる、といった図を作ることができます。

![ヘモグロビン (4HHB) の分子表面に面を固定した例。左から、切る前、Solid color、Same as surface](../../../assets/images/reference/renderers/common/clip-plane.webp){ .on-glb }

面の付け外しは **Tools &gt; Cut by slab plane...** で行います
(→ [スラブ面での切断](../tools/surface-cutter.md#renderer-を切る-clip-renderer))。

- 切り口には、[Slab caps](#スラブの断面のふた-slab-caps) と同じ Renderer でふたが付き、塗り方も同じ
  **Clip cap** の行で設定します。View パネルの **Slab caps** が OFF でも付きます。
- レンダリングウィンドウ (Umbreon) の画像にも、分子ビューと同じように反映されます。切り取った部分は影を落としません。
- 面はシーンに保存されます。

!!! note "制限"
    - 1 つの Renderer に固定できる面は 1 枚です。固定した面を GUI で動かすことはできません。
    - POV-Ray で書き出した画像には反映されません。
    - ballstick の環の板にはふたが付きません。

## 主鎖のつながりの判定 (Link mode)

主鎖を描く Renderer ([ribbon](ribbon.md) / [cartoon](cartoon.md) / [tube](tube.md) /
[spline](spline.md) / [trace](trace.md) / [tracestick](tracestick.md)) は、隣の残基とつながっていない
ところで主鎖を切って描きます。つながっているかどうかの判定の方法を、各 Renderer の固有のセクションの
**Link mode** で選択できます。

C-N link
:   残基のあいだの C-N 結合が無いところで切ります (既定)。

CA link
:   C-N 結合に加えて、Cα の前後の結合 (Cα-C、N-Cα) が伸びているところでも切ります。上限は
    Cα-C が 2.05 Å、C-N と N-Cα が 1.975 Å です (PyMOL が 2 つの原子を結合とみなす距離と同じです)。
    N も C も持たない残基 (Cα 原子だけのモデル) は、残基番号が続いていればつながっているとみなします。

- *C-N link* では、Cα の位置が歪んでいても C-N 結合が正常ならつながって描かれ、Cα 原子だけのモデルは
  残基がすべてばらばらになります。このような分子には *CA link* を使います。
- *CA link* の対象はタンパク質の主鎖だけです。核酸と、**Pivot atom name** で Cα 以外の原子を指定した
  場合は、*C-N link* と同じ判定になります。[nucl](nucl.md) にはこの行がありません。
- *CA link* で 1〜2 残基だけの短い断片ができたとき、ribbon / tube / spline はその断片を描きません
  (cartoon は 1 残基の断片を描きません)。[disorder](disorder.md) の点線は、対象の Renderer の
  Link mode に従います。
- 切れる場所は、原子が動いても変わりません。トラジェクトリの再生中に切れ目が増減することはありません。
- 設定はシーンに保存されます。

## エッジライン

Edge type
:   エッジ線の種類 (None / Edges / Silhouette)

Width
:   エッジ線の太さ (Å 単位)

Color
:   エッジ線の色

面を持たない Renderer (simple / trace / spline / contour / gpu_mapmesh、選択のハイライト、
単位格子、[namelabel](namelabel.md)) には、エッジラインの設定は表示されません。
→ [エッジライン](edge-lines.md)

!!! info "準備中"
    各プロパティの既定値・値の範囲・プロパティ名 (Generic タブでのキー) の一覧は
    今後追加されます。

<!-- TODO(content): RendererCommonSection.tsx と C++ Renderer.qif から
     プロパティ表 (インスペクタ表記 / プロパティ名 / 型 / 既定値) を起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)
- [選択式の文法](../selection.md)

---

*確認対象: CueMol3 3.0.11.592*
