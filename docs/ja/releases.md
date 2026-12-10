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
- ChX console の `surface cap true` / `surface cap false` でも切り替えられます。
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
  `surface undust` も、メッシュに使うことができます。測り方は大きさ (*Size* / *Largest N by size*) だけです。
  → [contour](reference/renderers/contour.md#contour)

### 名前の引用符と Console

- **シーン・Object・Renderer の名前に引用符 (`"`) やバックスラッシュを含めても、正しく扱われるようになりました。**
  Console からもそのような名前を指定できます。名前に制御文字は使えません。
- native モードでは、引用符の中で `\"` / `\'` / `\\` がエスケープになりました
  (例: `rename 1CRN, "it\'s \"B\""`)。それ以外の `\` は書いたとおりに読まれるので、Windows のパスは今までどおり
  書けます。→ [Console](reference/plugins/console/index.md#複数の対象とワイルドカード)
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
  またいで働き、`zoom` / `center` / `orient` は選択の当たるすべての Object に合わせます。
  → [PyM console](reference/plugins/console/pymconsole.md)

### ラベルの縁取り・影・背景

- **名前ラベルと計測のラベルに、縁取り (Outline)・影 (Shadow)・背景の箱 (Background) を付けることができるように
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
- AI Agent のモデルの一覧に、各プロバイダのほかの新しいモデルも並ぶようになりました。既定のモデルは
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
  `remove_traj_block` / `move_traj_block` で行います。どれも **MD Tools** プラグインを有効にすると使えます。
- 普通の分子にファイルを足すと、分子はトラジェクトリになり、元の座標が最初のフレームとして残ります。
  フレームの間引き (`nevery`) と、一部の原子だけの読み込み (`loadSel`) も指定できます。
- 同じ操作を [MCP Server](reference/plugins/mcp-server.md) のクライアントと AI Agent からも行うことができます。
- PyM console で `load_traj` を使えるようになりました。`load` にトラジェクトリのファイルを渡すと、
  対応する分子に付けます。
- **File &gt; Open MD Trajectory...**・ファイルのドロップ・Trajectory パネルでのブロックの編集が、
  History に同じコマンドとして記録されるようになりました。
  → [Console のコマンド一覧](reference/plugins/console/commands.md#md-トラジェクトリ) /
  [Trajectory パネル](ui/bottom-panels/trajectory.md) / [操作の記録と再生](reference/actions.md)

### Console の履歴の検索

- **Console のパネルと tritium_cli で、++ctrl+r++ で入力の履歴を検索することができるようになりました**
  (zsh と同じ操作です)。文字を打つと絞り込み、もう一度 ++ctrl+r++ を押すとさらに前の行へ移り、
  ++enter++ で実行します。++esc++ か ++ctrl+g++ で取り消します。どのモードでも使えます。
  → [Console](reference/plugins/console/index.md#入力と補完)

### 分子ビュー (Fast GI)

- **Fast GI で、分子表面と密度マップの等値面も陰影と影を落とすようになりました。** 表面だけの
  シーンでも陰影が付きます。→ [Scene](reference/scene.md#fast-gi)

!!! warning "以前のバージョンから変わる点"
    - **Windows / Linux では、Console の入力欄で ++ctrl+r++ を押すと、シーンの読み込み直し
      (Reload Scene) ではなく履歴の検索になります。** 入力欄の外では今までどおり Reload Scene です。

## 3.0.6.577 (2026-11-25)

### 分子の色を選ぶ

- **Coloring の種類の Paint coloring で、分子の主色をパレットの色から選ぶことができるようになりました。**
  Okabe-Ito・Paul Tol (Tol bright / vibrant / muted / light)・ColorBrewer (Brewer Set2 / Dark2)・
  Tableau 10 の各テーマの色が、名前と色見本付きで並びます。選んだ色で helix と sheet を塗り、
  核酸は色相を少しずらした色、コイルなどは白っぽくした色で塗ります。→ [Coloring](reference/coloring.md#paint)
- CueMol2 と CueMol1 の既定の配色 (**CueMol2 default** / **CueMol1 (woody)**) も、同じメニューから
  選ぶことができます。単色の配色 (Red など) は色相の順に並ぶようになりました。
- 分子の色に従う **Molecule color** は、Coloring の種類の先頭の項目になりました。
  Renderer の右クリックメニューの **Coloring** にも同じ項目が並びます。
- Paint の **Default** の項目は無くなりました。読み込んだ分子には、これまでどおり分子ごとの色が
  自動で付きます。
- Console の `set_renderer_coloring` で `paintColor` (`okabeito_3` などのテーマの色、または
  `cuemol2` / `cuemol1`) を指定できるようになりました。テーマとその色の一覧は
  `list_coloring_styles` で得ることができます。

### 分子ビューと分子表面

- **Fast GI の既定の明るさが上がりました。** GTAO とアンビエントオクルージョンなしの明るさは
  変わりません。→ [Scene](reference/scene.md#ambient-occlusion)
- dsurface の **Algorithm** の既定が **MeshMS (analytic SES)** になりました。Surface type が
  Solvent excluded 以外のときなど MeshMS を使えない場合は、これまでどおり距離場に切り替えて作ります。
  → [dsurface](reference/renderers/dsurface.md#algorithm)

### cuetty (コマンドラインでのレンダリング)

- **Linux 用のポータブル版 (`cuetty-3.0.6.577-linux-x64.tar.gz`) を配布するようになりました。**
  展開するだけで、GPU やディスプレイの無いクラスタの計算ノードで使うことができます。
- **シーンのアニメーションを、動画のフレーム (連番の PNG) として書き出すことができるようになりました**
  (`--movie`)。フレームを複数のジョブに分けて描くこと (`--frames` / `--shard`) や、中断したジョブの
  続きから描くこと (`--skip-existing`) もできます。
- スレッドの数を `--threads` で指定できるようになりました。指定しない場合は、Slurm の割り当て
  (`SLURM_CPUS_PER_TASK`) か `OMP_NUM_THREADS` に従います。
  → [コマンドラインでのレンダリング (cuetty)](reference/cuetty.md)

!!! warning "以前のバージョンから変わる点"
    - **Algorithm を設定せずに保存したシーンの dsurface は、MeshMS (analytic SES) で開きます。**
      以前と同じ作り方にするには、Algorithm を **Distance field** にしてください。
    - **cuetty は、データを読み込みきれないシーン (参照先のファイルが無い、埋め込んだデータが
      読めないなど) をエラーで終了するようになりました。** 以前は欠けたまま描画していました。

## 3.0.5.576 (2026-11-24)

### 分子ビューの陰影 (Fast GI)

- **アンビエントオクルージョンに新しい方式 Fast GI が加わり、既定になりました。** 分子表面・CPK・
  cartoon の凹みやサブユニットの間がはっきり暗くなり、奥行き感が強く出ます。Scene のプロパティの
  **Ambient occlusion &gt; Method** で、以前からの GTAO と切り替えることができます。
  → [Scene](reference/scene.md#ambient-occlusion)
- Fast GI では、照り返しの強さ (**Indirect light**) と大きな凹みの陰影の強さ (**Baked occlusion**) を
  調整できます。
- Scene のプロパティに **Lighting &gt; Brightness** が加わりました。陰影の付き方を保ったまま、
  シーン全体の明るさを変えることができます。→ [Scene](reference/scene.md#lighting)
- 新しいシーンは、アンチエイリアシングが **High**、アンビエントオクルージョンが**有効**
  (Preset は **Medium**) で作られるようになりました。New Tab ダイアログで保存した既定はそのまま使われます。

### マテリアル

- **Renderer のマテリアル (質感) が分子ビューにも反映されるようになりました。** 以前は
  レンダリングウィンドウで書き出す画像にだけ反映されていました。レンダリングウィンドウの見え方も、
  分子ビューに合わせて調整されています。→ [マテリアル](reference/renderers/material.md)
- 釉薬のかかった陶器のような **`ceramic`**、磨いたプラスチックの **`plastic`**、つや消しの
  **`matte_plastic`** が加わりました。既定 (`default`) は `matte_plastic` と同じ、つや消しの
  プラスチックになりました。
- 金属 (`diff_metal` / `spec_metal`) は空のグラデーションを映し、ハイライトに地の色が付くように
  なりました。`toon1` / `toon2` は、アンビエントオクルージョンが無効のとき POV-Ray に近い平らな
  階調になります。

### 半透明の Renderer

- **半透明の Renderer が、分子ビューでもレンダリングウィンドウと同じ方式で重なるようになりました。**
  1 つの Renderer の中ではいちばん手前の面だけが見え、半透明の Renderer どうしが重なっても
  描く順番によらず同じ色になります。**Label on top** のラベルは上に表示されたままです。
- 半透明の表面で分子を包んでも、Fast GI で中の構造が暗くならなくなりました。
  → [半透明の Renderer の重なり方](reference/renderers/common.md#半透明の-renderer-の重なり方)

### 密度マップ

- **Density map パネルの Level が、マップの密度のヒストグラムになりました。** ヒストグラム上の
  マーカーをドラッグするかクリックしてレベルを決めます (++shift++ で細かく、++esc++ で取り消し)。
  値を入力欄に打ち込むこともできます。→ [サイドパネル](ui/side-panels.md#density-map-パネル)

### 動画

- **H.264 / H.265 の動画を、画質の段階 (Quality: High / Standard / Small file) で
  エンコードするようになりました。** 以前の既定の 1024 kbps では、細い線や輪郭がブロック状に
  崩れていました。一定のビットレートで指定する場合は **Rate control** で Bit rate を選びます
  (既定 10240 kbps)。→ [レンダリングウィンドウ](ui/rendering-window.md#動画-movie-モード)

!!! warning "以前のバージョンから変わる点"
    - **新しいシーンの見た目が変わります。** アンビエントオクルージョン (Fast GI) が有効になり、
      既定のマテリアルにも弱いハイライトが付きます。以前のように陰影なしで始めたいときは、
      New Tab ダイアログでアンビエントオクルージョンを無効にしてください。
    - **3.0.3.565 以前に保存したシーンは、GTAO と当時の設定で開きます。** 保存し直しても
      同じ見た目のままです。Fast GI にするには、Scene のプロパティで **Method** を切り替えてください。
    - **マテリアルを指定していない Renderer も、レンダリングウィンドウでの見え方が変わります。**
      既定のマテリアルが、つや消しのプラスチックになったためです。

---

3.0.3.565 以前のリリースは[過去のリリース](releases-archive.md)にまとめてあります。

## 関連項目

- [過去のリリース](releases-archive.md) — 3.0.3.565 以前の更新履歴
- [CueMol2 からの変更点](changes/index.md) — CueMol2 と CueMol3 の違い
- [開発状況と未実装機能](changes/status.md) — 現時点で残っている制限
- [ダウンロード](install/index.md#ダウンロード) — 配布物の入手方法

---

*確認対象: CueMol3 3.0.9.585*
