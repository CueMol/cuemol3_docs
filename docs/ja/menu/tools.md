# Tools メニュー

構造の解析や計算を行うツールを集めたメニューです。

!!! info "結合の編集はツールパレットに移動しました"
    CueMol2 の Tools &gt; Mol bond editor... は、CueMol3 では分子ビュー左端の**ツールパレット**にある
    **Add Bond** ツールに置き換わりました。メニュー項目はありません
    (→ [ツールバーとツールパレット](../ui/toolbar-tools.md))。

## 解析・生成ツール

各項目の詳しい説明は、項目名のリンク先のページにあります。

| 項目 | 説明 | ショートカット |
|---|---|---|
| [Molecular superposition...](../reference/tools/superpose.md) | 2 つの分子を重ね合わせます (US-align / SSM / LSQ)。結果の RMSD などは Output パネルのログに表示されます。 | |
| [Interaction...](../reference/tools/interaction.md) | 原子間の相互作用 (距離・水素結合) を検出し、ラベルとして表示します。対象分子と選択範囲、距離の範囲、ラベル数の上限を指定できます。 | |
| [Reassign secondary str...](../reference/tools/secondary-structure.md) | タンパク質の二次構造を再計算して割り当て直します。 | |
| [Mol morphing animation...](../reference/tools/morphing.md) | 2 つの構造間を補間するモーフィングアニメーションを作成します。対象の分子をモーフィング用の分子 Object (MorphMol) に変換し、その MorphMol にフレームとなる別の構造を追加します。 | |
| [Mol surface generation...](../reference/tools/mol-surface.md) | 分子表面 (溶媒排除表面: SES) Object を生成します。対象分子・選択範囲・メッシュ密度 (Point density)・プローブ半径・生成アルゴリズム (Algorithm) を指定します。 | |
| [Cut by slab plane...](../reference/tools/surface-cutter.md) | 表示範囲を区切るスラブ (前後クリッピング) の手前の面で、分子の描画や表面を切断します。Renderer に切断面を設定して表示を切り取る方法と、分子表面メッシュそのものを切断する方法があります。 | |
| [APBS elepot calculation...](../reference/tools/apbs.md) | APBS を使って静電ポテンシャルマップを計算します。pdb2pqr で電荷と半径を割り当ててから APBS を実行し、結果を読み込みます。 | |

!!! warning "APBS の利用には設定が必要です"
    APBS と pdb2pqr の実行ファイルのパスが Settings で未設定の場合、ダイアログの **Start** は押せません
    (→ [外部ツールの設定](../install/external-tools.md))。

!!! info "分子表面の生成アルゴリズム"
    **Algorithm** では *Auto* / *MeshMS* / *BALL* を選択できます。既定の *Auto* は MeshMS を選び、
    MeshMS が失敗した場合は自動的に BALL に切り替わって生成を試みます
    (→ [MolSurfObj (分子表面)](../reference/objects/molsurf.md))。

!!! tip "距離・角度・二面角の計測"
    原子間の距離・角度・二面角の計測はメニューではなく、分子ビュー左端の**ツールパレット**にある
    Distance / Angle / Torsion ツールで行います
    (→ [ツールバーとツールパレット](../ui/toolbar-tools.md))。

---

*確認対象: CueMol3 3.0.11.592*
