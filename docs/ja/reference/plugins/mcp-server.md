# MCP Server

同じコンピュータで動く AI クライアント (Claude Code / Codex / Antigravity など) から、
**MCP** (Model Context Protocol) で CueMol3 を操作できるようにするプラグインです。
**既定では無効**です。

クライアントからは、[Console](console/index.md) のコマンドとほぼ同じ操作をツールとして呼び出せます
(→ [できること](#できること))。
API キーは CueMol3 側では不要で、モデルの利用はクライアント側の設定に従います。

## 有効にする

**Settings &gt; Plugins &gt; Installed** で **MCP Server** を有効にします
(→ [プラグイン](index.md))。有効にすると、ステータスバーの右側に **MCP** が表示され、
接続の受け付けが始まります。

設定は **Settings &gt; Plugins &gt; MCP Server** にあります。

| 項目 | 既定値 | 説明 |
|---|---|---|
| Accept connections | ON | 接続を受け付けます。OFF にするとポートを閉じます (ステータスバーの MCP は残り、そこから ON に戻せます)。 |
| Clients | — | **Connect a client...** で、クライアントを登録するためのダイアログを開きます (→ [クライアントの登録](#クライアントの登録))。 |
| Port | 27182 | 待ち受けるポート (1024〜65535)。++enter++ を押すかフォーカスを外したときに反映されます (++esc++ で元の値に戻ります)。範囲外の値はエラーを表示して反映しません。欄の下に待ち受けの状態が表示され、既定値でないときは **Reset to 27182** で戻せます。変えたときは、クライアントを登録し直してください。 |
| Token | — | **New token...** で、接続に使うトークンを作り直します (→ [クライアントの登録](#クライアントの登録))。 |

## ステータスバーの MCP

![ステータスバーの MCP をクリックして開いたポップオーバー (Ready の状態)](../../../assets/images/reference/plugins/mcp-server/popover.webp){ width="354" .on-glb }

ステータスバーの **MCP** は、サーバーの状態を表示します。ツールを実行している間は
**MCP: &lt;ツール名&gt;** と表示されます。

| 状態 | 意味 |
|---|---|
| Off | 接続を受け付けていません。 |
| Starting | ポートを開いています。 |
| Ready | クライアントからの接続を待っています。 |
| Running | ツールを実行しています。 |
| Error | サーバーを開始できませんでした (ポートが他のプログラムに使われている場合など) |

クリックすると開くポップオーバーには、次のものがあります。

- 上端の切り替えスイッチ (**Accept connections** と同じ設定) と、設定ページを開く歯車のボタン
- **Status** — 状態と、待ち受けているアドレス (`127.0.0.1:<ポート>`) や実行中のツール名
- **Connect a client...** — クライアントを登録するためのダイアログを開きます。

## クライアントの登録

![Connect a client ダイアログ。Claude Code を選ぶと、ターミナルで実行するコマンドが表示される](../../../assets/images/reference/plugins/mcp-server/connect-a-client.webp){ width="485" .on-glb }

**Connect a client...** で開く **Connect a client** ダイアログで、クライアントの種類
(**Claude Code** / **Codex** / **Antigravity** / **Other**) を選ぶと、登録に使うコマンドや
設定ファイルへの追記内容が、実際のトークンを入れた形で表示されます。**Copy command**
(Claude Code) または **Copy settings** (そのほか) でコピーしたものを使います。

- ダイアログの下には **Token** と **Copy token** があり、トークンだけをコピーすることもできます。
- サーバーが接続を受け付けていないときは、ダイアログの上端に警告が表示されます。
- Claude Code では、表示されたコマンド (`claude mcp add --transport http cuemol ...`) を
  ターミナルで実行します。
- Codex では `~/.codex/config.toml` に、Antigravity では `~/.gemini/config/mcp_config.json`
  (Antigravity CLI の設定ファイル) に追記します。Codex 用の設定には、時間のかかるレンダリングが途中で打ち切られないよう
  `tool_timeout_sec` が含まれています。
- **Other** では、URL (`http://127.0.0.1:<ポート>/mcp`) と、送るヘッダ
  (`Authorization: Bearer <token>`) が表示されます。Streamable HTTP に対応し、
  ヘッダを送れる MCP クライアントであれば使えます。

トークンやポートを変えたときは、クライアントを登録し直してください。

トークンは、**Settings &gt; Plugins &gt; MCP Server** の **Token** にある **New token...** で作り直すことができます。
作り直すと、古いトークンで登録したクライアントは使えなくなります。作り直した後には
**Connect a client** ダイアログが開くので、各クライアントを登録し直してください。
トークンが漏れたとき以外は、作り直す必要はありません。

### tritium_cli mcp で登録する

[tritium_cli](console/cli.md) の `tritium_cli mcp` は、MCP クライアントと標準入出力 (stdio) で
つなぎ、起動中の CueMol3 の MCP Server に中継します。Claude Code では次のように登録します。

```
claude mcp add cuemol -- tritium_cli mcp
```

- CueMol3 が起動していなければ起動します (`--no-launch` で抑止)。
- **MCP Server プラグインが無効でも、その回に限り MCP Server を開きます。** プラグインの設定は
  変わりません。
- ポートとトークンはそのつど `~/.cuemol/local-api.json` から読み取るので、登録にトークンは要らず、
  トークンやポートを変えても登録し直す必要はありません。

Claude Desktop のように、標準入出力で起動するサーバーを設定ファイルに書くクライアントでも、
この方法で登録します。Claude Desktop では、設定ファイル `claude_desktop_config.json`
(**Settings &gt; Developer** の **Edit Config** で開けます) に次のように書き、Claude Desktop を
起動し直します。`"command"` は macOS の例で、tritium_cli のパスは **Settings &gt; Plugins &gt; Console** の
**Command line tool** で確かめることができます。

```json
{
  "mcpServers": {
    "cuemol": {
      "command": "/Applications/CueMol3.app/Contents/Resources/cli/tritium_cli",
      "args": ["mcp"]
    }
  }
}
```

## できること

- [Console](console/commands.md) (native モード) のコマンドのうち、CueMol3 の操作にあたるものを
  ツールとして呼び出せます。そのほか、今のビューを画像として返す `capture_view` があります。
- Console だけのコマンドは、ツールにはありません。Undo / Redo と操作の記録 (`undo` / `redo` /
  `list_actions` / `export_actions`)、プロパティの読み書きの短縮形 (`get` / `set` / `get_prop` /
  `set_prop` / `props`)、`run` / `cd` / `quit` / `help` などです。プロパティは `list_node_props` /
  `set_node_prop` / `reset_prop` で扱います。Undo は CueMol3 の側で行います。
- シーンの一覧・新規作成・切り替え・クローズ (`list_scenes` / `create_scene` / `switch_scene` /
  `close_scene`) ができます。`close_scene` は、変更が保存されていないシーンを閉じません
  (`discardChanges` を指定すると変更を捨てて閉じます)。`save_scene` での保存や、
  `.qsc` を開くこともできます。
- **1 回のツール呼び出しが 1 回の Undo にまとまります** (Undo の名前は `MCP: <ツール名>`)。
  呼び出しは [Actions ビューの History](../actions.md) に記録されます。
- AI Agent の指示や Console のコマンドを実行している間は、ツールの呼び出しは拒否されます。
  一度に編集できるのは 1 つのクライアントだけで、ほかの MCP クライアントや tritium_cli が
  実行している間も拒否されます (`CueMol is busy`)。
  クライアントが呼び出しを取り消すと、実行中の処理も止まります。
- 呼び出しを実行している間は、対象のシーンを GUI で編集できません (視点の操作は可能です)。
- エラーは、クライアントが読める形 (`{ok: false, error}`) で返されます。

!!! note "2.4.0.546 で引数の名前が変わりました"
    着色と Paint の操作 (`add_paint` / `set_paint` / `clear_paint` / `set_default_color` /
    `set_renderer_coloring` など) は、`rendId` の代わりに `nodeId` と `nodeType`
    (`renderer` または `object`) を取ります。Object を指す引数 `molId` は `objId` になりました
    (`add_morph_frame` の `fromMolId` は `fromObjId`)。

## セキュリティ

- サーバーは `127.0.0.1` (このコンピュータの中) でだけ待ち受けます。
- 接続にはトークンが必要です。トークンは CueMol3 のユーザーデータのフォルダに、本人だけが
  読めるファイルとして保存されます。
- Web ページからの要求は拒否されます。
- 待ち受け中は、ポートとトークンが `~/.cuemol/local-api.json` (本人だけが読めるファイル) に
  書かれます。[tritium_cli](console/cli.md) も同じサーバーを使います。

## 関連項目

- [Console](console/index.md) / [AI Agent](ai-agent.md)
- [プラグイン](index.md) / [設定項目](../settings.md#plugins)
- [AI クライアントから CueMol3 を操作する (MCP)](../../tutorials/scripting/mcp-client.md) (チュートリアル)

---

*確認対象: CueMol3 3.0.11.592*
