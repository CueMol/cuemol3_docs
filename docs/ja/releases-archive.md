# 過去のリリース

[更新履歴](releases.md)から移した、古いリリースの記録です。
直近のリリースは[更新履歴](releases.md)にあります。

!!! info "完全な記録は GitHub にあります"
    このページも更新履歴と同じく、ふだん使ううえで知っておくとよい点だけをまとめたものです。
    修正の一件一件や内部の変更まで含む完全な記録は
    [GitHub の Releases](https://github.com/CueMol/cuemol3/releases) にあります。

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

## 3.0.3.565 (2026-11-18)

### シーンの見た目 (CueMol3 / Legacy mode)

- **シーンごとに、CueMol3 の見た目と CueMol2 の見た目 (Legacy mode) を持つようになりました。**
  CueMol2 で作ったシーンファイルは、CueMol2 で表示したときと同じ見た目 (ribbon と nucl の形、
  既定の色) で開きます。新しいシーンは CueMol3 の見た目で作られます。
- 開いているシーンは、Scene のプロパティの **Compatibility &gt; Legacy mode (CueMol2 look)** で
  切り替えることができます (1 回の Undo で戻すことができます)。既にある Renderer の形もすぐに変わり、以後に
  読み込む分子の色も見た目に従います。→ [Scene](reference/scene.md#compatibility)
- New Tab ダイアログと **Settings &gt; Display &gt; Compatibility** で、新しいシーンを Legacy mode で
  作るように設定できます。→ [設定項目](reference/settings.md#compatibility)
- シーンの保存オプションの **Compatibility** に **Ver 3.0 or later** (既定) が加わりました。
  → [シーンの保存](reference/save-scene.md#互換性-compatibility)

### カメラ

- **カメラをインスペクタに表示できるようになりました。** Camera パネルの **Property** ボタンか、
  右クリックメニューの **Properties...** で開き、名前・読み込み元・保存した視点・表示フラグを
  確認できます。行のダブルクリックは今までどおり適用です。
- **表示フラグはインスペクタの Visibility で編集するようになりました** (専用のダイアログは
  無くなりました)。1 回の変更が 1 回の Undo になり、**Capture** でシーンの現在の表示状態を
  記録できます。→ [カメラ](reference/camera.md#表示フラグ)
- **`__current` カメラは、どのシーンにも作成時からあるようになりました。** 現在の視点を表し、
  削除・名前の変更・上書き・適用はできません。Undo の対象ではなく、**Save current view...** で
  シーンが変更ありになることも無くなりました。→ [カメラ](reference/camera.md#__current)

### 画面と操作

- **時間のかかる処理 (シーンの保存・読み込み、ファイルの読み込み、分子表面の生成、書き出し、
  MD トラジェクトリの読み込み) の間、処理の名前と経過秒数が表示されるようになりました。**
  ステータスバーには「Busy」の代わりに同じ内容が表示され、5 秒以上かかった処理はかかった時間が残ります。
  → [画面構成](ui/index.md#時間のかかる処理)
- Animation パネルで帯をドラッグすると、長さと開始・終了の時刻が表示され、端が目盛りの 1/10 に
  揃うようになりました (++alt++ / ++option++ で自由に動かせます)。
  → [Animation パネル](ui/bottom-panels/animation.md#要素を編集する)
- ツールバーの **Save As** ボタンは **Save File As** になりました。

!!! warning "以前のバージョンから変わる点"
    - **3.0.2.560 以前の CueMol3 で保存したシーンは、Legacy mode (CueMol2 の見た目) で開きます。**
      CueMol3 の見た目に戻すには、Scene のプロパティで **Legacy mode** を OFF にしてください。
    - **Ver 3.0 or later で保存したシーンファイルは、3.0.3.565 より前の CueMol2 では開くことができません。**
      古い CueMol2 で開く必要があるときは、保存オプションで **Ver 2.3 or later** を選んでください。
      また、このシーンを CueMol2 で保存し直すと、Ver 3.0 の形式のまま保存されることがあります。

## 3.0.2.560 (2026-11-14)

### アニメーション

- **アニメーションの要素に Rock が追加されました。** 視点を振動させるアニメーションです。
  **Pattern** で Rock (1 軸の往復) / Nutate (視線が円を描く) / Wobble (8 の字) を選択し、振れ幅・回数・
  位相・振れ幅の時間変化 (Grow / Shrink) 等を設定することが可能です。
  → [RockSpin](reference/animation/rockspin.md)
- **Animation パネルで、要素を Cut / Copy / Paste できるようになりました** (**Edit** メニューと
  ++cmd+x++ / ++cmd+c++ / ++cmd+v++)。貼り付けた要素は、選んでいる要素の直後に
  挿入されます (長さはコピー元と同じです)。別のシーンへの貼り付けも可能です。→ [Animation パネル](ui/bottom-panels/animation.md)
- **Simple spin の Rotation angle に範囲が無くなりました。** 負の値で逆向きに回り、360° で 1 周します。

### Console からの視点の動き

- **ChX console の `turn` に `frames` を付けると、その回転をアニメーションの要素として追加し、
  1 回再生するようになりました。** `roll` / `rock` / `wobble` は `stop` までループで再生します
  (`stop` でループの設定は元に戻ります)。
- **PyM console の `movie.add_roll` / `movie.add_rock` / `movie.add_nutate` / `movie.roll` /
  `movie.rock` / `movie.nutate` / `movie.tdroll` が、アニメーションに要素を追加するようになりました**
  (`mplay` で再生します)。`rock` で揺れを開始・停止できます。
- 速さや位相は ChimeraX / PyMOL とおおよそ合わせてあるだけで、同じではありません。
  → [ChX console](reference/plugins/console/chx_console.md) /
  [PyM console](reference/plugins/console/pymconsole.md)

### Styles ビュー

- **アクティビティバーに Styles ビューが加わりました。** シーンから見えるスタイルセットを名前を探す順に
  並べ、選んだスタイルセットの名前付きの色 (**Colors**) と名前付き選択 (**Selections**) をその場で
  編集できます。スタイルセットはシーンツリーに表示されなくなりました。
  → [サイドパネル](ui/side-panels.md#styles)

### MD トラジェクトリ (MD Tools)

- **トラジェクトリのファイル (`.xtc` / `.dcd` / `.trr` / `.nc`) をドロップすると、開いている分子に
  付けられるようになりました。** 原子数の合う分子から付け先を選ぶと、その分子はトラジェクトリになり、
  元の座標が最初のフレームになります。
- **トポロジーだけのファイル (prmtop / PSF) を、座標の無い分子として開けるようになりました。**
  座標 (AMBER の restart、NAMD の `.coor`) やトラジェクトリは、あとからドロップして付けます。
  **File &gt; Open MD Trajectory...** でもトポロジーに prmtop / PSF を選択できます。
  → [Trajectory パネル](ui/bottom-panels/trajectory.md)

### 画面と操作

- **Get PDB で、リガンドを CCD コードで取得できるようになりました** (**CCD (ligand)**、RCSB の理想座標)。
  ChX console では `open ccd:ATP` で取得できます。→ [PDB からの取得](reference/get-pdb.md#ccd-ligand)
- nucl の **Base type** に、塩基を表示せずチューブだけを残す **None** が加わりました。
  → [nucl](reference/renderers/nucl.md)
- **履歴が 20 ステップを超えると、GUI で同じ値を続けて編集したステップが 1 つにまとめられるように
  なりました** (History パネルでは `×N` と表示されます)。
  → [操作の記録と再生](reference/actions.md#history-パネル)
- ChX console で、`alphafold` / `pae` などの AlphaFold のパレットを使えるようになりました。

!!! warning "以前のバージョンから変わる点"
    - **NAMD の `.coor` を PSF と一緒に開いたシーン (`srctype="namdcoor"`) は読み込めなくなりました。**
      PSF を開き、`.coor` をドロップして付け直してください。
    - **Console の native モードの `load_namd` は `load_psf` になりました** (PSF を開き、`coordFile` で
      `.coor` を指定します)。

## 3.0.1.555 (2026-11-10)

### PDB からの取得

- **Get PDB で、取得元のデータベースを選べるようになりました** (**Database**)。PDB / EMDB に加えて、
  **AlphaFold DB** (UniProt accession で予測構造を取得) と **PubChem** (CID で化合物の 3D 配座を取得) を選択できます。
  入力すると、タンパク質名・生物種・平均の pLDDT や、化合物名・分子式・分子量が表示されます。
- **PDB のエントリの座標を、RCSB のほか PDBe / PDBj / PDB-REDO から取得できるようになりました** (**Server**)。
  電顕マップの取得元にも **PDBj** が加わりました。
- AlphaFold DB から取得した構造は、予測の信頼度 (pLDDT) の色で表示されます。PubChem の化合物は
  ball &amp; stick で表示されます。
- Console の native モードに、`fetch_entry` (上記のデータベースからの取得) と `fetch_map_url`
  (URL にある CCP4 / MRC のマップの取得) が加わりました。
  → [PDB からの取得](reference/get-pdb.md)

### B-factor の多色のグラデーション

- **Color パネルの Bfac/Occ で、複数の色を経由するグラデーションを使えるようになりました**
  (**Multi-colour gradient**)。原子の値のヒストグラムを見ながら、色の区切りを編集できます。
  編集は Undo で戻せ、シーンに保存されます。
- プリセットに、AlphaFold の pLDDT を ChimeraX と同じ色で塗る **AlphaFold pLDDT** が加わりました。
- PyM console の `spectrum b` / `spectrum q` に 3 色以上のパレット (`rainbow` など) を指定すると、
  PyMOL と同じく多色のグラデーションで塗るようになりました。
  → [Coloring](reference/coloring.md#bfacocc)

### 視点の合わせ方

- **シーンツリーの Focus で、表示しているものに合わせるようになりました。** 分子は表示中の Renderer が
  描いている原子に、密度マップは表示中の等高線に合わせます。小さなものでも、表示の幅は 15 Å より
  狭くしません。
- **読み込んだときの視点 (Center view on molecule after loading) も、Focus と同じく大きさまで合わせる
  ようになりました** (以前は中心だけを移していました)。電顕マップは、表示している等値面に合わせます。
  → [サイドパネル](ui/side-panels.md#explorer)

### ChX console

- **対応していないコマンドや書き方は、警告を出して飛ばし、スクリプトの残りを実行するようになりました**
  (ChimeraX の公式チュートリアルや図のスクリプトを最後まで流せます)。
- `open` で、`pdbe:` / `pdbj:` / `redo:` / `alphafold:` / `pubchem:` / `emdb:` などのデータベースの接頭辞、
  URL、複数の名前、`from eds` (2Fo-Fc マップ) を使えるようになりました。視点を合わせるのは、空のシーンに
  最初に開いたときだけです (ChimeraX と同じ)
- `volume` / `lighting` / `camera` / `nucleotides` / `ribbon` / `unitcell` / `dssp` / `preset` / `wait` /
  `color modify` / `color bfactor` / `color byattribute` などのコマンドと、ColorBrewer のパレットが加わりました。
- 隠した原子をもう一度表示すると、隠す前のスタイルで表示されるようになりました。
- Settings &gt; Plugins の表示名が **PyM console** / **ChX console** になりました。
  → [ChX console](reference/plugins/console/chx_console.md)

### 起動スクリプトとスタイルファイル

- **`~/.cuemol/` に置いたスクリプト (`startup.txt` / `.qax` / `.pml` / `.cxc`) を、起動のたびに
  Console で実行するようになりました。** 1 つのファイルが 1 回の Undo にまとまります。実行中は
  ステータスバーに表示が出て、そこから止められます。
- `~/.cuemol/styles/` に置いたスタイルファイル (`.xml`) を、起動時に読み取り専用のスタイルセットとして
  読み込むようになりました。
  → [ユーザーディレクトリ (~/.cuemol)](reference/dotfiles.md)

!!! warning "以前のバージョンから変わる点 (ChX console)"
    - **コマンド名の `c` は `camera` の省略になりました** (以前は `cartoon`)。`cartoon` は `car` などと
      打ってください。
    - **`color random` は拒否されるようになりました** (警告を出して飛ばします)。
    - **閉じた model の番号は、次に開いたものに再び使われるようになりました** (ChimeraX と同じ)

## 3.0.0.554 (2026-11-06)

### バージョン番号とリポジトリ

- **このリリースから、バージョン番号がアプリの名前に合わせて 3 から始まります。**
- **ソースコードと配布物のリポジトリが [CueMol/cuemol3](https://github.com/CueMol/cuemol3) に
  移りました。** 以前の `CueMol/cuemol2` のアドレスは転送されます。
- macOS の 2.4.x と Windows の 2.4.2.550 からは、**Check for Updates...** でこのリリースに
  アップデートできます。→ [アップデート](install/update.md)

### ChX console

- **ChimeraX 互換の console、ChX console が Console に加わりました** (プロンプトは `ChX>`)。`open` / `show` /
  `hide` / `cartoon` / `style` / `color` / `rainbow` / `surface` / `label` / `view` / `turn` /
  `select` / `name` / `info` / `distance` / `matchmaker` / `save` などの ChimeraX のコマンドと、
  原子の指定 (`#1/A:10-20@CA`、`@<5`、`@@bfactor>50` など) を使用できます。
- コマンドは CueMol の操作に翻訳されて実行されるので、ほかの編集と同じように History に記録され、
  Undo で戻すことができます。`open` で開いた分子は、ChimeraX の自動の表示に倣って描かれます。
  `.cxc` のスクリプトも実行できます。
  → [ChX console](reference/plugins/console/chx_console.md)

### Console のモードがプラグインに

- **PyM console と ChX console は、それぞれ同名のプラグインになりました。** どちらも既定で有効で、
  **Settings &gt; Plugins &gt; Installed** で無効にすると、そのモードがパネルの切り替えと tritium_cli から消えます。入力の履歴は引き継がれます。
  → [プラグイン](reference/plugins/index.md)

### tritium_cli

- **ファイルを渡して、起動中の CueMol3 に開けるようになりました** (`tritium_cli 1crn.pdb map.ccp4`)。
  `-i` を付けると、開いたあと対話モードに入ります。`.qax` / `.pml` / `.cxc` / `.txt` はスクリプトとして
  実行します。
- **`tritium_cli mcp` で、MCP クライアントと標準入出力でつなげるようになりました**
  (`claude mcp add cuemol -- tritium_cli mcp`)。MCP Server プラグインが無効でも、その回に限り
  MCP Server を開きます。→ [MCP Server](reference/plugins/mcp-server.md#tritium_cli-mcp-で登録する)
- **`tritium_cli skill install` で、Claude Code から tritium_cli を使うための skill を
  インストールできるようになりました。** そのほか `status` / `version` / `help <コマンド>` が加わりました。
- npm の `@cuemol/tritium-cli` も 3.0.0 になりました。
  → [tritium_cli](reference/plugins/console/cli.md)

### シーンツリーと選択

- **シーンツリーで複数の行を選んで Focus を押すと、すべてが収まるように表示するようになりました。**
  → [サイドパネル](ui/side-panels.md#explorer)
- **選択を少しずつ足していったときに、選択式が長くならないようになりました。** shift + クリックや
  矩形・投げ縄での追加、Selection Builder、Console で作った選択式は、同じ原子を選ぶ短い式に
  書き直されます。自分で打った選択式はそのままです。

!!! warning "以前のバージョンから変わる点"
    - **一度に編集できるのは 1 つのクライアントだけになりました。** tritium_cli や MCP クライアントが
      実行している間に、ほかの tritium_cli や MCP クライアントから送った操作は `CueMol is busy` で
      拒否されます。
    - **Console の `center_view` は `focus_selection` に変わりました** (`zoom` / `center` はそのまま
      使用できます)。分子の選択は変えなくなりました。
    - **tritium_cli の PyM console のプロンプトが `PyMOL <ディレクトリ> ❯` になりました**
      (以前は `pymol`)。

## 2.4.2.550 (2026-11-01)

### 既定の見た目

- **読み込んだ分子に、分子ごとに違う色が付くようになりました。** 色覚の多様性に配慮した
  パレット (Okabe-Ito) から、シーンに読み込んだ順に 1 色ずつ割り当てます。ヘリックスとシートは
  その色、核酸は色相を少しずらした色、コイルなどは白っぽくした色です。これまでは、どの分子も
  同じ 4 色で塗られていました。→ [Coloring](reference/coloring.md#paint)
- 今回の実装では色は qsc ファイル内に保存されるようになったため、もし今後 CueMol3 側の
  既定色が変更になったとしても、保存時と同じ色で開かれます。
- パレットは、スタイルファイルに `<palette id="default_paint" value="tolbright"/>` と書くと
  切り替えることができます (`tolbright` / `tolvibrant` / `tolmuted` / `tollight` / `brewerset2` /
  `brewerdark2` / `tableau10`)。GUI からは切り替えることができません。
- 既定の ribbon と nucl の表示設定が若干変更となりました。

### PDB からの取得 (Get PDB)

- **EMDB の電顕マップを取得できるようになりました。** ID 欄に EMDB ID (`EMD-11638` /
  `emd_11638`) も入力できます。電顕構造の PDB ID を入れると、2Fo-Fc / Fo-Fc の代わりに、
  そのエントリの EMDB のマップを選択できます (サイズ・格子・推奨レベルを表示、取得元は wwPDB / EBI)。
  マップは登録者の推奨レベル (無ければ上位 1 %) の等値面で表示されます。
- **入力中に、エントリのタイトル・手法・分解能・EMDB ID が表示されるようになりました。**
- **キーワードでエントリを探せるようになりました。** ID 欄に ID 以外の文字列を入れて
  ++enter++ (または **Search**) を押します。手法で絞り込み、関連度・分解能・新しい順に
  並べ替えられ、**More** で続きを読み込むことができます。行を選ぶと、その ID を入力したのと同じ状態に
  なります。検索した語も入力の履歴に残ります。
- ID 欄のラベルは **PDB or EMDB ID, or keywords** になり、取得の項目は **Coordinates** /
  **Density maps** / **Cryo-EM maps** の節に分かれました。→ [PDB からの取得](reference/get-pdb.md)

### Console と MCP

- **`fetch_emdb` で EMDB の電顕マップを取得できるようになりました** (AI Agent と MCP からも
  使用できます)。EMDB ID か、電顕構造の PDB ID を指定します。PyM console では
  `fetch EMD-3489` / `fetch 3489, type=emd` です。
- **Renderer を指定せずに読み込んだ分子が、PyMOL に近い表示で描かれるようになりました**
  (`load` / `fetch`、PyM console、MCP、AI Agent)。タンパク質は ribbon、核酸は nucl、
  炭素を含むリガンドは棒 (ballstick)、それ以外のリガンドは球 (cpk)、水は simple です。
  これまでは simple 1 つでした。**File &gt; Open File...** と **Get PDB** で開くときは従来どおりです。
- PyM console の `show` / `hide` / `as` / `color` は、これらの部分ごとに適用されます。
  PyMOL の `cartoon` は ribbon、`ribbon` は Cα の trace (tracestick) で描きます。
  → [PyM console](reference/plugins/console/pymconsole.md#対応コマンド)
- **mmCIF を読む `load_mmcif` が加わりました** → [コマンド一覧](reference/plugins/console/commands.md)

### 自動アップデート

- **Windows 版も、アプリの中でアップデートできるようになりました** (macOS と同じく
  **Check for Updates...**)。更新のたびに管理者権限の確認 (UAC) が出ます
  (`CueMol3 Updater.exe`)。新しい版が起動しなかったときは元の版に戻ります。2.4.1.547 以前の
  Windows 版からは、2.4.2.550 を一度手動でインストールしてください。
  → [アップデート](install/update.md#windows-の場合)

!!! warning "以前のバージョンから変わる点"
    - **Console の `load_pdb` / `load_ccp4` などの形式ごとのコマンドは、ファイルの中身で形式を
      判別しなくなりました。** 常にコマンド名の形式として読みます。形式がわからないファイルは
      `load` で読んでください。なお `load_pdb` に mmCIF のファイルを渡してもエラーにはなりません
      (mmCIF は `load_mmcif` で読みます)。
    - **CueMol3 と CueMol2 で、既定の ribbon と nucl の形が違うようになりました。** CueMol2 は
      以前の形のままです。CueMol3 で保存したシーンを CueMol2 で開くと CueMol2 の形で描かれ、
      その逆も同じです。

## 2.4.1.547 (2026-10-24)

### 速度

- **tube / ribbon / cartoon / 核酸 (nucl) の再生が速くなりました。** MD トラジェクトリや
  モーフィングで原子が動いたとき、形状を作り直さずにその場で書き換えるようになりました。
  Windows ではさらに大きく速くなっています。
- **大きな構造の cartoon の作成が速くなりました。** 4V6X (ヒト 80S リボソーム) では
  約 32 秒かかっていたものが約 1 秒になりました。
- **分子表面 (molsurf / dsurface) とマップの等値面の、原子による着色が速くなりました。**
- いずれも描かれる絵は以前と変わりません。

### tritium_cli

- **tritium_cli を npm から単体でインストールできるようになりました。**
  `npm install -g @cuemol/tritium-cli` でインストールします。インストール済みの CueMol3
  (または環境変数 `CUEMOL3_APP` で指定したもの) を探して起動し、見つからなければ
  ダウンロード先を表示します。CueMol3 との間のやり取りの版が食い違っていると警告が
  表示されます。npm 版は macOS でのみ確認しています。
  → [tritium_cli](reference/plugins/console/cli.md#npm-でインストールする)

!!! warning "以前のバージョンから変わる点"
    - **dsurface は、別配座 (altloc) のうち ID の無いものと `A` だけを使うようになりました**
      (molsurf と同じです)。`B` / `C` の配座しか無い残基は表面に含まれません。
    - **molsurf の色が、分子に設定した着色スキームに従うようになりました** (ほかの Renderer と
      同じです)。rainbow のように状態を持つスキームを分子に設定していると、molsurf の色が
      ほかの Renderer に合わせて変わることがあります。
    - **ballstick の環の板は、クリックとホバーの対象ではなくなりました。** 板は特定の 1 原子を
      表さないためです。
    - **形状のデータが約 2 GB を超える tube / ribbon / cartoon は描かれません。** 以前は
      CueMol3 が異常終了していました。描かれなかったことはログに表示されます。

## 2.4.0.546 (2026-10-17)

### 重ね合わせ

- **重ね合わせの既定の手法が US-align になりました。** **Tools &gt; Molecular superposition...** の
  **Method** で US-align / SSM / LSQ を選択できます。US-align はタンパク質のほか
  **RNA / DNA** も重ね合わせられます (SSM はタンパク質専用です)。SSM と LSQ は従来どおりです。
  → [Tools メニュー](menu/tools.md)
- **US-align では Pivot atom で残基の代表にする原子を選択できます。** 既定の Auto (CA / C3') は
  アミノ酸に CA、ヌクレオチドに C3' を使います。ダイアログの設定は次回に引き継がれます。
- **Console の `superpose` は `pivot` を取ります。** PyM console の `align` / `super` も
  US-align になり、RMSD とあわせて対応づけた残基の数と TM-score を表示します。
  → [PyM console](reference/plugins/console/pymconsole.md#対応コマンド)

### 操作の記録と再生 (Actions)

- **アクティビティバーに Actions ビューが加わりました。** **History** パネルには Undo の
  ステップが 1 行ずつ並び、各ステップで行われた操作を展開して見られます。
  **Go to step** でその状態まで移り、**Copy as commands** でコマンドとしてコピーし、
  **Save as qax** でファイルに保存できます。→ [操作の記録と再生](reference/actions.md)
- **Actions パネルから、プリセットと自分で保存した操作を実行できます。** 表示・図の仕上げ・
  解析・動きの 12 個のプリセットが同梱されています。History の **Save to Actions** で
  選んだステップを保存でき、**マクロ**にすると別の Object にも適用できます。
- **Undo / Redo の表示が、行った操作の内容になりました。** ツールバーの Undo / Redo の
  ドロップダウンにも、どの Renderer を作ったか、どのプロパティを変えたかが表示されます。
- **記録した操作 (qax) は Console でも再生できます。** `run file.qax` / `tritium_cli file.qax`
  で再生し、`list_actions` / `export_actions` で履歴の表示と書き出しができます。`open_log` の
  記録も qax になりました。

### Console

- **Console タブが下部パネルの先頭になりました。** ほかのタブを選ぶまで前面に表示されます。
- **複数の対象とワイルドカードを書けるようになりました。** `hide 1crn 2abc/cartoon1`、
  `set */simple1.width, 0.7`、`load *.pdb` のように、対象ごとにコマンドが実行されます。
  行全体は 1 回の Undo のままです。
  → [Console](reference/plugins/console/index.md#複数の対象とワイルドカード)
- **++tab++ の補完がメニューになりました。** 候補が出ているときにもう一度 ++tab++ を押すと、
  ++tab++ / ++shift+tab++ / 矢印キーで候補を選択できます。tritium_cli でも同じです。
- **`help` の表示が整理されました。** `help` で項目の一覧、`help <項目>` でコマンドの一覧、
  `help <コマンド>` で書式と引数の表、`help syntax` で書き方の説明が出ます。
  `props` / `get` の結果も表で表示されます。
- **`quit` で CueMol3 を終了できます。** tritium_cli では `quit` が CueMol3 と CLI を、
  `exit` が CLI だけを終了します。

### アップデート (macOS)

- **macOS (Apple Silicon) 版は、アプリの中から新しいリリースに更新できるようになりました。**
  起動時に新しいリリースを確認し、あれば通知します。アプリケーションメニューの
  **Check for Updates...** と **Settings &gt; General &gt; Updates** からも確認できます。
  新しい版が起動しなかった場合は、元の版に戻ります。→ [アップデート](install/update.md)
- **ステータスバーの右端に通知センター (ベル) ができました。** アップデートの通知が
  まとまります。
- Windows / Linux 版は、これまでどおり配布物をインストールし直してください。
  2.3.21.544 以前からは、2.4.0.546 を一度手動でインストールする必要があります。

### その他

- **アプリケーションのアイコンが新しくなりました。**
- **macOS で、起動時にキーチェーンのパスワードを聞かれなくなりました。**
- **Settings の MCP Server の Port は、++enter++ を押すかフォーカスを外したときに反映される
  ようになりました。** 範囲外の値は反映されません。
  → [MCP Server](reference/plugins/mcp-server.md)
- Electron 42.10.0 になりました。

!!! warning "以前のバージョンから変わる点"
    - **空白を含む名前は、Console で引用符が必要になりました。** `"my mol"` または `my\ mol` と
      書きます (以前は引用符なしで通っていました)。
    - **MCP クライアントは登録し直してください。** 接続のトークンの保存場所が変わり、
      トークンが作り直されます。
    - **操作の引数の名前が変わりました** (MCP / AI Agent / qax)。着色と Paint の操作は
      `rendId` の代わりに `nodeId` と `nodeType` を取り、Object を指す `molId` は `objId` に
      なりました。
    - **書き込めるスタイルセットが無いシーンで作られるスタイルセットの名前が、`style_1` から
      `default` になりました。**

## 2.3.21.544 (2026-10-10)

### Console

- **PyM console は Console になり、既定で有効になりました。** 下部パネルの Output の隣に
  **Console** タブがあります。モードは 2 つあり、ツールバーで切り替えます。
  既定の **native モード** (ツールバーの表示は **CueMol**) は CueMol 自身の操作のコマンドで、
  従来の PyMOL 互換のコマンドは **PyM console** でそのまま使用できます。→ [Console](reference/plugins/console/index.md)
- **native モードでは、GUI で行う編集の大部分をコマンドで行うことができます。** シーン (タブ) の作成と
  切り替え、視点とカメラ、Renderer とスタイル、着色と Paint、密度マップ、重ね合わせなどの
  分子の編集、レンダリング、静電ポテンシャルの計算、分子表面の切断、モーフィングなどです。
  Object は `1crn`、Renderer は `1crn/cartoon1` のように指定し、プロパティは
  `set 1crn/cartoon1.width, 2` で設定します。`help` で項目ごとの一覧が出ます。
  → [Console](reference/plugins/console/index.md#対応コマンド)
- **++tab++ 補完は、引数ごとに候補を出します。** 引数の値、まだ指定していない引数の
  `name=`、Renderer のプロパティ、ファイルのパスなどです。補完はカーソルより前の部分に働き、
  候補の一覧はプロンプトのすぐ上に表示されます。
- **PyM console に `ray` が加わりました。** ビューをレンダリングし、続く `png` でその画像を
  保存します。→ [PyM console](reference/plugins/console/pymconsole.md#対応コマンド)

### 外部からの操作

- **MCP Server プラグインが加わりました。** Claude Code・Codex・Antigravity などの AI
  クライアントから、MCP で CueMol3 を操作できます (既定は無効)。Console のコマンドと同じ
  操作をツールとして呼び出せ、1 回の呼び出しが 1 回の Undo にまとまります。
  ステータスバーの **MCP** から状態の確認とクライアントの登録 (**Set up...**) ができます。
  → [MCP Server](reference/plugins/mcp-server.md)
- **ターミナルから Console のコマンドを実行する tritium_cli が同梱されました。**
  対話モードのほか、`-c` やスクリプトのファイルで実行できます。CueMol3 が起動していなければ
  起動します。起動済みの CueMol3 に接続するには **Settings &gt; Plugins &gt; Console** の
  **Command line access** を ON にします。
  → [Console](reference/plugins/console/index.md#ターミナルから使う-tritium_cli)

### AI Agent

- **使える操作が Console と同じ定義から作られるようになりました。** 基本の操作は常に使え、
  そのほかの分野 (視点、密度マップ、分子の編集、解析など) はモデルが必要に応じて
  使い始めます。視点を回す・ズームやスラブを設定する操作が加わりました。
- **Renderer を名前なしで作ると、種類に番号を付けた名前 (`cartoon1` など) になります。**
- **相互作用の解析は、指示がない限り炭素の接触を含めません。**

### ラベル

- **原子の名前ラベルを常に手前に表示できるようになりました** (**Label on top**)。手前の形状に
  隠されなくなります。計測表示 (atomintr) のラベルにも同じ設定があります。
- **名前ラベルの揃え位置を選べるようになりました。** **Horizontal align** / **Vertical align**
  で、ラベルのどの位置を原子に合わせるかを決めます。既定は従来どおり左下です。
- **名前ラベル (`*namelabel`) の設定ページができました。** 書式・色・Label on top・
  上限数・揃え位置・オフセット・フォントを設定できます。
  → [namelabel](reference/renderers/namelabel.md)
- **面を持たない Renderer (simple / trace / spline / contour など) には、エッジラインの
  設定が表示されなくなりました** → [エッジライン](reference/renderers/edge-lines.md)

### Color パネル

- **Paint の表の操作が変わりました。** ツールバーは表の上に移り、**Add** / **Move up** /
  **Move down** / **Delete** の順に並びます。行はドラッグで並べ替えられ、
  ++delete++ / ++backspace++ で削除できます。→ [サイドパネル](ui/side-panels.md#color-パネル)
- **Coloring の種類を選ぶボタンに、現在の種類 (Paint / CPK / Rainbow など) が表示される
  ようになりました。**

!!! warning "Console プラグインを無効にしていた場合"
    - **PyM console を無効にしていても、Console は有効になります。** プラグインの識別子が
      変わったためです。使わない場合は Settings &gt; Plugins &gt; Installed で **Console** を
      無効にしてください。PyM console の入力の履歴は引き継がれます。

## 2.3.20.539 (2026-09-29)

### Renderer

- **主鎖を球と円柱で描く tracestick が追加されました。** pivot 原子 (タンパク質では Cα、
  核酸では P) を球で描き、つながった残基のあいだを円柱で結びます。[trace](reference/renderers/trace.md)
  を ballstick の形にしたもので、途切れる場所も trace と同じです。スタイルは **Default** /
  **Thick** / **Ball &amp; stick** / **Thick ball &amp; stick** の 4 つです。
  → [tracestick](reference/renderers/tracestick.md)

### PyM console

- **PyMOL のスクリプトを実行できるようになりました。** `@file.pml` または `run file.pml`
  で実行し、スクリプト全体が 1 回の Undo にまとまります。`log_open` / `log_close` で
  打ったコマンドを記録でき、記録したファイルは `@` でそのまま再実行できます。
  実行中は **Stop** で止められます。→ [PyM console](reference/plugins/console/pymconsole.md#スクリプトとログ)
- **使えるコマンドが増えました。** `save` (分子・シーン・画像)、`label`、`spectrum`、
  `set_color`、`align` / `super` / `pair_fit` (RMSD を表示)、`get_view` / `set_view`、
  `orient`、`mplay` / `mstop` / `rewind` / `frame` などです。`load` は `.qsc` / `.pse` /
  `.pml` と URL を、`fetch` は密度マップ (`type=2fofc`) と生物学的集合体 (`type=pdb1`)、
  チェーンの指定 (`1abcA`) を受け付けます。
  → [PyM console](reference/plugins/console/pymconsole.md#対応コマンド)
- **書き方が PyMOL に近づきました。** 選択式の中で Object 名が使用できます
  (`1abc and chain A`)。`show` / `hide` は引数なしや `everything`、略した表現名も
  受け付け、`quiet=1` のような PyMOL のキーワード引数も通ります。`stick_radius` などの
  PyMOL の設定は、CueMol に同じ量があるものが対応するプロパティに割り当てられます。

### AI Agent

- **Google Gemini が使えるようになりました。** モデルは `google:<モデル名>` と書き、
  API キーは **Settings &gt; Plugins &gt; AI Agent** の **Google AI API key**
  (または環境変数 `GEMINI_API_KEY`) に設定します。
  → [AI Agent](reference/plugins/ai-agent.md#モデルと-api-キーの設定)
- **パネル上端でモデルを切り替えられるようになりました。** 一覧には、API キーを
  保存したプロバイダのモデルのうち、そのキーで使えるものだけが並びます。
  → [AI Agent](reference/plugins/ai-agent.md#使い方)
- **モデルが今のビューを見られるようになりました。** 操作の結果を画像にして確かめながら
  進めます。その画像は記録のツールの行に縮小表示されます。

### ファイルを開く

- **MD トラジェクトリのファイルをドロップしたときの案内が正しくなりました。**
  `.xtc` / `.dcd` / `.trr` はフレームしか持たず単独では開くことができませんが、これまでは
  「壊れているか、対応していない形式」と表示されていました。今は **File &gt; Open MD
  Trajectory...** で開くよう案内し、MD Tools が無効のときは先に **Settings &gt; Plugins**
  で有効にするよう案内します。→ [File メニュー](menu/file.md#object-の読み込み)
- **Open File... の形式の一覧から、トラジェクトリの形式がなくなりました。**
  選んでも開けなかったためです。

## 2.3.15.530 (2026-09-18)

### プラグイン

- **機能ごとに有効・無効を切り替えられるようになりました。** **Settings &gt; Plugins &gt;
  Installed** に一覧が並び、スイッチで切り替えます。切り替えた結果は自分で触ったものだけが
  記録されるので、一度も触っていない機能はそのつど既定に従います。
  → [プラグイン](reference/plugins/index.md)
- **文章で指示するとシーンを組み立てる AI Agent パネルが追加されました** (既定は無効)。
  「1CRN を読み込んで cartoon で表示して」のように書くと、モデルが GUI と同じ操作を順に
  呼び出します。1 回の指示は 1 回の Undo で戻すことができます。OpenAI と Anthropic のどちらでも動き、
  API キーは OS の安全な保管領域に保存されます。
  → [AI Agent](reference/plugins/ai-agent.md)
- **PyMOL 互換のコマンドライン PyM console が追加されました** (既定は無効)。
  `fetch 1crn` や `bg_color white` のような、PyMOL で使っていたコマンドをそのまま入力できます。
  コマンドの解析と ++tab++ 補完は PyMOL の実装を移植したものです。
  → [PyM console](reference/plugins/console/pymconsole.md)
- **MD トラジェクトリの GUI が既定で無効になりました。** **File &gt; Open MD
  Trajectory...** と下部パネルの **Trajectory** タブは **MD Tools** プラグインの
  一部になり、Settings &gt; Plugins &gt; Installed で有効にしないと現れません。
  すでにシーンに入っている Trajectory は今までどおり描画されます。
  → [プラグイン](reference/plugins/index.md)

### 分子表面

- **dsurf2 が dsurface に統合され、メッシュの作り方を選べるようになりました。**
  2 つは同じプロパティを持つ同じ Renderer で、違いはメッシュの作り方だけだったのに、
  New Renderer の一覧は両方を並べるだけでどちらを選べばよいかを示していませんでした。
  dsurface の **Algorithm** で **Distance field** (既定) / **MeshMS (analytic SES)** /
  **EDTSurf (voxel)** から選びます。
  → [dsurface](reference/renderers/dsurface.md#algorithm)
- **解析的に溶媒排除表面を作る MeshMS が選べるようになりました。** 格子をたどらずに
  メッシュを作るため、細かい設定では距離場より大幅に高速です。溶媒排除表面専用なので、
  それ以外の表面では距離場に切り替わり、理由が Output パネルに出ます。
- **Detail の意味が 3 つのアルゴリズムで揃いました。** 既定の 6 ではどれを選んでも
  ほぼ同じ細かさになります。選べる段に **24** が加わりました (16 から 32 への跳びが
  大きすぎたためです) → [dsurface](reference/renderers/dsurface.md#surface)
- **分子表面の生成ダイアログの Point density の既定が 2 /A になりました** (従来は 1)。
  1 /A は粗すぎて、そのまま使うことがほとんどなかったためです。

### カメラ

- **カメラがシーンツリーから独立し、専用のパネルになりました。** アクティビティバーに
  **View** が加わり、その中の **Camera** パネルに一覧が表示されます。カメラは視点の
  一覧であって Object の階層ではないためです。**View** パネル (視点の数値操作) も
  Explorer からこちらへ移り、Explorer には Scene と Color が残ります。
  → [サイドパネル](ui/side-panels.md#camera-パネル)
- **カメラの主な操作がツールバーのボタンになりました。** 新規作成・保存・適用
  (表示フラグ付きを含む)・削除の 6 つです。従来は右クリックメニューからしか行えませんでした。
  → [カメラ](reference/camera.md#カメラの操作)
- **カメラの順序を行のドラッグで変えられるようになり、シーンファイルに保存されます。**
  `__current` は先頭に固定されます。
- カメラの右クリックメニューから、選んでも何も起きなかった **Properties** が消えました。

### 3D ビュー

- **分子表面 (dsurface) をクリック・ホバーできるようになりました。** 表面はこれまで
  当たり判定の対象に入っておらず、クリックしても何も起きませんでした。描画モードが
  **Fill** のときが対象で、網目と点は対象外です。矩形選択・投げ縄選択は従来どおり
  表面を対象にしません。**Tools &gt; Mol surface generation... で生成した分子表面
  (molsurf) は対象になりません** — 分子 (MolCoord) とは別の Object (MolSurfObj) を
  描いているためです。→ [ピッキングとホバー表示](ui/mouse-input.md#ピッキングとホバー表示)
- **暗い背景でホバーの強調表示が見えるようになりました。** 縁取りの外側が常に暗い色
  だったため、黒い背景に simple のような線の Renderer を出していると何も見えませんでした。
  背景の明るさに応じて白と暗い色を切り替えます。
- **クリックが透過する不透明度のしきい値が 0.6 になりました** (従来は 0.5)。不透明度 0.6
  の表面は向こう側が見えているのに自分が拾われていました。0.6 ちょうども透過します。
  → [ピッキングとホバー表示](ui/mouse-input.md#ピッキングとホバー表示)

### 画面と操作

- **分子ビューのツールパレットを折りたためるようになりました。** 上端のつまみを押すと
  つまみだけの形になり、もう一度押すと戻ります。**View &gt; Tool palette**
  (++cmd+shift+p++) でも切り替えられ、状態は次回の起動にも引き継がれます。
  → [ツールバーとツールパレット](ui/toolbar-tools.md#ツールパレット)
- **ファイルを新しいシーンで開けるようになりました。** これまで Object のファイルは
  必ず現在のシーンに加えられていました。**Settings &gt; General &gt; Files** の
  **Drag and drop opens into** と **File manager opens into** で、経路ごとに選択できます
  (どちらも既定は現在のシーン)。**Open File...** と **Open Recent** は常に現在のシーン、
  `.qsc` は対象外です。→ [設定項目](reference/settings.md#files)

!!! warning "既存のシーンで見え方が変わることがあります"
    - **dsurface で保存したシーンは、距離場によるメッシュで描かれます。** 従来の
      dsurface はボクセルによる実装でしたが、アルゴリズムの設定はそれ自体が新しいため
      ファイルに記録されておらず、開くと新しい既定になります。メッシュの見え方と、
      Detail を変えたときの見え方が変わります。以前の見た目に戻すには、Algorithm に
      **EDTSurf (voxel)** を指定してください。`dsurf2` で保存したシーンは
      **Distance field** になるので、見た目は変わりません。
    - **MD トラジェクトリの GUI は、有効にするまで出てきません。**
      設定を触ったことがない場合は無効になります。Settings &gt; Plugins &gt; Installed の
      **MD Tools** を有効にしてください。
    - **カメラの順序は CueMol2 (UXP 版) では保たれません。** 順序を付けたシーンを
      CueMol2 で保存し直すと、カメラは名前順に戻ります。

## 2.3.14.525 (2026-09-12)

### 3D ビューの操作

- **描かれた形状のとおりにクリックが当たるようになりました。** cartoon / ribbon / tube では
  帯の中央をクリックしても当たらず、残基の CA の近くしか拾えていませんでした。矩形 / 投げ縄
  選択と対称分子は、これまでどおり原子の位置で判定します。
  → [ピッキングとホバー表示](ui/mouse-input.md#ピッキングとホバー表示)
- **ポインタの下にあるものが分子ビューの左下に表示され、その場で強調されるようになりました。**
  チェインと残基 (原子単位の Renderer では原子名も)、それが属する Object と Renderer が
  出ます。強調表示のためにシーンを描き直さないので、アンビエントオクルージョンや
  アンチエイリアシングの蓄積は巻き戻りません。**Settings &gt; Input &gt; Mouse &amp; Navigation** の
  **GPU Picking** / **Hover Info** / **Hover Highlight** で切り替えることができます。
  → [設定項目](reference/settings.md#mouse--navigation)

### 描画 (レンダリング)

- **半透明が重なった部分で、暗いものが明るく反転する不具合が修正されました。** 半透明の
  表面越しの黒いエッジ線が白く描かれていました。画素ごとに合成する
  **Per-pixel transparency** が既定になります。半透明が 1 枚しか掛かっていない画素は
  従来と同じ絵で、変わるのは重なった部分だけです。
  → [レンダリング](reference/rendering.md#transparency)
- **ウィンドウを覆ったり最小化したりするとレンダリングが数倍遅くなる不具合が修正されました。**
  一度遅くなるとアプリケーションを再起動するまで戻りませんでした。レンダリング中は
  システムがスリープしないようにもなりました。
- **レンダリングウィンドウが、レンダリングをまたいで表示倍率とスクロール位置を保つように
  なりました。** 履歴を行き来しても保たれるので、2 つの結果を同じ倍率で見比較できます。
  `+` / `-` / `100%` / `Fit` は表示領域の中心を基準に拡大縮小します。
  → [レンダリングウィンドウ](ui/rendering-window.md#画像領域)
- **大域照明の光の配分の段を引き直しました。** 段が動かすのは正面からの光と照り返しの配分
  だけになり、キーライトの強さはどの段でも変わらなくなりました。
  → [レンダリング](reference/rendering.md#gi-lighting)

### 画面と操作

- **分子表面で Solid coloring が反映されるようになりました。** 色に `$molcol` を選んでも半透明の
  灰色になり、dsurface / dsurf2 では Solid coloring を選んでも CPK のままでした。
  → [Coloring](reference/coloring.md#solid)
- **リストの行をクリックしても、名前の変更やセルの編集に入らなくなりました。**
  シーンツリーでは選択済みの行をもう一度クリックすると名前の変更が始まってしまい、Paint の
  表ではクリックするとテキスト入力欄にフォーカスが入るため ++cmd+c++ / ++cmd+v++ /
  ++cmd+z++ がそちらに吸われていました。編集は ++f2++ ・ダブルクリック・右クリック
  メニューから始めます。シーンツリーの右クリックメニューに **Rename...** が加わりました。
  → [サイドパネル](ui/side-panels.md)
- **Paint の行のコピー &amp; ペーストが、選んだ行に対して行われるようになりました。** 複数行を選んでから
  右クリックすると、選択が 1 行に戻ってしまっていました。
- **選択の Named の先頭に `all (*)` が並ぶようになりました。** 一覧の高さは、Selection
  パネルではパネルの残りいっぱい、ポップオーバーでは開いた側の空きに合わせます。
  → [選択ビルダー](ui/selection-builder.md#named)

!!! warning "既存のシーンで見え方が変わることがあります"
    - **以前のビルドで保存したシーンの GI lighting は Custom と表示されます。** 段の値が
      変わったため、保存されている値がどの段とも一致しません。段を選び直すと新しい値に
      なります。
    - **半透明の合成が既定で画素ごとになります。** 半透明が 1 枚しか掛かっていない画素は
      同じ絵になり、2 枚以上重なった画素だけが変わります (それが修正の内容です)。
      blendpng や POV-Ray と揃えたいときは Transparency を OFF にしてください。

## 2.3.13.523 (2026-09-06)

### 描画 (レンダリング)

- **レンダリングウィンドウの設定がシーンに保存されるようになりました。** これまでは
  設定がメモリ上にしかなく、すべてのシーンで共有され、ウィンドウを閉じると失われて
  いました。シーンファイルに書き込まれ、シーンごとに復元されます。設定の変更は Undo の
  対象で、レンダリングウィンドウ内でも ++cmd+z++ で取り消すことができます。結果の履歴からは
  **Use settings** でそのときの設定に戻すことができます。→ [レンダリング](reference/rendering.md#設定の保存)
- **大域照明の光の配分が見直されました。** Global Illumination では開けた面が明るく平坦に
  なり、白いチューブの陰影が消えていました。Quality に **GI lighting** の 5 段階が加わり、
  0 はレイトレースと同じ配光、4 (既定) は正面光をキーライトと照り返しに移した配光です。
  すべての方式に共通の **Lights** (Light intensity / Flash fraction) が加わり、GI intensity /
  GI environment はウィンドウから外れ、GI quality は GI samples (8 / 32 / 64 / 256) の
  選択になりました。→ [レンダリング](reference/rendering.md#gi-lighting)
- **Renderer どうしが交わる線 (Contact edges) を、エッジ線の設定が異なる Renderer の間に
  描くようになりました。** ribbon に刺さる ballstick の結合などの交線です。エッジ線の設定
  (種類・太さ・色) が同じ Renderer はひとまとまりとして扱われ、その間には描かれません。
  すべての Renderer が同じエッジ設定 (既定のままなど) のシーンでは、これまでどおり交線は
  描かれません。→ [レンダリング](reference/rendering.md#edges)
- **Silhouette の輪郭が、フォグで薄れた面の奥でも描けるようになりました。** Umbreon が
  分子ビューと同じ奥行きで描画を打ち切るようになり、輪郭を描き始める深さを
  **Outline far depth** で指定します。**Crease angle** は折れ線として描く角度の段階
  (Off / 15〜120°) になり、POV-Ray 専用だった Edge rise は Umbreon の設定から外れました。
- **Umbreon のエッジ線で、大きく拡大すると原子の内側に斑点状の線が描かれる不具合が
  修正されました。** ballstick などの結合の端が原子の球とちょうど同じ面にあったため、
  エッジ線の検出がそこを細かな段差と誤認していました。
- **コマンドライン (`cuetty --render`) と Python モジュールが、シーンに保存された設定で
  描画するようになりました。** 設定のないシーンは既定値 (Global Illumination、1200×1200) で
  描画されます。`--width` / `--height` は保存されたサイズを上書きします。
  → [レンダリング](reference/rendering.md#コマンドラインでのレンダリング)

### 密度マップと分子表面

- **等高線レベルの単位が、マップの種類に応じたものになりました。** 結晶学的マップでは σ、
  クライオ電子顕微鏡マップでは格子点の値の上位何 % かで、既定はそれぞれ 1.1σ と上位 1 % です。
  **Reset to default** でクライオ電顕マップの既定に戻るようになり (従来は 1.1σ に戻って
  いました)、Density map パネルの **Level** はどちらの単位でも絶対値でも指定でき、
  もう一方の値が下に表示されます。**Map type** を変えると Renderer のスタイル
  (Default / Cryo-EM) も入れ替わります。→ [DensityMap](reference/objects/densitymap.md#マップの種類-map-type)
- **マップを開いても視点が原点に飛ばなくなりました。** モデルの上に 2Fo-Fc マップを開くと、
  視点が原点に移動してマップも原点の周りにしか描かれませんでした。ファイルを開くダイアログに
  **View after loading** (Auto / Set map center / Move view center) が加わりました。BRIX /
  mmCIF / QDF / X-PLOR のマップに、分子と同じ原子選択の欄が出なくなりました。
  → [File メニュー](menu/file.md)
- **マップの種類がインスペクタに表示されます。** DensityMap の Properties タブに
  **Density map** セクション (Map type の変更と Effective kind)、マップの Renderer に
  **Map kind** が加わりました。等値面には **Cap mode** (Auto / On / Off) が付き、既定の色が
  飽和した青から明るい灰色になりました。→ [isosurf](reference/renderers/isosurf.md)
- **dsurface / dsurf2 で Multi-gradient が使えるようになりました。** molsurf と同じく、
  静電ポテンシャルによる着色、ストップの編集、シーンへの保存ができます。
  → [Coloring](reference/coloring.md#multi-gradient)
- **APBS elepot calculation... の Charge method** がドロップダウン (**Method**) になりました。
  → [分子表面の静電ポテンシャル表示](tutorials/structure/surface-elepot.md)

### 画面と操作

- **アニメーションの時刻を、タイムコードの桁ごとに編集できるようになりました** (Blender /
  After Effects 風)。桁をクリックしてドラッグ、++up++ / ++down++、数字の打ち込み、++enter++ で
  式の入力ができます。インスペクタの Start time / Duration はドラッグ中にストリップが追従し、
  1 回の Undo で戻すことができます。Animation パネルの現在時刻も打ち込んで移動できます。開始時刻の
  基準が循環したり、名前が重複・欠落したりする指定は理由を示して拒否され、解決できない要素は
  斜線付きで表示されて直すまで再生できません。→ [時刻の入力](ui/inspector.md#時刻の入力)
- **New Tab ダイアログで、新しいシーンの表示設定を決められるようになりました。**
  アンチエイリアシング / アンビエントオクルージョン / 背景色 / CMYK プルーフィングを指定でき、
  確定した値が以後の新しいシーン (起動時やファイルのドロップで作られるものを含む) の既定に
  なります。→ [File メニュー](menu/file.md)
- **重ね合わせたあとに原子のクリックがずれる不具合が修正されました。** tube / ribbon /
  cartoon で、原子が移動前の位置で選ばれていました。
- **Paint の着色が Renderer に反映されるようになりました。** Color パネルは Renderer を選んでいても
  Object に書き込んでいたため、ribbon / cartoon / tube では何も起きませんでした。対象は
  シーンツリーの選択に追従し、Paint の **Default** が二次構造ごとの標準の塗り分けになりました
  (従来 "Default" と表示されていたスタイルは **Molecule color**)。→ [サイドパネル](ui/side-panels.md)
- **Renderer グループの名前を変えるとアプリケーションが固まる不具合が修正されました。**
  Generic タブの Name の default チェックを入れると、グループが名無しになっていました。
  Name と Selection (`sel`) は既定値に戻せなくなり、Generic タブは名前を変えても開いたままに
  なります。→ [プロパティインスペクタ](ui/inspector.md#generic-タブ)
- **選択の履歴が、選択を適用するすべての操作から記録されるようになりました。**
  インスペクタの選択欄、New Renderer、シーンツリー / 配列パネル / 右クリックメニューの選択、
  矩形 / 投げ縄選択、Molecular structure パネルが対象です。件数は 100 件 (従来 40 件) に
  なりました。→ [選択ビルダー](ui/selection-builder.md#history)
- **Windows / Linux で、シーンツリーや Paint の表に対する ++ctrl+c++ / ++ctrl+v++ などが
  動作するようになりました。** テキスト入力欄の外ではメニューのショートカットが働いていませんでした。
  → [キーボードショートカット](reference/shortcuts.md)
- **そのほか:** ダークテーマの補助的な文字が暗すぎて、シーンツリーの開閉マークなどが無効に
  見えていたのが直りました。atomintr のラベルのフォントは、インストールされているフォントから
  選ぶ形になりました。Scene のインスペクタはすべてのセクションを同時に表示します。
  Windows / Linux のアプリケーションアイコンが新しくなりました。

### 配布物

- **パッケージが約 150 MB 小さくなりました。** 同梱済みの npm パッケージが重複して入って
  いたこと、未使用の libpython、ネイティブバイナリのシンボルテーブルを取り除きました。
  macOS では `.app` が 580 MB から 414 MB、DMG が 226 MB から 197 MB になりました。
- Electron 42.5.1 になりました。

!!! warning "既存のシーンで見え方が変わることがあります"
    - **2.3.11.507 / 2.3.12.517 で保存したクライオ電子顕微鏡マップの等高線レベル。**
      レベルの数値が σ ではなく上位 % として読まれます。Density map パネルでレベルを
      動かしていたシーンは見た目が変わるので、レベルを一度調整してください。動かして
      いなかったものは既定 (上位 1.1 %) になります。結晶学的マップは変わりません。
    - **エッジ線の設定が同じ Renderer はひとまとまりとして扱われます。** Edge type が
      Silhouette のとき、まとまりの外周だけが描かれるため、すべてのチェインが同じエッジ設定の
      シーンでは、チェインどうしが重なる部分の輪郭が描かれなくなります。エッジ設定が異なる
      Renderer の間には、交線 (Contact edges) が新たに描かれます。
    - **Umbreon は分子ビューと同じ奥行きで描画を打ち切ります。** フォグの終端より奥に
      あって薄く描かれていたものは描かれなくなります。
    - **`cuetty` / Python は、設定のないシーンを Global Illumination で描画します。**
      従来のレイトレースだけの描画より時間がかかります。

## 2.3.12.517 (2026-08-31)

### ファイルを開く

- **圧縮された `.pdb.gz` / `.cif.gz` が開けるようになりました。** 拡張子の照合が
  最後のドット以降しか見ていなかったため、対応する読み込み処理が見つからず開くことができません
  でした。同じ理由で、名前にドットを含むフォルダに Object を保存すると、
  選んだ形式と違う形式で書き出されることがありました。
  → [File メニュー](menu/file.md)
- **大きな GROMACS の `.gro` ファイルが読めるようになりました。** 残基番号は 5 桁で
  書かれるため 99999 の次が 0 に戻り、溶媒の最初の残基がタンパク質の残基 1 に
  混ざって、読み込み自体が途中で止まっていました。
- **BRIX / DSN6 マップの等高線レベルが決まらない問題が修正されました。** 統計値の
  計算が誤っていたため σ が求まらず、レベルが決まりませんでした。DSN6 は値の範囲も
  誤っていました。

### Renderer とプロパティ

- **New Renderer の一覧に disorder と atomintr が並ぶようになりました。** disorder は
  作成した時点で、シーンにある主鎖 Renderer が Target に設定されるので、そのまま
  描画されます。→ [disorder](reference/renderers/disorder.md)
- **数値をドラッグして端から端まで動かせるようになりました。** 従来は変化の速さが
  一定で、エッジ線の太さのように範囲の狭い設定は端まで動かすのに 400 ピクセル以上の
  ドラッグが必要でした。++shift++ で細かく、++esc++ でドラッグの取り消しができます。
  → [プロパティインスペクタ](ui/inspector.md#数値の入力)
- **ポリゴンの分割数 (Detail) が段階の選択になりました。** 数値を打ち込む代わりに
  2 の冪から選びます。
- **分子表面や等高線の着色を元に戻せるようになりました。** dsurface / dsurf2 /
  contour を静電ポテンシャルや Multi-gradient に切り替えると、以後どの着色を選んでも
  表示が変わらなくなっていました。→ [Coloring](reference/coloring.md)
- **インスペクタから開いた選択ビルダーにも、原子数が表示される**ようになりました。
  → [選択ビルダー](ui/selection-builder.md#原子数の表示)

### 画面と操作

- **シーンツリーと Paint の表をキーボードで操作できるようになりました。**
  ++up++ / ++down++ / ++home++ / ++end++ での移動と、++shift++ を併用した範囲選択、
  シーンツリーでは ++left++ / ++right++ での開閉ができます。
  → [サイドパネル](ui/side-panels.md)
- **Renderer を別の Renderer に貼り付けられるようになりました。** 同じ Object の
  同じグループの中に貼り付けられ、右クリックメニューに **Paste Renderer** が
  加わりました。→ [サイドパネル](ui/side-panels.md)
- **ノードの名前を変更している途中の ++backspace++ で、そのノードが削除される
  不具合が修正されました。**
- **New Renderer やファイルを開くダイアログで、シーンに定義した名前付きの選択が
  正しく適用されるようになりました。** これまでは選択が無視され、全原子を表示する Renderer が
  作られていました。→ [選択式の文法](reference/selection.md)
- **Scene メニューの Background に色見本が付き、Use color proofing にチェックが
  付くようになりました** → [Scene メニュー](menu/scene.md)

### 安定性

- **保存していないシーンを失う 2 つの経路を塞ぎました。** ウィンドウを閉じるときの
  「Save changes?」の確認に 10 秒以上かかると強制的に閉じられていたこと、および
  CueMol3 を 2 つ起動すると、後から起動したほうが先に起動したほうの作業ファイルを
  消していたことです。
- **File &gt; Reload Scene がシーンを二重にしなくなりました。** 読み込む前にシーンを
  空にしていなかったため、すべての Object が 2 つずつになっていました。
  開けなかったシーンファイルは、空のタブを残さずエラーを表示します。
  → [File メニュー](menu/file.md)
- **アプリケーションが異常終了する 2 つの不具合が修正されました。** プリセットの
  Renderer グループごとコピーした分子を新しいシーンに貼り付けたときと、
  他の要素が時刻の基準にしているアニメーション要素を削除したときです。
- **共通ライブラリの点検で 132 件の不具合が修正されました。** CueMol2 と共通の部分で、
  原子名の照合 (`name C1'` が `C1*` と命名された原子にマッチするようになりました
  → [選択式の文法](reference/selection.md#名前リスト))、二次構造の判定、
  PDB の MODEL の扱い、Undo / Redo、壊れたファイルの読み飛ばしなどが含まれます。

## 2.3.11.507 (2026-08-27)

### 密度マップ

- **クライオ電子顕微鏡のマップに対応しました。** ファイルのヘッダからマップの種類を
  判別し、クライオ電顕マップでは**マップ全体**を表示します。従来はビュー中心の周りの
  立方体だけを表示していたため、箱の端を越えると反対側の密度が折り返して描かれていました。
- **拡大すると表示が細かくなります。** 全体を細かく描くと面の数が膨大になるため、
  全体は粗く描き、拡大した部分だけを細かく描き直します (**Level of detail** /
  **Refine on zoom**)。等値面でも等高線メッシュでも働きます。
- **大きなマップを開けるようになりました。** メモリの使い方を改めたことで、一辺 1300 格子
  ほどのマップも読み込むことができます。CCP4/MRC を開くときは、ダイアログにマップの大きさと必要な
  メモリが表示され、大きすぎる場合は **Subsample** (格子の間引き) が提案されます。
- **判別の結果と表示範囲は手で変更できます。** ファイルを開くときの **Map type** で
  結晶学的マップかクライオ電顕マップかを指定でき、表示範囲は Renderer の **Region** で
  **Box around center** (中心の周りだけ) と **Full map** (全体) を選択できます。
- **MRC の ORIGIN を読むようになりました。** 原点が 0 でないマップが、そこに当てはめた
  モデルと正しく重なるようになりました。
- **クライオ電顕マップは、読み込んだ時点で見える状態になります。** 等値レベルが自動で
  決まり、マップ全体が画面に収まるように視点も合わせられます。
- **gpu_mapmesh が描画されるようになりました。** シェーダが動いていなかったため、
  これまでは何も表示されていませんでした。ただし線の太さを変えられず
  [contour](reference/renderers/contour.md) より遅いため、Renderer の新規作成の
  選択肢からは外れています。→ [gpu_mapmesh](reference/renderers/gpu_mapmesh.md)

!!! warning "既存のシーンで見え方が変わることがあります"
    外部の CCP4/MRC ファイルを参照しているシーンで、そのマップがクライオ電顕マップと
    判別された場合、中心の周りだけの表示から全体の表示に変わります。元に戻すには、
    Renderer の **Region** を **Box around center** にするか、マップの **Map type** を
    *Crystallographic* にしてください (プロパティインスペクタの **Generic** タブから
    変更できます)。

### ファイルを開く

- **手元の mmCIF ファイルが開けるようになりました。** 最近の PDB の mmCIF はヘッダが長く、
  座標が数百 KB 先から始まるため、形式を判別できず開けないことがありました。
  → [File メニュー](menu/file.md)

### 画面と操作

- **シーンツリーの複数選択が実際に働くようになりました。** ++shift++ + クリックの範囲選択が
  これまで反応していませんでした。**Delete** ボタンは選んだノードすべてを削除するようになり、
  ++delete++ / ++backspace++ キーでも削除できます。→ [サイドパネル](ui/side-panels.md)
- **Paint の表も複数選択できるようになりました。** ++cmd++ / ++ctrl++ + クリックと
  ++shift++ + クリックで選び、削除・Cut・Copy は選んだ行すべてが対象になります。ツールバーは
  行の追加・削除と並べ替えの 4 つになり、**Delete all** と **Cut / Copy / Paste** は
  行の右クリックメニューに移りました。→ [サイドパネル](ui/side-panels.md)
- **ダイアログの中でコピー &amp; ペーストができるようになりました (macOS)。** ダイアログを
  開いている間はアプリケーションメニューが無効になっていたため、**Get PDB...** の入力欄
  などに ++cmd+v++ で貼り付けられませんでした。
- **アンビエントオクルージョンの Medium / High が軽くなりました。** 視点を動かしている間は
  半分の解像度で計算し、止めると元の解像度で描き直します。書き出す画像は常に元の解像度です。
  → [Scene](reference/scene.md#ambient-occlusion)
- **待機カーソルがちらつかなくなりました。** すぐ終わる処理では出なくなりました。
- **数値の設定がスライダになりました。** レイトレーサのアンビエントオクルージョン
  (サンプル数・距離・強さ・直接光の割合)、分子表面 Renderer の **Detail**、
  Tools &gt; **Mol surface generation...** の **Probe radius** です。

## 2.3.10.504 (2026-08-26)

### 描画

- **インク画風のレンダリングを作り込めるようになりました。** Umbreon (NPR)
  バックエンドに **Detail** タブが加わり、ハッチングのレイヤ (線の角度・間隔・太さ、
  点の大きさなど) と陰影の付き方を編集できます。**Mark width** が網点や点描の
  スタイルにも反映されるようになりました。→ [NPR (インク画風レンダリング)](reference/rendering-npr.md)

### 分子表面

- **新しい生成アルゴリズム (MeshMS) を選べるようになりました。** 生成・再生成の
  ダイアログの **Algorithm** で切り替えます。既定の *Auto* のままで構いません。
  → [MolSurfObj (分子表面)](reference/objects/molsurf.md#生成アルゴリズム-algorithm)
- **密度だけを変える再生成が速くなりました。** 密度に依存しない計算が再利用されます。

### 編集・コピー

- **CueMol2 との間でコピー &amp; ペーストができるようになりました。** OS のクリップボードを
  経由するようになったためです。Renderer・Object・カメラ・スタイル・Paint の行を、
  一方のアプリでコピーしてもう一方に貼り付けることができます。
  → [Edit メニュー](menu/edit.md#クリップボード)
- **++cmd+c++ / ++cmd+x++ / ++cmd+v++ がフォーカスに応じて働くようになりました。**
  テキスト入力欄ではテキスト、シーンツリーではノード、Paint の表では行に作用します。
  シーンツリーの **Cut** は新しく追加されたものです。
- **++cmd+z++ がテキスト入力中にシーンを巻き戻さなくなりました。**
- **Edit &gt; Clear undo data** が動作するようになりました。

### 画面と操作

- **シーンツリーで ++shift++ + クリックの範囲選択**ができるようになりました。
  複数選択したままコピーも行うことができます。→ [サイドパネル](ui/side-panels.md)
- **Paint の表に Delete all と Cut / Copy / Paste** が加わりました。
- **プロパティインスペクタの Generic タブ**で、色・ベクトル・時刻の値を編集できる
  ようになりました。→ [プロパティインスペクタ](ui/inspector.md)
- **ウィンドウのタイトルに、開いているシーンとビューの名前**が出るようになりました。
- 動作しなかったツールバーの **Save** ボタンと、Tools &gt; **Performance measure** は
  取り除かれました。

### 分子ツール

- **Create SYMM mol** を 3D ビューから使えるようになりました。対称分子の原子を
  右クリックすると、その対称コピーを新しい分子として取り出すことができます。
  → [対称分子・単位格子の表示](tutorials/experimental/symmetry.md)
- **Mol morphing animation** のダイアログが使えるようになりました。対象を MorphMol に
  変換してから、PDB ファイルやシーン中の分子をフレームとして追加します。
  → [アニメーションの作成と動画の出力](tutorials/animation/animation-movie.md)

### 配布物

- **ファイル名から対象の OS と役割がわかる**ようになりました
  (例: `CueMol3-2.3.10.504-macOS-arm64-Installer.dmg`)。→ [インストール](install/index.md#配布物一覧)
- **Windows と Linux でもファイルの関連付けが登録される**ようになりました。
  エクスプローラーの「プログラムから開く」やファイルマネージャの "Open With" に
  CueMol3 が並びます。→ [ファイルの関連付け](install/index.md#ファイルの関連付け)

!!! warning "Windows / Linux の x86-64 版は AVX2 対応の CPU が必要になりました"
    Intel Haswell / AMD Zen 以降 (おおむね 2013 年以降) の CPU が必要です。
    これより古い CPU では、**分子表面を生成したときに異常終了します**。
    macOS (Apple Silicon) は影響を受けません。

## 2.3.8.494 (2026-08-18)

### 描画

- **レイトレーサ Umbreon が配布ビルドに同梱**され、外部プログラムなしで使えるように
  なりました。以前のビルドでは無効化されていました。→ [レンダリング](reference/rendering.md)
- **インク画風の Umbreon (NPR) バックエンド**が追加されました。
  → [NPR (インク画風レンダリング)](reference/rendering-npr.md)
- **動画の出力が復活しました。** レンダリングウィンドウに Still / Movie のモードが
  でき、ffmpeg でのエンコードまで行うことができます (配布物に同梱)
  → [レンダリングウィンドウ](ui/rendering-window.md)
- レンダリング結果は直近 50 件が履歴として残り、そのときの設定ごと呼び出すことができます。
- アンビエントオクルージョンがほとんど反映されない、アンチエイリアシングが AO を有効に
  しないと働かない、エッジ線が 2 倍の太さで描かれる、といった不具合が修正されました。

### 分子動力学 (MD)

- **MD トラジェクトリの読み込みと再生**に対応しました。DCD / GROMACS XTC・TRR /
  AMBER NetCDF を読み込むことができます。**File &gt; Open MD Trajectory...** で開き、下部パネルの
  **Trajectory** タブで再生します。→ [下部パネル](ui/bottom-panels/index.md)

### 表示と着色

- 等値面の表示が大幅に高速になりました。
- **Multi-gradient (多色グラデーション) の編集**が、数値を入力するダイアログから、
  ヒストグラムの上でストップを直接ドラッグする形になりました。
  → [Coloring](reference/coloring.md)
- 着色の設定が Coloring パネルに集約されました。

### ファイルと画面

- **ファイルをウィンドウにドラッグ &amp; ドロップ**して開けるようになりました。
  シェルやコマンドラインからも開くことができます。→ [File メニュー](menu/file.md)
- **選択ビルダー**が Named / History / Term / Mod の 4 タブになり、`protein` のような
  定義済みの選択を 1 クリックで適用できるようになりました。
  → [選択ビルダー](ui/selection-builder.md)
- **APBS による静電ポテンシャル計算**が使えるようになりました (実行ファイルは同梱)
  → [分子表面の静電ポテンシャル表示](tutorials/structure/surface-elepot.md)
- Windows の配布物が**ウィザード型のインストーラー**になりました。
  → [Windows へのインストール](install/windows.md)

---

これ以前のリリース (2.3.7.484 など) については、
[GitHub の Releases](https://github.com/CueMol/cuemol3/releases) を参照してください。

## 関連項目

- [更新履歴](releases.md) — 直近のリリース
- [CueMol2 からの変更点](changes/index.md) — CueMol2 と CueMol3 の違い
- [ダウンロード](install/index.md#ダウンロード) — 配布物の入手方法

---

*確認対象: CueMol3 3.0.0.554*
