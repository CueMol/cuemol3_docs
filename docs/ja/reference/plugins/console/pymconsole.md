# PyM console

**PyM console** は、[Console](index.md) で使える PyMOL 互換の console です。
PyMOL のコマンド言語の一部を解釈します。
`fetch 1crn` や `bg_color white` のような、PyMOL で使っていたコマンドをそのまま入力できます。
2.3.20.539 までは **PyM console** という独立したプラグインでした。

PyMOL との完全な互換は目指しておらず、**すでに知っているコマンドが動くこと**が
目的です。コマンドの解析と ++tab++ 補完は PyMOL の実装を移植したもので、
エラーの文言も同じです。

## 有効にする

**PyM console** プラグインで提供されます。**Console** プラグインとともに既定で有効で、
下部パネルの先頭に **Console** タブがあります (→ [プラグイン](../index.md))。ツールバー左端の切り替えで **PyMOL** を選ぶか、
行に `pymol` とだけ打って実行すると、PyM console になります (→ [モードの切り替え](index.md#モードの切り替え))。

**Settings &gt; Plugins &gt; Installed** で **PyM console** を無効にすると、
切り替えの **PyMOL** と tritium_cli の `--dialect pymol` が使えなくなります。

## 入力と補完

![PyM console。ツールバーで PyMOL を選び、プロンプト `PyM>` で `help` を実行したところ](../../../../assets/images/reference/plugins/console/pymconsole.webp){ width="604" .on-glb }

プロンプトは `PyM&gt;` です。

| 操作 | 動作 |
|---|---|
| ++enter++ | コマンドを実行します。 |
| ++shift+enter++ | 改行します。 |
| ++tab++ | カーソルより前の部分を補完します。カーソルより後ろはそのまま残ります。候補が複数あるときは、プロンプトのすぐ上に一覧が表示されます。一覧が出ているときにもう一度押すと、候補を選ぶメニューになります (→ [入力と補完](index.md#入力と補完))。 |
| ++up++ / ++down++ | 入力の履歴をたどります (履歴は native モードとは別です)。 |

- ++tab++ の挙動は PyMOL に合わせてあります。コマンド名がすでに確定しているときは補完せず、
  コマンド名や引数の候補に該当するものが無い場合はファイル名の補完にフォールバックします。
- 日本語入力の変換を ++enter++ で確定したときは、コマンドは実行されません。
- `util.cbag('ligand')` や `movie.rock(10)` のような、Python の関数呼び出しの形で書いた行は、
  同じ引数のコマンド (`util.cbag ligand`) として実行されます。`cmd.<名前>(...)` は `<名前>` のコマンドとして
  実行されます。
- **1 回の実行が 1 回の Undo にまとまります。**
- ツールバーの **Clear** で記録領域を消去、**Help** で PyM console のコマンドの一覧を表示します。
- 実行中は「Running...」の横に **Stop** が表示されます。押すと次のコマンドの前で止まり、
  ダウンロード中であれば取り消します。それまでに実行した分は残ります。

## スクリプトとログ

- `@file.pml` または `run file.pml` で、`.pml` スクリプトを実行します。スクリプトの中から
  別のスクリプトを呼ぶこともできます。**スクリプト全体が 1 回の Undo にまとまります。**
- PyMOL にはあるが PyM console に無いコマンドや設定の行は、**警告を出して飛ばし**、次の行へ進みます
  (プロンプトで打った行も同じです)。描くことのできない表示 (`show mesh` / `volume` など) と、
  `.pse` / `.cif` への `save` も同じ扱いです。PyMOL にも無い名前 (綴りの誤り)、Python の文
  (`for` / `import` など)、引数の誤りは、エラーになってスクリプトが止まります。
- `log_open` でファイル (既定は `log.pml`) を開くと、それ以降にプロンプトで打ったコマンドが
  記録されます。`log_close` で記録を終えます。記録したファイルは `@` でそのまま再実行できます。
  スクリプトから実行されたコマンドは記録されません。
- native モードで記録した操作のファイル (`.qax`) は、PyM console では実行できません。
  native モードに切り替えて実行してください (→ [操作の記録と再生](../../actions.md))。

## 対応コマンド

各コマンドの引数は `help <コマンド>` で確認できます。

| 分類 | コマンド |
|---|---|
| 読み込みと保存 | `load` / `fetch` / `load_traj` / `save` / `png` / `ray` / `run` / `reinitialize` |
| Object | `delete` / `set_name` / `enable` / `disable` / `get_names` / `get_chains` / `create` / `extract` / `remove` / `alter` / `pseudoatom` / `symexp` / `split_states` / `group` |
| 選択 | `select` / `indicate` / `deselect` / `count_atoms` |
| 表示 | `show` / `hide` / `as` (`show_as`) / `cartoon` / `color` / `spectrum` / `set_color` / `bg_color` / `label` / `util.cba*` (`util.cbag` など) / `util.cnc` / `util.cbc` / `util.rainbow` / `util.chainbow` / `util.color_objs` / `util.performance` / `preset.pretty` / `preset.publication` / `preset.ligand_sites` |
| マップ | `isomesh` / `isosurface` / `isolevel` |
| 計測 | `distance` / `angle` / `dihedral` |
| 重ね合わせ | `align` / `super` / `cealign` / `pair_fit` |
| ビュー | `zoom` / `center` / `orient` / `reset` / `turn` / `move` / `view` / `get_view` / `set_view` / `refresh` / `rebuild` / `scene` |
| アニメーション | `mplay` / `mstop` / `rewind` / `frame` / `count_states` / `movie.add_roll` / `movie.add_rock` / `movie.add_nutate` / `movie.roll` / `movie.rock` / `movie.nutate` / `movie.tdroll` / `rock` |
| 設定 | `set` / `get` / `unset` / `set_bond` |
| スクリプトとログ | `@` / `run` / `log_open` / `log_close` / `log` |
| その他 | `undo` / `redo` / `cd` / `pwd` / `ls` / `help` / `quit` / `exit` |

- `load` は構造・マップのファイルのほか、`http(s)://` の URL、`.qsc` / `.pse` のシーン、
  `.pml` スクリプトを受け付けます。`.qsc` は、現在のシーンが新規で空でなければ新しいタブに開きます。
  `.pse` を読み込んだときは、引き継げなかったものが警告として表示されます
  (→ [PyMOL セッションの読み込み](../../pymol-session.md))。
- `load` / `fetch` に `multiplex=1` を付けると、状態 (model) ごとに `<object>_0001` のような Object を作ります。
  `split_states` は、読み込んだ後の Object から同じように作ります (元の Object は残ります)。
  どちらも PDB と mmCIF だけが対象です。
- `load_traj` は MD トラジェクトリのフレームを分子に読み込みます (**MD Tools** プラグインが有効のとき)。
  対象の分子は PyMOL と同じく、`object` で指定したもの、なければファイルと同じ名前の分子、なければ
  最後に読み込んだ分子です。既定の `state=1` では今あるフレームを置き換え、`state=0` では後ろに足します。
  `interval` (N フレームごとに読み込む) と `selection` (一部の原子だけを読み込む) に対応しています。
  `start` / `stop` / `max` / `average` などは、警告を出して無視します。`load` にトラジェクトリのファイル
  (`.dcd` / `.xtc` など) を渡したときも、`load_traj` と同様にその分子にフレームを追加します。トラジェクトリは分子として扱われ、
  `color` / `show` / `count_atoms` などの対象になります。
- `fetch` は RCSB から取得します。`type=pdb1` などで生物学的集合体を、`type=2fofc` /
  `type=fofc` で密度マップを取得します。`1abcA` や `1abc_A` と書くと、そのチェーンだけを残します。
  `fetch EMD-3489` (または `emd_3489`) は EMDB の電顕マップを取得します。数字だけの場合は
  `fetch 3489, type=emd` と書きます。
- `load` / `fetch` で読み込んだ分子は、PyMOL と同じように分けて表示されます。タンパク質は
  cartoon、核酸は PyMOL の cartoon と同じ梯子 (リン酸に沿った tube と塩基ごとの棒)、炭素を含むリガンドは
  sticks、それ以外のリガンドは spheres、水は lines で、続く `show` / `hide` / `as` はそれぞれの部分ごとに
  適用されます。
- 色は原子ごとに分子が持ち、どの表示も同じ色で描かれます。あとから表示したものも同じ色になります
  (`color red, lig` の後の `show sticks, lig` は赤)。`spectrum` / `util.rainbow` / `util.chainbow` の後に
  一部へ `color` すると、その部分だけが変わります。`cartoon_color` / `stick_color` / `sphere_color` /
  `surface_color` / `line_color` の設定で、表示ごとの色を指定することもできます。
- `set_color` で組み込みの色の名前 (`oxygen` など) を定義し直すと、その色が使われ、`.qsc` にも保存されます。
- 分子表面 (`show surface`) は、タンパク質と核酸から計算します。リガンドと水は覆いません。
  `hide surface, sel` は表示を外すだけで、表面の形は変わりません。`show dots` は分子表面を点で描きます。
- 表示の名前は PyMOL に合わせています。PyMOL の `cartoon` は CueMol の ribbon で、PyMOL の
  `ribbon` は Cα を直線でつなぐ表示 (tracestick) です。
- `save` は拡張子で形式を決めます。分子 (選択の範囲だけも可) は `.pdb` / `.sdf` / `.mol` /
  `.pqr`、シーンは `.qsc`、ビューは `.png` / `.pov` / `.stl` です。
- `ray` はビューを[レンダリング](../../rendering.md) (GI) で描画します。実行中は **Stop** で止められ、
  続く `png` でその画像を保存します (`ray` を実行してから `png` を実行するまでの間にビューやシーンを変えた場合は、通常のビューを保存します)。
  `png` に `ray=1` を付けると、その場でレンダリングして保存します。
- `align` / `super` / `pair_fit` は RMSD を表示します。`align` / `super` はどちらも US-align による
  重ね合わせで、配列アラインメントは行いません。RMSD とあわせて、対応づけた残基の数と
  TM-score も表示します。`cealign` も、`super` と同じ US-align による重ね合わせです。
  `pair_fit` は原子を順に対応づける最小二乗法の重ね合わせです。
- `spectrum b` / `spectrum q` に 3 色以上のパレット (`rainbow`、`blue_white_red` など) を指定すると、
  PyMOL と同じく、値の範囲に色を等間隔に並べた多色のグラデーションで原子を塗ります。
  選択の一部だけを塗ることもできます。
- `get_view` / `set_view` は PyMOL と同じ 18 個の数値の形式です。
- `movie.add_roll` / `movie.add_rock` / `movie.add_nutate` / `movie.roll` / `movie.rock` /
  `movie.nutate` / `movie.tdroll` は、視点の動きをアニメーションの要素
  ([SimpleSpin](../../animation/simplespin.md) / [RockSpin](../../animation/rockspin.md)) として
  タイムラインの末尾に追加します。PyMOL と同じく、追加するだけで再生はしません (`mplay` で再生します)。
  `movie.roll 1, 120` のように書きます (`movie.roll(1, 120)` の書き方もできます)。
- `rock` は揺れの開始と停止を切り替えます (`rock 1` で開始、`rock 0` で停止)。`mstop` でも止まり、
  ループの設定は元に戻ります。
- 速さや位相は PyMOL とおおよそ合わせてあるだけで、同じではありません。
- `label` は PyMOL の式 (`"%s%s" % (resn, resi)` など) を受け付けます。
- `distance` は、PyMOL と同じく 2 つの選択の原子のすべての組を 1 本ずつ測ります (別の Object の
  あいだでも測ることができます。ラベルは最大 100 本です)。`cutoff` を付けるとその距離以内の組だけ、
  `mode=2` は極性の接触、`mode=4` は重心どうしの 1 本になります。選択に一致する原子が 1 つも無いときは、
  警告を出して処理を続けます。値のラベルは小数 1 桁です (`label_digits` で変えることができます)。
- `zoom` / `center` / `orient` は、選択に一致する原子を含むすべての Object に合わせます。`zoom` の `buffer` にも
  対応しています。計測の名前を渡すと、測っている原子に合わせます。
- `turn` は PyMOL と同じく、カメラを回します。
- `scene` はシーン (視点と表示の状態) を保存・呼び出しします (`store` / `update` / `recall` / `next` /
  `previous` / `clear` / `rename`)。
- `cartoon tube` / `cartoon putty` は分子の cartoon 全体を tube で描き直し (putty は B-factor で太さを
  変えます)、`cartoon automatic` で元に戻します。
- `png` は選択の強調表示を描きません。`set ray_opaque_background, 0` の後の `png` は透明な背景になります。
- `quiet=1` や `async=0` のような PyMOL のキーワード引数・位置引数も受け付けます。
  CueMol で意味を持たない引数は警告を出して無視します。
- `stick_radius` / `transparency` / `line_width` / `solvent_radius` / `label_size` /
  `label_color` など、CueMol にも対応する項目がある PyMOL の設定は、該当するプロパティに割り当てられます。
  `show` の前に設定したものは、あとから表示されたものにも適用されます。
  `cartoon_side_chain_helper` / `cartoon_tube_radius` / `cartoon_discrete_colors` / `cartoon_highlight_color` /
  `valence` / `surface_type` / `label_font_id` / `label_position` / `label_outline_color` / `label_digits` /
  `dash_width` / `dash_color` / `dash_gap` / `ray_trace_mode` (輪郭線として描きます) なども使うことができます。
- `quit` / `exit` は CueMol3 を終了します。保存していない変更があれば確認が出ます。
  `quit force=true` (または `quit -f`) では確認せずに終了します。

## 選択式の翻訳

PyMOL の選択式は、CueMol の[選択式](../../selection.md)に**翻訳**されてから実行されます
(そのまま渡されるわけではありません)。演算子の優先順位は両者で一致していますが、
記号の意味が異なるものがあります。選択式の中では Object 名も使用できます
(`1abc and chain A` など)。

### 対応する語

| 種類 | PyMOL | CueMol |
|---|---|---|
| 値を取る語 | `name` (`n.`) / `elem` (`e.` / `element` / `symbol`) / `resn` (`r.` / `resname`) / `chain` (`c.`) / `alt` (`altloc`) | 同じ名前の語 |
| | `resi` (`i.` / `resid` / `resv`) | `resi` (範囲は下記) |
| | `id` (範囲・列挙も可) | `aid` |
| | `index` | `aid` から 1 を引いた値 |
| | `model` (`m.`) | Object 名 |
| | `ss H` / `ss S` / `ss L` | `helix` / `sheet` / `coil` |
| | 値の中の `*` (`name C*`) | 大文字小文字を区別しない正規表現 |
| スラッシュ記法 | `` /obj/segi/chain/resn`resi/name `` (`A/25/CA`、`////NAG` など) | 対応する語の組み合わせ |
| 比較 | `b` / `q` と `<` / `>` / `=` (`==`) / `<=` / `>=` / `!=` | `bfac` / `occ` (`<=` などは `not (bfac > v)` の形) |
| マクロ | `all` / `*` / `none` | `*` / `none` |
| | `protein` (`polymer.protein`) / `nucleic` (`polymer.nucleic`) / `polymer` | `protein` / `nucleic` / `(protein) or (nucleic)` |
| | `water` / `solvent` | `water` |
| | `hydro` / `hydrogens` | `hydrogen` |
| | `hetatm` | `ligand` |
| | `organic` / `inorganic` | `(ligand) and byres (elem C)` / `(ligand) and not byres (elem C)` |
| | `metals` | 金属元素を並べた `elem` |
| | `rep sticks+lines` など | PyM console の `pym:` の Renderer の表示範囲 |
| | `backbone` / `sidechain` / `guide` | 主鎖の原子名を並べた式 / その否定 / `(protein) and (name CA)` |
| 演算子 | `and` (`&`) / `or` (`\|`) / `not` (`!`) / `byres` (`br.`) / `around` (`a.`) / `expand` (`x.`) / `neighbor` (`nbr.`) / `extend` (`xt.`) | 同じ演算子 |
| | `bound_to` (`bto.`) | `(X) or ((X) neighbor 1)` |
| | `bycalpha` (`bca.`) | `(byres (X)) and (name CA)` |
| | `byobject` (`bo.`) | X が当たる分子では `all` |
| 2 つの選択を取る形 | `s1 within D of s2` (`w.`) | `(s1) and ((s2) expand D)` |
| | `s1 near_to D of s2` (`nto.`) | `(s1) and ((s2) around D)` |
| | `s1 beyond D of s2` (`be.`) | `(s1) and not ((s2) expand D)` |

- `hetatm` は PDB のレコードの種類ですが、CueMol はそれを保持していないため `ligand`
  (タンパク質・核酸・水のいずれでもないもの) に置き換えます。修飾残基では選ばれる原子が異なります。
- `backbone` は、タンパク質の `N` / `CA` / `C` / `O` / `OXT` と、核酸の `P` / `OP1` / `OP2` /
  `O5*` / `C5*` / `C4*` / `C3*` / `O3*` です。

### `+` と `-`

選択式は空白とかっこで語に区切られ、`+` と `-` の意味は**単独の語かどうか**で決まります。

| 書き方 | 意味 | CueMol |
|---|---|---|
| `name CA+CB` (語の中の `+`) | 値の列挙 | `name CA,CB` |
| `resi 1-10` (語の中の `-`) | 残基番号の範囲 | `resi 1:10` |
| `resi -5--1` | 負の残基番号の範囲 | `resi -5:-1` |
| `chain A + chain B` (単独の `+`) | 和 (`or`) | `(chain A) or (chain B)` |
| `protein - chain A` (単独の `-`) | 差 | `(protein) and not (chain A)` |

### Object 名と名前付き選択

- 選択式は分子ごとに翻訳されます。Object 名は、その分子では `all`、ほかの分子では `none` に
  置き換わります。選択式が Object 名を含むときは、その分子だけが対象になります。
  Object 名は大文字小文字を区別せず、`1k4c_*` のように `*` / `?` で複数の Object を指定することもできます。
- 空白や引用符を含む Object 名・Renderer 名は、PyMOL が読み込み時に付ける名前で指定します
  (英数字と `+` / `-` / `.` / `^` / `_` 以外の文字の並びを `_` 1 つにし、両端のものは落とします。
  `lig "A"` は `lig_A`、`my obj` は `my_obj`)。選択式の中でも、コマンドの引数でも使用できます。
  `get_names` と ++tab++ 補完もこの名前を返します。CueMol 側の名前は変わりません。
- `around` / `within` などの距離の基準には、ほかの分子の原子も使うことができます
  (`polymer within 5 of lig` は、`lig` が別の Object でも有効です)。
- `select na, obj1 and resi 751` のように Object を名指しした名前付き選択は、その分子だけで意味を持ちます。
- Object 名でない語は、CueMol の名前付き選択として扱われます。`%name` と書いた場合も同じです。

### 翻訳できないもの

次の語は、名前を挙げてエラーになります。

| 種類 | 語 |
|---|---|
| 演算子 | `in` / `like` / `first` / `last` / `bysegi` / `bychain` / `bymolecule` / `gap` |
| 性質 | `segi` (`s.`) / `x` / `y` / `z` / `flag` (`f`) / `color` / `pepseq` (`ps`) / `text_type` / `numeric_type` / `stereo` / `rank` / `partial_charge` / `formal_charge` |
| マクロ | `donors` / `acceptors` / `visible` / `enabled` / `bonded` / `masked` / `protected` / `center` / `origin` |
| 書き方 | 左側の選択が無い `within`、距離の無い `around`、`of` の無い `within` |

## 制限事項

- **生の Python は受け付けません。** Python のスクリプト (`.py` / `.pym`) は名前を挙げて
  拒否されます。
- `volume` と `isodot` は未実装です (警告を出して飛ばします)。
- 対応していない選択の指定は、黙って別の原子を選ぶのではなく、**名前を挙げて
  理由とともに拒否されます** (選択式の `bymolecule` など)。
- **`angle` / `dihedral` (と `distance` の `mode=4`) は 1 コマンドにつきラベル 1 つ**です。
  選択はその重心 1 点として扱われます。各選択が 1 原子なら、別の Object のあいだでも計測できます。
- `show` / `hide` は、GUI で作成した Renderer には影響しません。これらのコマンドは
  `pym:` で始まる名前の Renderer だけを操作します。
- マップの切り出しは 1 つの分子に対して働きます。
- `movie.screw` と、PyMOL の `sweep_*` の設定には対応していません。
- 未対応: MD トラジェクトリの `intra_fit` / `smooth` など、
  ピッキングに依存するコマンド (`edit` / `drag` など)、`h_add` など。
  `.cif` と `.pse` には保存できません。
- `scene` が保存するのは視点と表示の状態 (Object と `pym:` の Renderer の表示範囲) だけで、
  色と表示の種類は保存しません。
- `symexp` で作る Object の名前は CueMol の対称操作の表に従うので、PyMOL と異なることがあります。

## 関連項目

- [Console](index.md) / [ChX console](chx_console.md) / [プラグイン](../index.md) / [AI Agent](../ai-agent.md)
- [選択式の文法](../../selection.md) / [PyMOL セッションの読み込み](../../pymol-session.md)
- [下部パネル](../../../ui/bottom-panels/index.md)

---

*確認対象: CueMol3 3.0.9.585*
