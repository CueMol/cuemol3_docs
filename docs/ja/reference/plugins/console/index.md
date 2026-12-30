# Console

CueMol の操作をコマンドで実行するコマンドラインです。**既定で有効**のプラグインで、
下部パネルの **Console** タブから使います。ターミナルから同じコマンドを実行する
**tritium_cli** も同梱されています (→ [tritium_cli](cli.md))。

コマンドのモードは 3 つあり、パネルで切り替えます。

| モード | プロンプト | 内容 |
|---|---|---|
| **native モード** (既定) | `CueMol>` | CueMol 自身の操作のコマンド。選択は CueMol の[選択式](../../selection.md)で書きます。このページで説明します。 |
| **PyM console** | `PyM>` | PyMOL 互換のコマンド (→ [PyM console](pymconsole.md)) |
| **ChX console** | `ChX>` | ChimeraX 互換のコマンド (→ [ChX console](chx_console.md)) |

## 有効にする

既定で有効なので、下部パネルの先頭に **Console** タブがあります。ほかのタブを選ぶまでは、
このタブが前面に表示されます。
使わない場合は **Settings &gt; Plugins &gt; Installed** で **Console** を無効にします
(→ [プラグイン](../index.md))。

PyM console と ChX console は、それぞれ同名のプラグイン (**PyM console** と
**ChX console**) で提供されます。どちらも既定で有効で、
無効にするとそのモードがパネルの切り替えと tritium_cli から消えます。native モードは
Console に含まれていて、常に使用できます。

!!! note "PyM console から名前が変わりました"
    2.3.20.539 までの **PyM console** プラグインは、2.3.21.544 で **Console** に
    変わりました。PyM console を無効にしていた場合も Console は有効になっているので、
    使わない場合はもう一度無効にしてください。PyM console の入力の履歴は引き継がれます。

## モードの切り替え

![Console タブ。ツールバー左端でモードを切り替える。native モード (CueMol) で `help` を実行したところ](../../../../assets/images/reference/plugins/console/native.webp){ width="625" .on-glb }

- ツールバー左端の **CueMol** | **PyMOL** | **ChimeraX** で切り替えます。**CueMol** が native モードです。
- 行に `native` / `pymol` / `chimerax` とだけ打って実行しても切り替わります。
- 選んだモードは記憶され、次に起動したときもそのモードで始まります。
- 入力の履歴はモードごとに別々です。

## 入力と補完

| 操作 | 動作 |
|---|---|
| ++enter++ | コマンドを実行します。 |
| ++shift+enter++ | 改行します。 |
| ++tab++ | カーソルより前の部分を補完します。カーソルより後ろはそのまま残ります。候補が複数あるときは、プロンプトのすぐ上に一覧が表示されます。一覧が出ているときにもう一度押すと、候補を選ぶメニューになります。 |
| ++up++ / ++down++ | 入力の履歴をたどります (カーソルが先頭行 / 最終行にあるとき)。 |
| ++ctrl+r++ | 入力の履歴を検索します (zsh と同じ操作です)。下記を参照してください。 |

- 候補のメニューでは、++tab++ / ++shift+tab++ / 矢印キーで候補を移り、++enter++ で確定します
  (コマンドは実行されません)。++esc++ を押すと、++tab++ を押す前の入力に戻ります。
  そのほかのキーを打つと、選んでいる候補を確定してからそのキーが入力されます。
  候補はクリックでも確定できます。
- ++tab++ で引数を補完し、まだ続く引数があるときは、後ろに `, ` が入ります。
- `*` や `?` を含む語で ++tab++ を押すと、一致するものすべてに展開されます。
- ファイル名の補完では、`.` で始まる名前は `.` を打ったときだけ候補になります。一致する
  ものが無ければ、大文字と小文字を区別せずに探し直します。`cd` ではディレクトリだけが候補になります。
- native モードの ++tab++ は、コマンド名、`help` の項目、引数の値 (選択肢や true / false)、
  Object・Renderer の名前、名前付き選択、色の名前、Renderer の種類、プロパティのパス、
  まだ指定していない引数の `name=`、ファイルのパス (パスを取る引数のみ) を補完します。
- ++ctrl+r++ で履歴の検索を始めます。文字を打つと、その文字列を含むいちばん新しい行が表示され、
  もう一度 ++ctrl+r++ を押すと、さらに前の行に移ります。++enter++ でその行を実行し、++esc++ か
  ++ctrl+g++ で検索を始める前の入力に戻ります。そのほかのキーを打つと、表示している行を残して
  検索を終了します。Windows / Linux でも、入力欄では ++ctrl+r++ は Reload Scene ではなく履歴の検索です。
- **1 回の実行が 1 回の Undo にまとまります。**
- いまのモードが対応していないコマンドは、`Warning: <理由>; skipped` と表示して飛ばし、
  残りのコマンドを実行します。そのほかのエラーでは、以降のコマンドを実行せずに中断します。
- ツールバーの **Clear** で記録領域を消去し、**Help** でいまのモードの `help` を実行します。
- 実行中は「Running...」の横に **Stop** が表示されます。押すと次のコマンドの前で止まります。
  それまでに実行した分は残ります。
- 実行している間は、そのシーンを GUI で編集できません。編集しようとすると
  **The scene was not changed.** と通知されます。視点の操作と、ほかのシーンの編集は可能です。

## native モードの書き方

```
zoom 1crn, chain A and resid 10:20
set 1crn/cartoon1.width, 2
create_renderer 1crn, ballstick, name=bs1
```

- コマンド名のあとに引数を**カンマ**で区切って並べます。`name=value` の形で引数の名前を
  指定することもできます。
- コマンド名は省略せずに打ちます。省略形は、`unknown command: "open" (did you mean open_log?)`
  のように候補を示して実行されません (++tab++ で補完できます)。
- コマンド名は「動詞_対象」の形です (`list_cameras` / `add_paint` など)。`props` / `view` /
  `slab` のように名詞だけのコマンドは、値を付けずに打つとその内容を表示し、値を付けると設定します。
- Object は名前 (`1crn`)、Renderer は `Object名/Renderer名` (`1crn/cartoon1`) で指定します。
  Renderer 名だけでも、シーン内で一意なら指定できます。どの要素も `#12` のように **uid** で
  指定できます。名前が曖昧なときは実行されず、候補の uid が表示されます。
- プロパティは要素のあとに `.` で続けます (`1crn/cartoon1.width`、`view.centerMark`)。
  シーンのプロパティは名前だけで指定します。
- `help` は項目の一覧を、`help <項目>` はその項目のコマンドの一覧を、`help <コマンド>`
  または `<コマンド> ?` はそのコマンドの書式と引数の表を表示します。`help syntax` は
  コマンドの書き方の説明です。

### 複数の対象とワイルドカード

Object・Renderer・プロパティのパスと、読み込むファイルのパスは、空白で区切って複数
並べることができます。`*` と `?` のワイルドカードも使用できます。

```
hide 1crn 2abc/cartoon1
set */simple1.width, 0.7
load *.pdb ~/pdb/1c*.pdb
get_prop *.visible
```

- コマンドは対象ごとに 1 回ずつ実行されます。失敗した対象は警告になり、残りの対象は
  実行されます。何にも一致しないパターンは `no matches found: <パターン>` の警告になります。
- 複数並べた場合も、行全体が 1 回の Undo にまとまります。
- 空白を含む名前は、引用符で囲むか (`"my mol"`)、空白の前に `\` を付けます (`my\ mol`)。
  `*` そのものは `\*` と書きます。
- 引用符の中では、`\"` / `\'` / `\\` がエスケープになります。両方の引用符を含む名前は
  `rename 1CRN, "it\'s \"B\""` のように書きます。それ以外の `\` は書いたとおりに読まれるので、
  Windows のパスはそのまま書くことができます。
- `props` (`list_node_props`) と `get` (`get_prop`) は結果を表で表示します。対象が複数のときは
  1 つの表にまとめます。

!!! warning "空白を含む名前には引用符が必要です"
    2.3.21.544 までは、空白を含む Object 名や Renderer 名、パスを引用符なしで書くことができました。
    2.4.0.546 からは、空白が区切りとして読まれます。

## 対応コマンド

native モードのコマンドは、`help` の項目ごとに [Console のコマンド一覧](commands.md)に
まとめてあります。

## スクリプトとログ

- `run file` または `@file` で、コマンドを 1 行ずつ書いたテキストのファイルを実行します。
  スクリプト全体が 1 回の Undo にまとまります。
- `run file.qax` (または `@file.qax`) は、記録された操作のファイル (qax) を再生します。
  1 行に `run file.qax` (または `@file.qax`) だけを書いて単独で実行した場合は、記録された操作ごとに 1 回の Undo になり、失敗した操作の
  時点で再生を止めます。スクリプトの中から実行した場合は、スクリプト全体の Undo に含まれます
  (→ [操作の記録と再生](../../actions.md))。
- `open_log` でファイル (既定は `log.qax`) を開くと、それ以降の実行で行われた操作が
  qax として記録されます。シーンを変えなかった実行は記録されません。`log` で書いた文は
  メモとして入ります。`close_log` で記録を終えます。
- `list_actions` は Undo の各ステップと、その中で行われた操作を古い順に表示します。
  `export_actions file[, first[, last]]` はその範囲を qax に書き出します。
- `.pml` (PyMOL のスクリプト) と `.cxc` (ChimeraX のスクリプト) は native モードでは実行できません。
  PyM console・ChX console に切り替えて実行してください。
- 起動するたびに自動で実行するスクリプト (`~/.cuemol/startup.txt` など) を置くことができます
  (→ [ユーザーディレクトリ (~/.cuemol)](../../dotfiles.md))。

## ターミナルから使う (tritium_cli)

**tritium_cli** は、Console のコマンドをターミナルから実行するクライアントです。
CueMol3 に同梱されています。使い方・接続・PATH の通し方は [tritium_cli](cli.md) を
参照してください。

## 制限事項

- シーンのコマンド (`create_scene` / `switch_scene` / `close_scene`) と `quit` / `exit` は、スクリプトの中では使用できません。
- Python は受け付けません。`.py` / `.pym` のスクリプトや、`/` で始まる行は拒否されます。
- AI Agent の指示や [MCP Server](../mcp-server.md) の呼び出しを実行している間は、コマンドを
  実行できません。

## 関連項目

- [Console のコマンド一覧](commands.md) / [tritium_cli](cli.md)
- [PyM console](pymconsole.md) / [ChX console](chx_console.md) / [MCP Server](../mcp-server.md) / [AI Agent](../ai-agent.md)
- [プラグイン](../index.md) / [設定項目](../../settings.md#plugins)
- [選択式の文法](../../selection.md)
- [操作の記録と再生](../../actions.md)
- [下部パネル](../../../ui/bottom-panels/index.md)

---

*確認対象: CueMol3 3.0.11.592*
