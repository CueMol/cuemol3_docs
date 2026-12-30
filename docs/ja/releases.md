# 更新履歴

リリースごとの主な変更点です。お使いのバージョンは **Help &gt; About CueMol3** で確認できます。

!!! info "詳細は GitHub のリリースノートにあります"
    このページは、ふだん使ううえで知っておくとよい点だけをまとめたものです。
    修正の一件一件や内部の変更まで含む完全な記録は
    [GitHub の Releases](https://github.com/CueMol/cuemol3/releases) にあります。

    CueMol3 と CueMol2 は同じリリースで一緒に配布されるため、リリースノートには
    CueMol2 (UXP 版) の変更も含まれています。

このページには直近の 5 リリースを載せています。それより前は
[過去のリリース](releases-archive.md)を参照してください。

## 3.0.11.592 (2026-12-29)

### Renderer ごとの切断面 (Cut by slab plane)

- **Renderer を 1 つだけ、平面で切ることができるようになりました。** 分子表面を切って中の cartoon や
  リガンドを見せる、といった図を作ることができます。切断したい位置にスラブを合わせてから
  **Tools &gt; Cut by slab plane...** (以前の **Mol surface cutter...**) を開き、**Clip renderer** を選びます。
- Object は書き換えないので、**Remove clip** で切断面をいつでも外すことができます。切り口にはふたが付き、
  切断面とふたはレンダリングウィンドウの画像にも同じように反映されます。
- 分子表面そのものを切断する以前の機能は、同じダイアログの **Cut surface** です。
  → [スラブ面での切断](reference/tools/surface-cutter.md)

### 密度マップのぼかしとシャープ化

- **密度マップをぼかしたり、細部を強調したりすることができるようになりました。** Density map パネルの
  **Filter** で **B-factor** をドラッグすると、表示がその場で変わります。正の値でぼかし、負の値で強調します。
  元のデータは残るので、いつでも元に戻すことができます。
- cryo-EM マップの細部を強調するときは、**Res. limit** に分解能を入力してください。
- Console の `set_map_filter`、ChX console の `volume gaussian` / `volume sharpen` でも設定できます。
  → [ぼかしとシャープ化](reference/objects/densitymap.md#ぼかしとシャープ化-filter)

### 密度マップのレベルの単位

- **Density map パネルの Level の単位を、入力欄の右のメニューで選ぶようになりました。** 結晶学的マップは
  σ と絶対値、cryo-EM マップは上位 %・絶対値・σ・kDa (囲む体積にあたるタンパク質の質量) です。
  ヒストグラムの両端の値も、選んだ単位で表示されます。
  → [レベルの単位](reference/objects/densitymap.md#レベルの単位)

### 修飾残基

- **SEP / TPO / PTR (リン酸化) などの修飾アミノ酸と修飾ヌクレオチドを、タンパク質・核酸の残基として
  扱うようになりました。** ribbon や cartoon が途切れずに描かれ、Sequence パネルにも 1 文字表記で表示されます。
  → [修飾残基の一覧](reference/topology.md#辞書にある修飾残基)

### コマンドの実行中の編集とファイルの読み込み

- **Console のコマンド・MCP の呼び出し・AI Agent の指示を実行している間は、そのシーンを GUI で編集できなく
  なりました。** 以前は、実行中の編集がコマンドの Undo に巻き込まれていました。視点の操作と、ほかのシーンの
  編集は実行中も可能です。
- MOL2 ファイルを読み込めない不具合を修正しました。

!!! warning "以前のバージョンから変わる点"
    - **密度マップ (6400 万格子点以下) を埋め込んだシーンファイルは、以前のバージョンでは開くことができません。**
      埋め込んだマップの大きさも約 4 倍になります。→ [シーンの保存](reference/save-scene.md)
    - **直交でない単位胞では、MTZ や mmCIF の構造因子から計算したマップの絶対値が変わります。** σ で指定した
      レベルの表示は変わりません。絶対値で指定したレベルと、マップの値による着色は調整が必要です。
    - スクリプトで、存在しないプロパティの読み書きや、読み取り専用のプロパティへの書き込みがエラーになりました。

## 3.0.10.586 (2026-12-20)

### 視点の移動のアニメーション

- **カメラの適用や Focus / Center で、視点が滑らかに移るようになりました。** 対象は、Camera パネルでの
  カメラの適用とカメラファイルの読み込み、シーンツリーの **Focus**、Selection パネルの **Center**、
  Mol Struct パネルの **Center** / **Zoom**、分子ビューの右クリックメニューの **Center**、
  Sequence パネルで残基を中心に移す操作です。
- 移動の長さは **Settings &gt; Input &gt; Mouse &amp; Navigation** の **View Transition Length** で
  変更できます (既定は 500 ms)。0 にすると、以前のようにすぐ切り替わります。
- 移動の途中で分子ビューをマウスで操作すると、アニメーションはその場で終わります。Console のコマンドや
  View パネルでの操作では、これまでどおりすぐに切り替わります。
  → [視点の移動のアニメーション](ui/mouse-input.md#視点の移動のアニメーション)

### スラブ

- **スラブを、カメラの距離によらず広げることができるようになりました。** 以前は距離の 2 倍
  (既定の距離 200 Å では 400 Å) までで、大きな cryo-EM の複合体のように奥行きのある構造は、
  全体をスラブに入れることができませんでした。上限は 10000 Å です。
- Focus などで視点を合わせるとき、対象の奥行きが距離の 2 倍を超える場合は、全体がカメラの前に
  収まるように距離が広がります。
- View パネルの **Zoom** と **Slab** は、数値を右へドラッグすると小さくなるようになりました
  (CueMol2 のダイヤルと同じ向きです)。上下の矢印ボタンの向き (増減方向) は変わりません。
  → [View パネル](ui/side-panels.md#view-パネル)

### 主鎖のつながりの判定 (Link mode)

- **ribbon / cartoon / tube / spline / trace / tracestick に Link mode が加わりました。** *CA link* を選ぶと、
  Cα の前後の結合が伸びているところでも主鎖を切って描き、Cα 原子だけのモデルを 1 本の鎖として
  描きます。既定は *C-N link* で、既存のシーンの表示は変わりません。
- disorder の点線は、対象の Renderer の Link mode に従います。*CA link* のときは、対象が描かない
  短い断片の残基を通る 1 本の点線になります。
  → [Link mode](reference/renderers/common.md#主鎖のつながりの判定-link-mode)

### インスペクタの Clip cap

- **スラブの断面のふたの塗り方 (Clip cap) の行が、Basic settings の末尾 (Opacity の次) に移りました。**
  以前は Renderer ごとの固有のセクションにありました。
- **Cap color** は **Clip cap color** に、**Cap grid** は **Clip cap grid** に名前が変わりました。
  マップの等値面の **Cap mode** (表示範囲の境界で切れる箇所を閉じるかどうか) は **Seal boundary** に
  なりました。→ [Slab caps](reference/renderers/common.md#スラブの断面のふた-slab-caps)

### 辞書に無い残基の結合

- リガンドなど、結合の辞書に無い残基の結合を決める距離の上限を、`~/.cuemol/toppar/` に置いたファイルで
  変更できるようになりました。→ [残基の辞書](reference/topology.md#辞書に無い残基の結合の距離)

## 3.0.9.585 (2026-12-10)

### スラブの断面のふた (Slab caps)

- **スラブの手前の面で分子が切れたところを、平らなふたで閉じることができるようになりました。**
  中が空洞に見えず、立体の断面のように見えます。Explorer の View パネルの **Slab caps** で切り替えます
  (既定は OFF なので、既存のシーンの見え方は変わりません)。
- 分子表面・マップの等値面 (dsurface / molsurf / isosurf)、球と棒 (cpk / ballstick / tracestick)、
  チューブ・リボン・cartoon・核酸 (tube / ribbon / cartoon / nucl) にふたが付きます。レンダリングウィンドウ
  (Umbreon) の画像にも、分子ビューと同じふたが付きます。
- ふたの塗り方は Renderer ごとにインスペクタの **Clip cap** / **Cap color** で選びます。表面は 1 色か
  表面と同じ塗り方、球と棒は原子の色か 1 色、チューブなどは 1 色 (既定は白) です。
- ChX console の `surface cap true` / `surface cap false` でも切り替えることができます。
  → [Slab caps](reference/renderers/common.md#スラブの断面のふた-slab-caps)

### アップデートの確認

- **起動したままにしている間も、新しいリリースを確認するようになりました。** 前回の確認から 1 日たったときと、
  **Settings &gt; General &gt; Updates** を開いたときに確認します。設定の名前は
  **Check for Updates Automatically** になりました。
- ダウンロード済みでまだインストールしていない版があるときに、さらに新しいリリースが見つかると、
  新しい方に置き換わります。
- アプリの中から更新できないときや、更新が完了しなかったときは、理由とログファイルの場所が表示され、
  **Show Log** でログファイルを開くことができます。問題を報告するときに添付してください。
  → [アップデート](install/update.md)

### 密度マップのメッシュの小さな破片 (dust)

- **メッシュ (contour) でも、本体から離れた小さな破片を隠すことができるようになりました。** インスペクタの
  **Hide dust** と、Density map パネルの **Dust** の行で操作します。ChX console の `surface dust` /
  `surface undust` も、メッシュに使用することができます。破片を隠す基準は大きさ (*Size* / *Largest N by size*) だけです。
  → [contour](reference/renderers/contour.md#contour)

### 名前の引用符と Console

- **シーン・Object・Renderer の名前に引用符 (`"`) やバックスラッシュを含めても、正しく扱われるようになりました。**
  Console からもそのような名前を指定できます。名前に制御文字は使用できません。
- native モードでは、引用符の中で `\"` / `\'` / `\\` がエスケープ文字として扱われるようになりました
  (例: `rename 1CRN, "it\'s \"B\""`)。それ以外の `\` は書いたとおりに読まれるので、Windows のパスは今までどおり
  書くことができます。→ [Console](reference/plugins/console/index.md#複数の対象とワイルドカード)
- PyM console では、空白や引用符を含む名前を、PyMOL が読み込み時に付ける名前 (`lig "A"` は `lig_A`) で
  指定できます。`get_names` と ++tab++ 補完もこの名前を返します。
  → [PyM console](reference/plugins/console/pymconsole.md#object-名と名前付き選択)

## 3.0.8.583 (2026-12-02)

### PyMOL セッション (.pse)

- **PyMOL のセッションが、PyMOL での見た目にずっと近い形で開くようになりました。** 視点・背景・原子ごとの色・
  sticks / lines / cartoon / ribbon / surface / dots などの表示・計測・ラベル・名前付き選択・結合次数を
  引き継ぎます。核酸の cartoon も PyMOL と同じ梯子で描きます。
- **セッションに保存されたマップも読み込みます** (元のマップのファイルは要りません)。PyMOL のメッシュと表面は、
  contour と isosurf の Renderer になり、レベル・色・範囲・切り出しを引き継ぎます。
- 引き継げなかったもの (読み込まない Object の種類、ほかの状態、カラーランプ、原子ごとの設定など) は、
  読み込みの後に一覧で知らされます。
  → [PyMOL セッションの読み込み](reference/pymol-session.md)

### PyM console

- **`.pml` スクリプトが、PyM console に無い PyMOL のコマンドや設定の行で止まらなくなりました。**
  警告を出してその行を飛ばし、次の行へ進みます。綴りの誤りと Python の文は、今までどおりエラーになります。
- **色を原子ごとに持つようになりました。** どの表示も同じ色で描かれ、`spectrum` の後に一部へ `color` すると、
  その部分だけが変わります。`cartoon_color` などの表示ごとの色も使うことができます。
- `create` / `extract` / `remove` / `symexp` / `split_states` (`load` / `fetch` の `multiplex=1`) / `scene` /
  `pseudoatom` / `cealign` / `set_bond` / `cartoon tube` / `show dots` / `util.cba*` / `preset.pretty` などの
  コマンドと、多くの設定を使えるようになりました。
- 選択式で、スラッシュ記法 (`A/25/CA`)、値の `*`、`neighbor` / `bound_to` / `extend` / `byobject` /
  `organic` / `metals` / `rep`、`<=` / `>=` / `!=` などを使えるようになりました。選択と計測は Object を
  またいで働き、`zoom` / `center` / `orient` は選択に一致する原子を含むすべての Object に合わせます。
  → [PyM console](reference/plugins/console/pymconsole.md)

### ラベルの縁取り・影・背景

- **名前ラベルと計測のラベルに、縁取り (Outline)・影 (Shadow)・背景の枠 (Background) を付けることができるように
  なりました** (インスペクタのセクション)。どれも既定では OFF なので、既存のシーンの見え方は変わりません。
- ラベルの色付きの絵文字が、本来の色で表示されるようになりました (例: `Lys42 🔥`)。
- 名前ラベルの **Format** の既定値が、ラベルの既定の文字そのもの (`{chain} {resn}{resi} {name}{altsfx}`) に
  なり、書き換えて使うことができます。
  → [namelabel](reference/renderers/namelabel.md#outline--shadow--background)

### 密度マップの小さな破片 (dust)

- **密度マップの等値面で、本体から離れた小さな破片を隠すことができるようになりました。** isosurf の
  インスペクタの **Hide dust** と、Density map パネルの **Dust** の行 (ドラッグで調整) で操作します。
  → [isosurf](reference/renderers/isosurf.md#isosurf)
- ChX console の `surface dust` (例: `surf dust #1 size 20`) / `surface undust` でも操作できます。

### AI Agent と MCP Server

- **AI Agent が、MCP Server のクライアントと同じ操作をすべて使えるようになりました** (約 70 の操作が増えました)。
  シーンのタブの作成・切り替え・閉じる、`.qsc` を開く、シーンの保存ができます。ファイルは、指示の文に書いた
  パス (例:「~/work/fig1 に保存して」) に保存されます。
- AI Agent のモデルの一覧に、各プロバイダのその他の新しいモデルも並ぶようになりました。既定のモデルは
  `openai:gpt-6.2-sol` です。
  → [AI Agent](reference/plugins/ai-agent.md)
- **MCP Server のクライアントの登録が簡単になりました。** ステータスバーの MCP の **Connect a client...** で開く
  ダイアログに、実際のトークンを入れたコマンドや設定が表示され、**Copy command** / **Copy settings** で
  そのままコピーできます。トークンの作り直しは **Settings &gt; Plugins &gt; MCP Server** の **New token...** です。
  → [MCP Server](reference/plugins/mcp-server.md#クライアントの登録)

!!! warning "以前のバージョンから変わる点"
    - **PyM console の `distance` は、2 つの選択の原子のすべての組を測るようになりました** (PyMOL と同じ)。
      重心どうしの 1 本を測るには `mode=4` を付けます。
    - **PyM console の `turn` は、PyMOL と同じくカメラを回すようになり、回る向きが逆になりました。**

## 3.0.7.578 (2026-11-28)

### MD トラジェクトリをコマンドで扱う

- **Console の native モードで、MD トラジェクトリを開いたり、ファイルを足したりすることができるようになりました。**
  `load_trajectory` でトポロジーとトラジェクトリのファイルを開き、`add_traj_block` で開いている分子や
  トラジェクトリにファイルを足します。ブロックの一覧・削除・並べ替えは `list_traj_blocks` /
  `remove_traj_block` / `move_traj_block` で行います。どれも **MD Tools** プラグインを有効にすると使用できます。
- 普通の分子にトラジェクトリや座標のファイルを足すと、分子はトラジェクトリになり、元の座標が最初のフレームとして残ります。
  フレームの間引き (`nevery`) と、一部の原子だけの読み込み (`loadSel`) も指定できます。
- 同じ操作を [MCP Server](reference/plugins/mcp-server.md) のクライアントと AI Agent からも行うことができます。
- PyM console で `load_traj` を使えるようになりました。`load` にトラジェクトリのファイルを渡すと、
  対応する分子に追加します。
- **File &gt; Open MD Trajectory...**・ファイルのドロップ・Trajectory パネルでのブロックの編集が、
  History に同じコマンドとして記録されるようになりました。
  → [Console のコマンド一覧](reference/plugins/console/commands.md#md-トラジェクトリ) /
  [Trajectory パネル](ui/bottom-panels/trajectory.md) / [操作の記録と再生](reference/actions.md)

### Console の履歴の検索

- **Console のパネルと tritium_cli で、++ctrl+r++ で入力の履歴を検索することができるようになりました**
  (zsh と同じ操作です)。文字を打つと絞り込み、もう一度 ++ctrl+r++ を押すとさらに前の行へ移り、
  ++enter++ で実行します。++esc++ か ++ctrl+g++ で検索を取り消します。どのモードでも使用できます。
  → [Console](reference/plugins/console/index.md#入力と補完)

### 分子ビュー (Fast GI)

- **Fast GI で、分子表面と密度マップの等値面にも陰影が付き、影を落とすようになりました。** 表面だけの
  シーンでも陰影が付きます。→ [Scene](reference/scene.md#fast-gi)

!!! warning "以前のバージョンから変わる点"
    - **Windows / Linux では、Console の入力欄で ++ctrl+r++ を押すと、シーンの読み込み直し
      (Reload Scene) ではなく履歴の検索になります。** 入力欄の外では今までどおり Reload Scene です。

---

3.0.6.577 以前のリリースは[過去のリリース](releases-archive.md)にまとめてあります。

## 関連項目

- [過去のリリース](releases-archive.md) — 3.0.6.577 以前の更新履歴
- [CueMol2 からの変更点](changes/index.md) — CueMol2 と CueMol3 の違い
- [開発状況と未実装機能](changes/status.md) — 現時点で残っている制限
- [ダウンロード](install/index.md#ダウンロード) — 配布物の入手方法

---

*確認対象: CueMol3 3.0.11.592*
