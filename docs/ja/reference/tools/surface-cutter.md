# スラブ面での切断 (Cut by slab plane)

今のスラブの手前の面で、Renderer や分子表面を切ります。
**Tools &gt; Cut by slab plane...** で **Cut by slab plane** ダイアログを開きます。

![Clip renderer を選んだ Cut by slab plane ダイアログ](../../../assets/images/reference/tools/surface-cutter/dialog.webp){ width="380" .on-glb }

**Method** で方法を選びます。

| Method | 内容 |
|---|---|
| **Clip renderer** (既定) | 切る面を Renderer に固定します。Object は書き換えないので、あとから外すことができます。どの種類の Renderer にも使えます。 |
| **Cut surface** | 分子表面 (MolSurfObj) そのものを切断し、断面のメッシュを作ります。 |
| **Remove clip** | **Clip renderer** で固定した面を外します。 |

## 切断面を決める

切断面は、分子ビューの**手前側のスラブ面**です。ダイアログを開く前に、視線の方向・
視点の位置・スラブを調節して、スラブで対象が切れて中が見える状態にしておきます
(→ [マウス・トラックパッド操作](../../ui/mouse-input.md))。

## Renderer を切る (Clip renderer)

![ヘモグロビン (4HHB) の分子表面だけを切った例。cartoon とヘムは切れずに残る](../../../assets/images/reference/tools/surface-cutter/clip-renderer.webp){ width="500" .on-glb }

| 項目 | 既定値 | 説明 |
|---|---|---|
| **Target renderer** | — | 切る Renderer か Renderer グループ。シーンツリーで選んでからダイアログを開くと、それが選ばれています。 |
| **Cross section** | Renderer setting | 断面のふたの塗り方。*Renderer setting* は、その Renderer の **Clip cap** の設定のままにします。ほかの選択肢は Renderer の種類によって異なり、*No section* を選ぶとふたを付けません。ふたの付かない種類の Renderer とグループでは表示されません。 |

**OK** を押したあとでスラブを広げると、対象の Renderer だけが切れたまま残ります。面は Renderer に
固定されているので、分子を回しても切り口の位置は変わりません。ふたの塗り方は、あとから
インスペクタの **Clip cap** で変更できます。

切る位置を変えるには、スラブを合わせ直してもう一度実行します (前の面と置き換わります)。
元に戻すには **Remove clip** を選び、**Target renderer** で Renderer を指定します。切る操作も
外す操作も、1 回の Undo で元に戻せます。

切った Renderer の性質と制限は
[Renderer を切る面 (Clip plane)](../renderers/common.md#renderer-を切る面-clip-plane) を参照してください。

## 分子表面を切断する (Cut surface)

| 項目 | 既定値 | 説明 |
|---|---|---|
| **Target surface** | — | 切断する分子表面の Object |
| **Cross section** | Complete | 断面の扱い (下表) |
| **Section mesh density (/A)** | 5.0 | 断面に作る三角メッシュの密度。大きくすると細かくなりますが、計算に時間がかかります。 |

**Cross section** の選択肢は次のとおりです。

| Cross section | 内容 |
|---|---|
| **Complete** | 切断した表面と断面を、同じ Object にまとめます。 |
| **Separately** | 切断した表面と断面を、別々の Object にします。断面は `sect_<元の名前>` という新しい Object になります。断面だけ違う色にしたい場合に使います。 |
| **Section only** | 断面だけを残します。 |
| **No section** | 切断した表面だけを残します (断面の無い、穴の開いた表面になります)。 |

**OK** を押すと、今のスラブの面で表面が切断されます。切断は 1 回の Undo で元に戻せます。

OK を押した直後は、スラブによる切り取りと重なって、何も起きていないように見えることがあります。
分子を回転させるか、スラブを広げると、切断されているのを確認できます。

![Cut surface で切断した分子表面](../../../assets/images/reference/tools/surface-cutter/cut-surface.webp){ width="500" .on-glb }

切断した表面は、シーンを `.qsc` に保存すると、切断された状態のまま保存されます。

!!! warning "切断する前にシーンを保存してください"
    一度切断した面と干渉する面で切断し直すと、エラーになって断面が作られないことがあります。

## Console から使う

[Console](../plugins/console/index.md) の native モードでは、次のコマンドで同じ処理を行えます。

- `clip_renderer` は Renderer に面を固定します。`cap` (`solid` / `surface` / `off`) でふたの塗り方を、
  `normal` と `point` でスラブ以外の面を指定できます。`remove_clip_plane` で外します。
- `cut_surface` は分子表面を切断します。`mode` で断面の扱い
  (`full` / `separate` / `sect` / `body`) を指定します。

各コマンドは [Console のコマンド一覧](../plugins/console/commands.md) を参照してください。

## 関連項目

- [Tools メニュー](../../menu/tools.md)
- [分子表面の生成](mol-surface.md) / [MolSurfObj (分子表面)](../objects/molsurf.md)

---

*確認対象: CueMol3 3.0.11.592*
