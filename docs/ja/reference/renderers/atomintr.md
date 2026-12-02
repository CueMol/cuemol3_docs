# atomintr (計測表示)

原子間の距離・角度・二面角や、水素結合などの相互作用を線とラベルで表示する
Renderer です。対象 Object: 分子 (MolCoord)。

!!! note "ふだんは計測ツールから自動的に作成されます"
    atomintr は、ツールパレットの計測ツール (Distance / Angle / Torsion) や
    Tools メニューの **Interaction...** を使うと自動的に作成されます
    (→ [ツールバーとツールパレット](../../ui/toolbar-tools.md)、
    [相互作用の抽出](../tools/interaction.md))。
    New Renderer ダイアログからも作成できますが、計測を追加するまで何も描かれません。
    ファイルを開くときの Renderer type の一覧には表示されません。

!!! info "準備中"
    このページは骨組みのみです。各プロパティの詳細は今後追加されます。

## 概要

<!-- TODO(screenshot): atomintr の表示例 -->

## プロパティ

共通プロパティは [Renderer 共通プロパティ](common.md) を参照してください。

### Interaction

### Dashed line

### 3D tube

### Value label

**Font name** は、システムにインストールされているフォントの一覧から選びます
(Settings の Atom Label Font と同じ一覧です → [設定項目](../settings.md))。

**Label on top** を ON にすると、手前にある形状に隠されず、常にラベルが見えます (既定は OFF)。

### Outline / Shadow / Background

計測値のラベルの縁取り・影・背景の箱です。項目と既定値は名前ラベルと同じです
(→ [namelabel の Outline / Shadow / Background](namelabel.md#outline--shadow--background))。
**Show label** が OFF のときは変更できません。

<!-- TODO(content): プロパティ表 (インスペクタ表記 / プロパティ名 / 既定値 /
     説明) を atomintr のインスペクタセクションと C++ 定義から起こす -->

## 関連項目

- [Renderer の一覧](index.md)
- [マテリアル](material.md) / [エッジライン](edge-lines.md)

---

*確認対象: CueMol3 3.0.8.583*
