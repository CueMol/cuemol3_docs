# cpk (空間充填モデル)

原子をファンデルワールス半径の球で描画する空間充填モデルの Renderer です。
対象 Object: 分子 (MolCoord)。実装クラスは CPK2Renderer です。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): cpk の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Atom radii

### Detail

Clip cap / Cap color
:   スラブの手前の面で切れた断面のふたの塗り方 (*Atom colors* / *Solid color* / *Off*) と、
    *Solid color* のときの色。既定は *Atom colors* で、原子の球と結合の棒がそれぞれ自分の色でふたをします
    (→ [Slab caps](common.md#スラブの断面のふた-slab-caps))。

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を cpk のインスペクタセクションと C++ 定義から起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [ballstick](ballstick.md)
- [dsurface](dsurface.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.9.585*
