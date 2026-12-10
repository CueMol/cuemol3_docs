# molsurf (分子表面・計算済み)

生成済みの分子表面 Object を描画する Renderer です。
対象 Object: 分子表面 (MolSurfObj) — 分子 Object 以外を対象とする唯一の分子系 Renderer です。

分子表面 Object は Tools メニューの **Mol surface generation...** で生成します
(→ [分子表面の生成](../tools/mol-surface.md))。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): molsurf の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### MolSurf

Clip cap / Cap color / Cap grid
:   スラブの手前の面で切れた断面のふたの塗り方 (*Solid color* / *Same as surface* / *Off*)、
    *Solid color* のときの色、*Same as surface* のときに色を求める格子の間隔。既定は *Solid color* で、
    色は表面の色です (→ [Slab caps](common.md#スラブの断面のふた-slab-caps))。

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を molsurf のインスペクタセクションと C++ 定義から起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [dsurface](dsurface.md)
- [dsurf2](dsurf2.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.9.585*
