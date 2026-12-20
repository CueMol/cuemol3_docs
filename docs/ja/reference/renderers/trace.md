# trace (Cα トレース)

主鎖の pivot 原子 (タンパク質では Cα) を線で結んで描画する Renderer です。
対象 Object: 分子 (MolCoord)。設定項目は [simple](simple.md) と共通の線幅と、Link mode です。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): trace の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Trace

Link mode
:   主鎖のつながりの判定の方法 (*C-N link* / *CA link*)。既定は *C-N link* です
    (→ [Link mode](common.md#主鎖のつながりの判定-link-mode))。

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を trace のインスペクタセクションと C++ 定義から起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [simple](simple.md)
- [spline](spline.md)
- [tube](tube.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.10.586*
