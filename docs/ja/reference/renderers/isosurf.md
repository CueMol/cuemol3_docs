# isosurf (等値面)

電子密度マップなどのスカラー場を、等値面 (サーフェス) として描画する Renderer です。
対象 Object: 密度マップ (DensityMap)、静電ポテンシャルマップ (ElePotMap)。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): isosurf の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Isosurf

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を isosurf のインスペクタセクションと C++ 定義から起こす -->

Map kind
:   このマップの種類 (*Crystallographic* / *Cryo-EM*)。読み取り専用で、
    [DensityMap](../objects/densitymap.md#マップの種類-map-type) の **Map type** の判別結果です。

Region
:   表示する範囲。*Auto* (既定) は、結晶学的マップでは *Box around center*、
    クライオ電子顕微鏡マップでは *Full map* になります。
    *Box around center* はビュー中心の周りだけを描き、視点の移動に追従します。
    *Full map* はマップ全体を描きます。

Level of detail
:   格子を何点おきに読むか。*Auto* (既定) は、*Full map* のときは描く範囲の格子数が
    **LoD budget** に収まる最小の値 (2 の冪) を選び、*Box around center* のときは
    全格子点を使います。*1 (full resolution)* から *8* までを直接指定することもできます。

LoD budget
:   *Auto* の **Level of detail** が収めようとする格子数。単位の 1 Mcell は
    約 100 万格子点です。大きくすると細かくなりますが描画が重くなります
    (既定は 16 Mcell)。**Region** が *Full map* のときだけ表示されます。

Refine on zoom
:   ON (既定) にすると、描く範囲を視点の周りに絞り込み、その分だけ細かく描き直します。
    引いて見ているときはマップ全体が粗く、拡大した部分は細かくなります。
    **Region** が *Full map* のときだけ表示されます。

Cap mode
:   等値面が表示範囲の境界で切れる箇所を、面で閉じるかどうか。*Auto* (既定) は、
    **Region** が *Full map* のときと生成した表面 Object では閉じ、*Box around center* の
    ときは開いたままにします。*On* で常に閉じ、*Off* で常に開いたままにします。

Hide dust
:   ON にすると、等値面のうち本体から離れた小さな破片 (dust) を隠します (既定は OFF)。
    ON にしたときの **Dust size** は 5 です。OFF に戻すと、すべての破片が表示されます。

Dust size / Dust metric
:   隠す破片の大きさと、その測り方。**Hide dust** が ON のときだけ変更できます。
    **Dust metric** が *Size* (既定。破片を囲む箱のいちばん長い辺、Å)・*Area* (面積、Å²)・
    *Volume* (体積、Å³) のときは、値が **Dust size** 以下の破片を隠します。
    *Largest N by size* / *Largest N by area* / *Largest N by volume* のときは、
    大きい順に **Dust size** 個の破片だけを残します。
    大きさは、表示範囲 (**Region**) と **Level of detail** で切り出した後の等値面で測ります。
    このため *Box around center* では、範囲の端で切れた大きな密度が小さな破片として
    隠れることがあります。

Clip cap / Cap color / Cap grid
:   スラブの手前の面で切れた断面のふたの塗り方 (*Solid color* / *Same as surface* / *Off*)、
    *Solid color* のときの色、*Same as surface* のときに色を求める格子の間隔。既定は *Solid color* で、
    色は表面の色です (→ [Slab caps](common.md#スラブの断面のふた-slab-caps))。

**Max grid size** と **Use periodic boundary** は、**Region** が
*Box around center* のときだけ表示されます。

色の既定値は明るい灰色です (等高線メッシュの [contour](contour.md) は青)。

## 関連項目

- [Renderer の一覧](index.md)
- [contour](contour.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.9.585*
