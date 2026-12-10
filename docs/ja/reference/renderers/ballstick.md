# ballstick

原子を球、結合を円柱で描画する Renderer です。
対象 Object: 分子 (MolCoord)。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): ballstick の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Ball and stick

Clip cap / Cap color
:   スラブの手前の面で切れた断面のふたの塗り方 (*Atom colors* / *Solid color* / *Off*) と、
    *Solid color* のときの色。既定は *Atom colors* で、原子の球と結合の棒がそれぞれ自分の色でふたをします
    (→ [Slab caps](common.md#スラブの断面のふた-slab-caps))。

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を ballstick のインスペクタセクションと C++ 定義から起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [cpk](cpk.md)
- [simple](simple.md)
- [anisou](anisou.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.9.585*
