# ユーザーディレクトリ (~/.cuemol)

ホームフォルダの `.cuemol` フォルダ (`~/.cuemol`) に、起動のたびに実行するスクリプトと、
追加のスタイルファイル、結合の判定の設定を置けます。毎回同じ設定をしてから作業を始めたいときに使います
(PyMOL の `~/.pymolrc` に当たります)。3.0.1.555 で加わりました。

```
~/.cuemol/
  startup.txt      native モードのコマンド
  startup.qax      記録した操作 (qax)
  startup.pml      PyM console のスクリプト
  startup.cxc      ChX console のスクリプト
  styles/*.xml     追加のスタイルファイル
  toppar/*.xml     辞書に無い残基の結合の判定の設定
  local-api.json   tritium_cli と MCP Server の接続情報 (自動で作られます)
```

どれも必要なものだけを置けば十分です。フォルダが無ければ何もしません。
環境変数 `CUEMOL_HOME` を設定すると、`~/.cuemol` の代わりにそのフォルダを使います
(`local-api.json` の場所も変わります)。

## 起動スクリプト

CueMol3 を起動すると、最初のシーンができたあとに、次のファイルのうち存在するものを
この順に [Console](plugins/console/index.md) で実行します。

| 順 | ファイル | 実行するモード |
|---|---|---|
| 1 | `startup.txt` | native モード (1 行に 1 コマンド) |
| 2 | `startup.qax` | native モード (記録した操作の再生 → [操作の記録と再生](actions.md)) |
| 3 | `startup.pml` | [PyM console](plugins/console/pymconsole.md) |
| 4 | `startup.cxc` | [ChX console](plugins/console/chx_console.md) |

- 実行するのは起動ごとに 1 回だけです。あとから Console のプラグインを無効にして有効に戻しても、
  実行し直しません。
- **1 つのファイルが 1 回の Undo にまとまります** (`startup.qax` は、記録された操作ごとに 1 回の Undo です)。
- ファイルの中の相対パスは、そのファイルのあるフォルダ (`~/.cuemol`) から解決します。
- エラーでファイルの実行が止まっても、残りのファイルは実行します。
- 実行した内容と結果は、Console に `[startup] ` を付けて表示されます。
- **Console** プラグインが無効のときは、どのファイルも実行しません。**PyM console** や
  **ChX console** が無効のときは、そのファイル (`startup.pml` / `startup.cxc`) を飛ばし、
  Console に `[startup] startup.cxc skipped (the console dialect for .cxc files is off)` のように表示します
  (→ [プラグイン](plugins/index.md))。
- OS から開いたファイル (ダブルクリックやドラッグ &amp; ドロップ) と、[tritium_cli](plugins/console/cli.md) から
  送ったコマンドは、起動スクリプトが終わるまで待ってから実行されます。

### 実行中の表示と中止

起動スクリプトの実行中は、ステータスバーに **Startup 1/3** のような項目が表示されます。
クリックすると **Startup Scripts** のポップオーバーが開き、ファイルごとの状態
(Waiting / Running / Done / Failed / Stopped / Skipped / Not run) が表示されます。
**Stop** を押すと、実行中のファイルを止め、残りのファイルも実行しません
(Console の **Stop** でも同じです)。

すべてのファイルが成功すると、項目は消えます。失敗したとき (赤) や中止したとき (灰色) は、
ポップオーバーを開いて閉じるまで残ります。

!!! info "撮影予定"

<!-- TODO(screenshot): ステータスバーの Startup の項目と、Startup Scripts のポップオーバー -->

## スタイルファイル

`~/.cuemol/styles/` に置いた `.xml` ファイルを、起動時に
[スタイル](styles.md)のファイルとして読み込みます。

- ファイル名の順に読み込みます。読み込んだスタイルセットは読み取り専用です。
- 同じスタイルが複数の場所で定義されているときは、GUI で設定した値 (`user_styles.xml`) が
  最も優先され、次にこのフォルダのファイル (ファイル名が後ろのものほど優先)、最後に
  CueMol3 の組み込みのスタイルです。
- ルートの `<styles id="...">` に id が無いファイル、id が `user` のファイル、読み込みに失敗した
  ファイルは読み込みません (この場合、画面にはメッセージは出ず、ログにだけ記録されます)。

## 例: 読み込んだ分子の色のパレットを変える

CueMol3 の見た目のシーンでは、読み込んだ分子に Okabe-Ito のパレットの色が 1 色ずつ付きます
(→ [Coloring](coloring.md#paint))。別のパレットを使いたいときは、次のファイルを
`~/.cuemol/styles/palette.xml` として置き、CueMol3 を起動し直します。

```xml
<?xml version="1.0" encoding="utf-8"?>
<styles id="my_palette">
  <palette id="default_paint" value="tolbright"/>
</styles>
```

`value` には次のテーマ名を指定します。Color パネルの Paint coloring のサブメニューに並ぶテーマと
同じものです。

| テーマ名 | メニューでの名前 |
|---|---|
| `okabeito` | Okabe-Ito (既定) |
| `tolbright` / `tolvibrant` / `tolmuted` / `tollight` | Tol bright / Tol vibrant / Tol muted / Tol light |
| `brewerset2` / `brewerdark2` | Brewer Set2 / Brewer Dark2 |
| `tableau10` | Tableau 10 |

- 変わるのは、これから読み込む分子の色だけです。すでに塗ってある分子や、保存したシーンの分子の色は
  変わりません (使った色はシーンに保存されています)。
- 指定したテーマは、Paint coloring のサブメニューの先頭に並びます。
- [Legacy mode](scene.md#compatibility) のシーンでは、パレットによらず CueMol2 の 4 色で塗られます。
- 元に戻すには、ファイルを削除して CueMol3 を起動し直します。

## 辞書に無い残基の結合の距離

リガンドなど、CueMol3 が結合の辞書 (トポロジー) を持っていない残基では、残基の中の結合を
原子間の距離で決めます。その距離の上限を、`~/.cuemol/toppar/` に置いた `.xml` ファイルで変更できます。
3.0.10.586 で加わりました。

```xml
<?xml version="1.0"?>
<toppar>
  <autobond>
    <!-- class pair: h / light / heavy / other -->
    <maxdist class1="light" class2="light" value="1.7"/>
    <!-- element pair: takes precedence over the class pair -->
    <maxdist elem1="C" elem2="S" value="1.9"/>
    <maxdist elem1="Zn" elem2="*" value="0"/>
  </autobond>
</toppar>
```

2 つの原子は、その組の `maxdist` より近いときに結合します。`value="0"` にすると、その組は結合しません。
組は、元素の分類 (`class1` / `class2`) か元素記号 (`elem1` / `elem2`) で指定します。
元素記号の片方は `*` (任意の元素) にできます。

| 分類 | 元素 |
|---|---|
| `h` | H |
| `light` | B / C / N / O / F |
| `heavy` | Si / P / S / Cl |
| `other` | Cl より重い元素 (金属など) と、元素が不明の原子 |

設定しないときの上限は次のとおりです。ファイルには、変更したい組だけを書きます。

| 分類の組 | 上限 (Å) |
|---|---|
| `h` と `h` | 0.9 |
| `h` と `light` | 1.2 |
| `h` と `heavy` / `h` と `other` | 1.4 |
| `light` と `light` | 1.6 |
| それ以外 | 2.3 |

- 1 つの原子の組に複数の行が当てはまるときは、書いた順ではなく、より具体的な行が使われます。
  元素記号の組、片方が `*` の組、分類の組、組み込みの上限の順です。たとえば `Zn` と `*` を `0` にして
  `Zn` と `S` だけを `2.6` にすることができます。
- ファイルは起動時に 1 回、ファイル名の順に読み込みます。同じ組を複数回書いたときは、後に読んだ値が
  使われます。変更を反映するには、CueMol3 を起動し直します。
- 誤りのある行や読み込めないファイルは、ログに記録して飛ばします。
- 結合はシーンファイルに保存されず、読み込むたびに決め直します。設定を変えると、同じシーンファイルでも
  これらの残基の結合が変わります。
- 残基と残基のあいだの結合の判定は、この設定の対象ではありません。
- この設定を変更する GUI はありません。ファイルを置かなければ、これまでと同じ結合になります。

## 関連項目

- [Console](plugins/console/index.md) / [PyM console](plugins/console/pymconsole.md) /
  [ChX console](plugins/console/chx_console.md)
- [操作の記録と再生](actions.md)
- [スタイル](styles.md)
- [プラグイン](plugins/index.md)

---

*確認対象: CueMol3 3.0.10.586*
