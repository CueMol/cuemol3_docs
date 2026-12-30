---
name: sync
description: Use when the user asks to bring this documentation up to date with CueMol3 (e.g. "同期して", "ドキュメントを同期", "cuemol2 と同期", "sync the docs", "<version> を反映して", after a new CueMol3 release). Runs the whole update: reads the cuemol2 changes since the last sync, fixes the pages the changes made wrong, updates footers, adds the release to the release history, moves the one-line installer's entry script to the new release, updates the sync record, and writes the sync report. Does NOT push or merge.
---

# 同期: CueMol3 の変更をドキュメントに反映する

cuemol2 リポジトリ (`~/proj64/cuemol2`) の前回同期からの変更を、このサイトに反映する一連の作業。
**規則の正本は `CLAUDE.md`** で、この skill は手順の順番と、各段階で使うコマンドをまとめたもの。
始める前に `CLAUDE.md` を通読すること (「役割分担」と「ドキュメント更新の手順」の禁止事項が最重要)。

進める間、判断がつかない点は作業を止めずに「要判断」として控え、最後の同期レポートに挙げる。

## 0. 始める前に

```bash
git status --short            # 作業ツリーが汚れていたら、ユーザーに確認する
git checkout main && git pull
git -C ~/proj64/cuemol2 fetch --tags origin
```

- **どこまで反映するか**を決める。ユーザーが版を指定していればその tag、していなければ cuemol2 の
  最新の release の tag (`git -C ~/proj64/cuemol2 tag --sort=-creatordate | head -1`)。開発中の
  `develop` の先頭を反映するのは、ユーザーがそう指示したときだけ。
- **どこから**: `CLAUDE.md` 末尾の「同期記録」の、いちばん新しい「前回同期」の cuemol2 の hash。
- その 2 つが同じなら、反映するものは無い。そう報告して終わる。
- branch を切る: `git checkout -b docs/sync-<version>` (例 `docs/sync-3.0.12.593`)。

## 1. 差分を読む

```bash
cd ~/proj64/cuemol2
git log --oneline <前回の hash>..<今回の tag> | wc -l
cat docs/release_notes/<今回の tag>.md          # まず release note。何が変わったかの地図になる
git log --pretty='%s' --merges <前回の hash>..<今回の tag>
git diff <前回の hash>..<今回の tag> --stat -- docs/migration/ tritium/react-gui/src/shared/
```

- 間に複数の release があれば、それぞれの `docs/release_notes/v*.md` を読む。
- release note と PR の題名から「ユーザーの操作や見え方が変わる変更」を拾い、それぞれについて
  **tritium のソースで裏を取る** (メニューは `tritium/react-gui/src/shared/menuTemplate.ts` と
  `menuActionMap.ts`、コマンドはその登録箇所)。release note や mapping の記述をそのまま写さない。
- 差分が大きいときは、領域ごと (メニュー / インスペクタ / レンダリング / console など) に subagent へ
  調査を分けてよい。結論 (何が変わったか、根拠の file と行) だけを受け取る。

## 2. ページを直す

- 変更ごとに、このサイトで該当する記述を探す (`grep -rn '<メニュー名や設定名>' docs/ja/`)。
- **事実が変わった箇所だけ**を、Edit で最小限に直す。規則は `CLAUDE.md` の「ドキュメント更新の手順」の 2:
  全面書き換え (Write) の禁止、文体を変えない、`<!-- keep -->` の段落は触らず報告する、
  意図的な省略か obsolete か判断できなければ直さず「要判断」に挙げる。
- 新しい機能でページや節を足すときは、近くのページの構成と文体に合わせる。スクリーンショットが
  要る所は `TODO(screenshot)` を置き、残件として報告する。
- 直した 1 件ごとに、同期レポート用に控える: ページ / 旧記述の要旨 → 新しい事実 / 根拠 (cuemol2 の file か PR)。

## 3. フッタ

直したページの末尾のフッタを、今回の版に更新する (`CLAUDE.md` の「ページ末尾のフッタ」)。
旧書式のページは、直したページだけ新書式に移す。直していないページのフッタには触らない。

## 4. 更新履歴

`docs/ja/releases.md` に、反映した release ごとにエントリを足す。載せる基準、分量の目安、6 本目を
足すときのアーカイブへの移し方と版番号 3 か所の直し方は、`CLAUDE.md` の「更新履歴 (releases.md) の運用」。
日付は release の日付 (`gh release view <tag> -R CueMol/cuemol3 --json publishedAt`)。

## 5. インストーラの入口 (`docs/install.sh`)

`https://cuemol.org/install.sh` はこのサイトの `docs/install.sh` に転送され、そこに書かれた
`CUEMOL_TAG` の release がインストールされる (cuemol2 の `docs/architecture/install-sh.md` §7)。
新しい release を配るには、この 1 行を書き換える。

```bash
gh release view <今回の tag> -R CueMol/cuemol3 --json assets --jq '.assets[].name'
```

- **次の 7 つが全部載っているときだけ**、`docs/install.sh` の `CUEMOL_TAG=` をその tag に書き換える:
  `CueMol3-<版>-macOS-arm64-Installer.dmg`、`cuetty-<版>-linux-x64.tar.gz`、
  `tritium_cli-<版>-linux-x64.tar.gz`、その 3 つそれぞれの `.sha256`、`install.sh`。
- 1 つでも欠けていたら (どれかの build が落ちた release)、**書き換えない**。インストーラは前の版を
  配り続けるだけで、問題は無い。欠けていたものを同期レポートに書く。
- `FIRST_TAG` は書き換えない (`install.sh` を添付した最初の release を指す、固定の値)。
- **初回だけ** (`docs/install.sh` がまだ main に無いとき): 入口は branch `feat/install-sh-entry` に
  書いてある。上の 7 つが揃った最初の release の同期で、その branch を今回の branch に取り込み
  (`git merge feat/install-sh-entry`)、`CUEMOL_TAG` と `FIRST_TAG` の**両方**をその release の tag に
  する。揃う release が出るまでは取り込まない (入口が無い間、`https://cuemol.org/install.sh` は 404 で
  止まるだけ)。同じ同期で、下の「初回だけ: 利用者向けの案内」も書く。
- 書き換えたら、その release の本体が動くことを、作業用ディレクトリに入れて確かめる:

  ```bash
  w=$(mktemp -d)
  CUEMOL_APP_DIR=$w/Applications CUEMOL_BIN_DIR=$w/bin bash docs/install.sh \
    && "$w/bin/tritium_cli" --version
  rm -rf "$w"
  ```

  (macOS では約 220 MB の dmg を落とす。CueMol3 が動いていても、置き先が別なので止めなくてよい。)
- `docs/install.sh` に `CUEMOL_TAG` 以外の変更は入れない。インストール手順のページ
  (`install/*.md`) の記述がインストーラの挙動と食い違ったら、それは 2 のページ修正として扱う。

### 初回だけ: 利用者向けの案内

入口を取り込む同期で、`docs/ja/install/` のページに 1 行でのインストールを載せる (既に載っていれば
この節は飛ばす)。挙動の正本は cuemol2 の `docs/architecture/install-sh.md`。書くこと:

- 1 行のコマンド:
  `curl --proto '=https' --tlsv1.2 -fsSL https://cuemol.org/install.sh | bash`
- 何が入るか。macOS (Apple Silicon) はアプリと `tritium_cli`、Linux (x86_64) は `cuetty` と headless の
  `tritium_cli` の両方で、`CUEMOL_COMPONENTS` で絞れる。
- 環境変数 (`CUEMOL_VERSION`、`CUEMOL_COMPONENTS`、置き先の変数。install-sh.md §2)。
- 更新は、macOS はアプリの自動アップデート、Linux は同じコマンドの再実行。
- uninstall の仕方 (macOS はアプリとリンク、Linux は入れたディレクトリとリンクを消す)。
- macOS では Gatekeeper の確認が入らないこと (ブラウザで dmg を落とした場合と違う)。
- `curl | bash` の前提をそのまま書く: 配布元を書き換えられる人は利用者の機械でコードを動かせる。
  チェックサムは破損しか検出しない (install-sh.md §4)。
- 中を見てから入れたい人向けに、`cuemol.org` を通らない入り方: release の `install.sh` を直接落として
  読み、`CUEMOL_VERSION=<tag> bash install.sh` を実行する。

デプロイの後に、手順 10 の 1 行のコマンドを必ず 1 回流す (初回は、頼まれるのを待たずにユーザーに提案する)。

## 6. 英語版

`CLAUDE.md` の「英語版の運用」のとおり、**同期では `docs/en/` を触らない** (ユーザーが同じ PR に
入れるよう指示したときだけ追随させる)。`task i18n:status` の結果 (stale の件数とページ) を控える。

## 7. 確認

```bash
task check          # strict build、画像のサイズ、用語 (check:text は参考情報)
```

strict build が通らないものは直す。`check:text` の指摘は、今回触った行に限って確かめる。

## 8. 同期記録

`CLAUDE.md` 末尾の「同期記録」に、既存のエントリと同じ書式で 1 件足す: 日付、cuemol2 の hash と tag、
CueMol3 の版、反映した内容の要約、ユーザーの判断で書かなかったものとその理由、未着手の残件、
「次回はこの hash から差分確認を行う」。

## 9. コミットと同期レポート

- コミットする (push はしない)。メッセージは既存の履歴の書き方に合わせる。
- 同期レポートを作業報告として書く。ユーザーはこれを軸に diff を見る:
  1. 反映した範囲 (cuemol2 の hash / tag、release の版)。
  2. **事実起因の書き換え**: 1 件ずつ「ページ / 旧記述の要旨 → 新しい事実 / 根拠」。
  3. **要判断**: 直さずに残した箇所を、同じ形式で。
  4. 更新履歴に載せたもの、基準により載せなかった主なもの。
  5. **インストーラの入口**: `CUEMOL_TAG` を書き換えたか (どの tag からどの tag へ、試した結果)。
     書き換えなかった場合は、欠けていたアセット。
  6. 残件 (`TODO(screenshot)` など)。
  7. `task i18n:status` の結果を 1 行。

## 10. ここで止まる

**push と main への merge はしない。** main への push は即デプロイされるので、ユーザーが diff を
確認してから。ユーザーが push を指示したら、PR を作る (`check.yml` の strict build が走る)。

入口の tag を書き換えた同期が main に入ってデプロイされた後、ユーザーに頼まれたら、転送と入口を
実物で 1 回確かめる:

```bash
w=$(mktemp -d)
curl --proto '=https' --tlsv1.2 -fsSL https://cuemol.org/install.sh \
  | CUEMOL_APP_DIR=$w/Applications CUEMOL_BIN_DIR=$w/bin bash
"$w/bin/tritium_cli" --version; rm -rf "$w"
```
