# キーボードショートカット

CueMol3 で使えるキーボードショートカットの一覧です。
macOS では ++cmd++、Windows / Linux では ++ctrl++ に読み替えてください。

!!! note "キーバインドは変更できません"
    現在のバージョンでは、ショートカットキーをユーザーが変更する機能はありません
    (→ [機能の統合・改名・廃止](../changes/features.md))。

## ファイル操作

| 操作 | ショートカット |
|---|---|
| New Tab | ++cmd+t++ |
| Open File... | ++cmd+o++ |
| Open Scene... | ++cmd+shift+o++ |
| Close Tab | ++cmd+w++ |
| Reload Scene | ++cmd+r++ |
| Save Scene | ++cmd+s++ |
| Save Scene As... | ++cmd+shift+s++ |

→ [File メニュー](../menu/file.md)

## 編集

| 操作 | ショートカット |
|---|---|
| Undo | ++cmd+z++ |
| Redo | ++ctrl+y++ (Windows / Linux)<br/>++cmd+shift+z++ (macOS) |
| Cut | ++cmd+x++ |
| Copy | ++cmd+c++ |
| Paste | ++cmd+v++ |
| Select All | ++cmd+a++ |

Cut / Copy / Paste は、フォーカスのある場所によって対象が変わります。
テキスト入力欄では入力中のテキスト、シーンツリーではノード、Color パネルの
Paint 表では表の行に作用します。Actions ビューの History パネルでは、Copy が選んだ
ステップの操作をコマンドとしてコピーします。

++cmd+z++ (Undo) も同じくフォーカスのある対象に作用します。

++cmd+a++ (Select All) は、入力欄にフォーカスがあればその中のテキストを、なければアクティブな選択可能領域 (Output パネルのログなど) を全選択します。

→ [Edit メニュー](../menu/edit.md)

## 設定・終了

| 操作 | ショートカット |
|---|---|
| Preferences... (macOS) | ++cmd+comma++ |
| Options (Windows / Linux) | ++ctrl+k++ |
| Quit (Windows / Linux) | ++ctrl+q++ |
| Quit CueMol3 (macOS) | ++cmd+q++ |

## ツールパレットの切り替え

分子ビュー左端のツールパレットは、単独のアルファベットキーで切り替えることができます。
テキスト入力欄にフォーカスがあるときや、修飾キーを押しているときは働きません。

| ツール | キー |
|---|---|
| Navigate | ++n++ |
| Rect Select | ++b++ |
| Lasso | ++l++ |
| Distance | ++d++ |
| Angle | ++a++ |
| Torsion | ++t++ |
| Add Bond | ++e++ |

→ [ツールバーとツールパレット](../ui/toolbar-tools.md)

## 表示の切り替え

| 操作 | ショートカット |
|---|---|
| Tool palette (ツールパレットの折りたたみ) | ++cmd+shift+p++ |

→ [View メニュー](../menu/view.md#ツールパレット)

## その他

| 操作 | キー |
|---|---|
| シーンツリー・Camera パネルで選択した行を削除 | ++delete++ / ++backspace++ |
| 名前の変更を始める (シーンツリー・Camera パネル・Paint の表) | ++f2++ |
| メニューを閉じる (Windows / Linux のメニューバー) | ++escape++ |

マウス・トラックパッドによる視点操作は
[マウス・トラックパッド操作](../ui/mouse-input.md) を参照してください。

## 関連項目

- [メニューリファレンス](../menu/index.md)
- [ツールバーとツールパレット](../ui/toolbar-tools.md)
- [マウス・トラックパッド操作](../ui/mouse-input.md)

---

*確認対象: CueMol3 2.4.0.546*
