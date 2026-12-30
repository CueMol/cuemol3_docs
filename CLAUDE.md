# CLAUDE.md — cuemol3_docs

CueMol3 (tritium) のユーザードキュメントサイト (mkdocs-material、ja 主導 + en fallback)。

## 役割分担 (最重要)

**「事実」と「表現」で正本を分ける。**

- **事実 (ソフトウェアの実際の挙動) の正本は cuemol2 リポジトリ**
  (`~/proj64/cuemol2` の `tritium/` ソースと `docs/migration/`)。
  ユーザーが書いた文章であっても、現在の実装と食い違っていれば **obsolete であり、書き換える**。
  古い記述を「ユーザーの文章だから」と放置してはならない。
- **表現 (言い回し・文体・構成・訳語の選択) の正本はこのリポジトリ**。
  事実の変更に必要な範囲を超えて書き直さない。書き換えるときも前後の文体・トーンに合わせる。
- mapping (`docs/migration/mapping/`) は実装より古いことがある。記述の根拠は必ず
  tritium のソース (`menuTemplate.ts` / `menuActionMap.ts` / コマンド登録) で裏取りする。

## ドキュメント更新の手順 (cuemol2 側の開発進行を反映するとき)

この手順は skill `sync` (`.claude/skills/sync/SKILL.md`) が順番どおりに実行する (「同期して」で起動)。
規則の正本はこのファイルで、skill は各段階のコマンドと、下の 5 (インストーラの入口) の詳細を持つ。

1. 下記「同期記録」のコミットから現在までの差分を確認する:
   `git -C ~/proj64/cuemol2 diff <前回同期hash>..HEAD -- docs/migration/ tritium/react-gui/src/shared/`
2. **事実が変わった箇所だけ**を特定し、該当ページに **Edit による最小限の修正**を行う。
   - 記述が実装と**明確に矛盾**している場合は、ユーザーの文章でも書き換える (obsolete の解消)。
   - **意図的な簡略化・省略なのか obsolete なのか判断がつかない**場合は書き換えず、
     同期レポート (下記) に挙げてユーザーの判断を仰ぐ。
   - ページ・節の全面書き換え (Write による上書き) は禁止。
   - 事実の変更に必要な範囲を超えて、既存の文章表現・語順・文体・構成を変えない。
     誤字や表現の「改善」はしない (それはユーザーの領分)。
   - 直前の行に `<!-- keep -->` コメントがある段落・表は書き換え禁止。
     矛盾を見つけた場合はレポートで指摘するに留める。
3. 修正したページ末尾のフッタを更新する (書式は下記「ページ末尾のフッタ」を参照)。
4. 更新履歴 (`docs/ja/releases.md`) にエントリを足す (書式と載せる基準は下記
   「更新履歴 (releases.md) の運用」を参照)。
5. **インストーラの入口** (`docs/install.sh`) の `CUEMOL_TAG` を、反映した release の tag に書き換える。
   その release に dmg、2 つの Linux tarball、それぞれの `.sha256`、`install.sh` が揃っているとき
   だけ。欠けていれば書き換えず、同期レポートに書く (前の版が配られ続けるだけで問題ない)。
6. 下記の同期記録を更新する。
7. **同期レポート**を書く (PR の説明、または作業報告)。事実起因の書き換えは 1 件ずつ
   「ページ / 旧記述の要旨 → 新しい事実 / 根拠 (cuemol2 側の変更)」の形式で列挙する。
   判断を保留した箇所も同じ形式で「要判断」として挙げる。
   インストーラの入口を書き換えたか (書き換えなかった理由) も 1 行入れる。
   ユーザーはこの一覧を軸に diff をレビューする。
8. 変更は**ブランチで行い、ユーザーが diff を確認してから** main へ。push はユーザーの確認後
   (main への push は即デプロイされる。PR には check.yml の strict build が走る)。

## 更新履歴 (releases.md) の運用

リリースが週 1 本のペースで続くため、放っておくと 1 ページが際限なく伸びる。
次の 2 つで抑える。

### 載せる基準 (何を書かないか)

**書くのは、ユーザーの操作や見え方が変わるものだけ。** 次は書かない
(マニュアル本体に書かないのと同じ基準を、更新履歴にも適用する)。

- **不具合修正**。「本来こう動くはずのものが動くようになった」類は、直った先の
  動作をマニュアルが既に書いているので、更新履歴にも載せない。更新履歴に書くのは
  **新機能と重大な不具合の修正**が主 (ユーザー指示、3.0.7.578 の同期)。Console の引数の書き方や
  出力の細かい改善も書かない。
- **内部的な改善・リファクタリング**。メモリ使用量の削減、クラッシュの回避、
  UI の文字サイズ、入力欄の細かい挙動など、読み手が何かする余地が無いもの。

判断がつかないものは書かずに同期レポートへ挙げ、ユーザーの判断を仰ぐ。
1 リリースあたり 3〜5 節・60〜90 行が目安。

### ページを分ける

`docs/ja/releases.md` には**直近 5 リリース**だけを置く。6 本目を足すときに、
いちばん古いエントリを `docs/ja/releases-archive.md` (過去のリリース) の先頭へ
**そのまま移す** (本文は書き換えない)。あわせて `releases.md` の版番号を 3 か所直す。

- 冒頭の「直近の 5 リリースを載せています」に続く、アーカイブへの案内
- 末尾の「<version> 以前のリリースは…」
- `## 関連項目` のアーカイブへのリンクの説明

`releases-archive.md` は nav に登録済みなので、ファイルを増やす必要はない。

アーカイブ側はさらに伸びるが、こちらは引くためのページなので許容する。

## ページ末尾のフッタ

実装状況に追随するページは、末尾に確認対象のバージョンを記載する。

```
*確認対象: CueMol3 <version>*
```

`<version>` は cuemol2 の `src/_version.h` の `QM_VERSION` (例: `2.3.7.489`)。
CI の配布物名 (`CueMol3_<version>_mac_arm64`) および **Help &gt; About CueMol3** の
Version 表示と同じ値なので、ユーザーは手元のビルドと直接照合できる。

- **この書式に移行済みのページを修正したときは、そのページのバージョンを
  修正時点の `QM_VERSION` に更新する。**
- 旧書式 (`*最終確認: <日付> / 確認対象: 開発版 (tritium)*`) のページが残っている。
  移行はページを修正する機会に行い、**一括置換はしない**。修正しないページの
  フッタには触れない。

## 英語版の運用

英語版 (`docs/en/`) は日本語版の翻訳。ページの作り方・出典マーカー・訳語表は README.md の
「英語版」を参照。

- **英語版で事実を足さない・省かない**。翻訳中に日本語版の事実の誤りに気づいたら、
  英語版で直さずに報告する (日本語版を直すのが先)。
- **cuemol2 との同期作業では英語版を触らない**。同期レポートの末尾に
  `task i18n:status` の結果 (stale の件数とページ) を 1 行添える。
- 英語版の追随は別の PR でまとめて行い、追随したページの出典マーカーの hash を更新する。
- `<!-- keep -->` は日本語版の段落にだけ効く。英語版の対応する段落は日本語版に合わせて訳し直してよい。
- 訳済みページは mkdocs.yml の en の `nav` に載せる。未訳ページは載せない
  (英語サイトの nav に日本語ページが並ぶため)。
- 英訳の進捗: はじめに・インストール・画面構成 (`ui/*`)・メニュー (`menu/*`)・
  チュートリアルの目次と基本チュートリアル (`tutorials/index.md`, `tutorials/basic/*`)・
  リファレンスの中核 (`reference/index.md`, selection / color-syntax / coloring /
  `reference/renderers/*` 全ページ / rendering / settings / shortcuts) まで
  (2026-10-25、日本語版 `e4bd8cd`)・プラグイン (`reference/plugins/**`)・ツール
  (`reference/tools/*`)・応用チュートリアル (`tutorials/*`) (日本語版 `773364a`)・残りの
  リファレンスと `changes/*` (日本語版 `570ee02`)。**更新履歴 (`releases.md` /
  `releases-archive.md`) 以外の全ページが訳済み** (2026-10-25)。更新履歴は訳さない。
  以後は `task i18n:status` の stale を別 PR でまとめて追随させる。追随は該当ページの
  日本語版の差分 (`git diff <マーカーの hash>..HEAD -- docs/ja/<path>`) を英語版に反映し、
  マーカーの hash を更新する (全面的な訳し直しはしない)。
  2026-11-26 (日本語版 `f8502b6`) に、その後に新設した 9 ページ (`reference/get-pdb.md` /
  `cuetty.md` / `dotfiles.md` / `save-scene.md` / `animation/rockspin.md` /
  `plugins/console/chx_console.md` / `ui/bottom-panels/{sequence,trajectory,animation}.md`) を訳し、
  `ui/bottom-panels/index.md` を分割に追随させた。これらから英語版の `camera.md#__current` と
  `scene.md#compatibility` へのアンカーは、両ページの追随までは解決しない (build の INFO に出る)。
  続いて ui / install / menu / getting-started / tutorials / changes の stale 27 ページを追随させた
  (マーカー `c730ead`)。日本語版で文末に「。」を付けた表のセル・箇条書きには、英語版でも
  ピリオドを付けた (表の行と箇条書きを日本語版と順に対応させて機械的に揃えた)。
  最後に reference の stale 36 ページを追随させ (マーカー `d6bebaf`。camera / coloring / material /
  scene は全面的に訳し直した)、定義リストのピリオドも同じ方法で揃えた。これで**更新履歴以外の
  全ページが日本語版 `d6bebaf` に追随済み** (2026-11-26)。
- 2026-11-27 (日本語版 `dcf70c1`) に、目的別の新しい 6 本を訳し、チュートリアルの階層化・冒頭の
  「このチュートリアルについて」(`About this tutorial`)・「同じことをコマンドで」(`The same with commands`) に
  追随させた。stale は 0 件。en の nav の表示名は 1 行に収まる名詞句にしている (`Ligand binding site` など)。
- 2026-11-28 に、3.0.7.578 の同期 (日本語版 `53a8286`) の 14 ページに追随させた (stale 0 件)。density-map の
  `2-redrawn.webp` は参照が無くなったので削除した (manifest からも外した)。
- 2026-12-10 に、3.0.8.583 と 3.0.9.585 の同期 (日本語版 `976a0af`) の 25 ページに追随させ、`reference/pymol-session.md` を
  訳した (en の nav は qsc-format の次、`PyMOL sessions (.pse)`)。stale 0 件。日本語版の `## スラブの断面のふた (Slab caps)`
  (`renderers/common.md`) は en では `## Slab caps` (`#slab-caps`) にした。
- 2026-12-20 に、3.0.10.586 の同期 (日本語版 `8419f7b`) の 19 ページに追随させた (stale 0 件)。日本語版の
  `## 主鎖のつながりの判定 (Link mode)` (`renderers/common.md`) は en では `## Link mode` (`#link-mode`)、
  `## 視点の移動のアニメーション` (`ui/mouse-input.md`) は `## Animated view changes`、`## 辞書に無い残基の結合の距離`
  (`dotfiles.md`) は `## Bond distances for residues not in the dictionary` にした。
- 2026-12-30 に、3.0.11.592 の同期 (日本語版 `d8bd85c`) の 19 ページに追随させ、`reference/topology.md` を訳した
  (en の nav は `~/.cuemol` の前、`Residue dictionary (topology)`)。stale 0 件。ユーザー指示により、同期と同じ PR に入れた。
  日本語版の `## Renderer を切る面 (Clip plane)` (`renderers/common.md`) は en では `## Clip plane of a Renderer`、
  `### ぼかしとシャープ化 (Filter)` (`objects/densitymap.md`) は `### Blurring and sharpening (Filter)` にした。
  参照が無くなった `cryoem-map/2-level-mode.webp` は削除した (manifest からも外した)。
- 新しい日本語ページを足したら、英語版も同じ PR か次の追随 PR で訳し、en の nav に載せる
  (`task i18n:status -- -v` の untranslated に出る)。

## 同期記録

- 前回同期: 2026-08-10 / cuemol2 コミット: `d4c35ba9e9ca` (branch: feat/app-icon-refresh)
- 追加反映: 2026-08-10 / cuemol2 `b706529c` (branch: develop) + **未コミットの作業ツリー変更**
  (object Save File As の改良: `listSavableObjects` / `saveWriterName`)。
  次回同期時、この変更がコミットされたら通常の差分確認に含めること。
- レンダリング系のみ反映: 2026-08-16 / cuemol2 `41effb33` (branch: develop) /
  umbreon `169ab1c` (branch: main) / CueMol3 `2.3.7.489`。
  Umbreon を既定バックエンドとする記述への更新。**レンダリング以外の差分は未確認**なので、
  次回はこの hash ではなく `b706529c` から通常の差分確認を行うこと。
- 前回同期: 2026-08-26 / cuemol2 `f252c4eacb0f` (branch: develop) / CueMol3 `2.3.10.504`。
  `b706529c..f252c4ea` の tritium 差分を全件確認した (リリースノート
  `docs/release_notes/v2.3.10.504.md` を含む)。次回はこの hash から差分確認を行う。
  **未着手の残件**: 新規・改稿したページのスクリーンショット (`TODO(screenshot)` のまま)、
  および docs-verify の spec 追加 (NPR / 分子表面ダイアログ)。
- 前回同期: 2026-08-28 / cuemol2 `21990220` (branch: develop) / CueMol3 `2.3.11.507`。
  リリース v2.3.11.507 を更新履歴 (`docs/ja/releases.md`) に反映し、実装と食い違って
  いた記述を修正した (gpu_mapmesh の新規作成可否とプロパティセクション、シーンツリーと
  Paint デッキの複数選択、AO プリセットの半解像度、内容によるファイル形式の判別)。
  次回はこの hash から差分確認を行う。
  **cryo-EM マップモードはユーザー判断により `TODO(content)` 止め** (Map type /
  Region / Level of detail / LoD budget / Refine on zoom / Subsample)。仕様が動く
  可能性があるため、リファレンスとチュートリアルには本文を書いていない。
  **未着手の残件**: 上記 cryo-EM マップモードの記述、スクリーンショット、
  docs-verify の spec 追加 (NPR / 分子表面ダイアログ)。
- 前回同期: 2026-08-31 / cuemol2 `5186111d` (branch: develop) / CueMol3 `2.3.12.517`。
  リリース v2.3.12.517 を更新履歴 (`docs/ja/releases.md`) に反映した。ユーザー指示により
  **項目は絞った** (4 節)。実装と食い違っていた記述を修正した (New Renderer に
  disorder / atomintr が並ぶようになった、インスペクタの Renderer 種類ごとの
  専用セクションが全種類に揃った、Renderer 行へのペースト、Scene メニューの色見本と
  カラープルーフィングのチェック)。数値のドラッグ入力の操作方法を
  `docs/ja/ui/inspector.md` に追加した。次回はこの hash から差分確認を行う。
  **cryo-EM マップモードは保留を解除し、ユーザー指示により簡潔な記述にとどめた**
  (Map type / Region / Level of detail / LoD budget / Refine on zoom / Subsample)。
  GUI が固まったら詳しく書く。`TODO(content)` は 6 か所すべて解消済み。
  **`cap_mode` (等値面の縁の閉じ方、2.3.12.517 の新設定) はユーザー判断により書かなかった。**
  isosurf 専用で、tritium の Properties タブに行が無く Generic タブからしか触れないため
  (`src/modules/xtal/MapSurfRenderer.qif:45-55`)。GUI に行が付いたら書くこと。
  **未着手の残件**: スクリーンショット、docs-verify の spec 追加
  (NPR / 分子表面ダイアログ / 密度マップ)。
- 前回同期: 2026-09-06 / cuemol2 `aeacb41f` (branch: develop) / CueMol3 `2.3.13.523`。
  リリース v2.3.13.523 を更新履歴 (`docs/ja/releases.md`) に**全面反映**した (4 節 +
  互換性の warning)。実装と食い違っていた記述を修正した (レンダリング設定のシーン保存、
  GI lighting / Lights / GI samples、Contact edges の既定 ON、Crease angle / Edge rise、
  cuetty・Python の設定、NPR Detail の保存、マップの等高線レベルの単位と Cryo-EM スタイル、
  Map type の編集場所、View after loading、Paint の Default / Molecule color と対象の追従、
  name / sel の非リセット、Scene ページの全セクション表示、APBS の Method、選択履歴の
  範囲と件数、New Tab の Scene settings、アニメーションの時刻入力)。`docs/ja/ui/inspector.md`
  に「時刻の入力」節を追加した。次回はこの hash から差分確認を行う。
  **`cap_mode` は GUI (isosurf の Cap mode 行) が付いたので書いた。**
  **`egroup` (エッジグループ名、`src/qsys/Renderer.qif:83-88`) はユーザー判断により
  書かなかった。** Generic タブからしか設定できないため。GUI に行が付いたら書くこと。
  Contact edges の互換性注意 (releases.md) にも egroup による復帰手段は書いていない。
  `docs/ja/reference/rendering.md` の Enable AO / Enable GI 行は以前から表示されていなかった
  (obsolete) ので削除した。
  **未着手の残件**: スクリーンショット、docs-verify の spec 追加
  (NPR / 分子表面ダイアログ / 密度マップ)。
- 前回同期: 2026-09-12 / cuemol2 `a4a5c193` (branch: develop) / CueMol3 `2.3.14.525`。
  `aeacb41f..a4a5c193` の差分を全件確認した (リリースノート
  `docs/release_notes/v2.3.14.525.md` を含む)。次回はこの hash から差分確認を行う。
  今回の主題は **3D ビューの当たり判定とホバー表示** (GPU ID バッファによるピッキング) で、
  `docs/ja/ui/mouse-input.md` に「ピッキングとホバー表示」節を新設した (同ページの旧書式
  フッタも移行)。`docs/ja/reference/settings.md` に GPU Picking / Hover Info /
  Hover Highlight の 3 行、`docs/ja/reference/rendering.md` に **Transparency** 節を追加。
  実装と食い違っていた記述を修正した (GI lighting の段はキーライトを動かさない、
  Lights の既定 1.3 / 0、Ambient fraction 0.6、レンダリングウィンドウが倍率と表示位置を
  保つ、分子表面の Solid coloring と `$molcol`、シーンツリーの名前変更はゆっくり 2 回
  クリックを廃止して F2 / Rename... のみ、Paint の行の編集ジェスチャとクリップボード、
  Named の先頭の `all (*)` と一覧の高さ)。
  **更新履歴 (`docs/ja/releases.md`) はユーザー指示により項目を絞った** (3 節 + warning)。
  絞って落としたもの: フォグの奥を拾わない / 右クリックメニュー中のハイライト保持 /
  ハイライトが出ない条件 / GI に戻ったとき既定の段で入り直す。いずれもリファレンスには書いた。
  **ステレオ表示には言及しなかった。** ソース上は「ステレオでは GPU pick を使わない」が
  事実だが、CueMol3 の GUI にステレオを選ぶ経路が無く (`menuTemplate.ts` の View メニューに
  項目なし、`stereoMode` / `stereoDepth` は POV-Ray 専用)、`docs/ja/menu/view.md` の
  「ハードウェアステレオは廃止されました」と矛盾するため。
  **`hover_hl_color` (ハイライトの塗り色) は書かなかった** (GUI に行が無い。`egroup` と同じ基準)。
  **Component Catalog / plugin host は `feat/tritium-plugin-host-phase0` のみで未リリース**
  なので書いていない。`2.3.14.524` は未リリースのため更新履歴は 2.3.13.523 から直接飛ばした。
  **未着手の残件**: スクリーンショット全般 (今回追加した 3D ビューのホバーの図を含む)、
  docs-verify の spec 追加 (NPR / 分子表面ダイアログ / 密度マップ / ピッキングとホバー)。
- 前回同期: 2026-09-18 / cuemol2 `af9509eb` (branch: develop) / CueMol3 `2.3.15.530`。
  `a4a5c193..af9509eb` の差分を全件確認した (リリースノート
  `docs/release_notes/v2.3.15.530.md` を含む)。次回はこの hash から差分確認を行う。
  今回の主題は **プラグイン機構**・**Camera pane (View アクティビティビュー)**・
  **dsurf2 の dsurface への統合**。`docs/ja/reference/plugins/` を新設した
  (`index.md` は本文あり、`ai-agent.md` / `pymconsole.md` は**ユーザー指示により
  今後追記する前提の骨組み**)。`docs/ja/ui/side-panels.md` に `## View` と
  `### Camera パネル` を新設し、`### View パネル`を Explorer からその下へ移した。
  `docs/ja/reference/settings.md` に **General &gt; Files** と **Plugins** を追加。
  `docs/ja/menu/view.md` に **Tool palette** を追加 (旧書式フッタも移行)。
  `docs/ja/reference/renderers/dsurface.md` にプロパティ表を書き、`dsurf2.md` は
  **案内ページに変更** (ユーザー判断。nav とリンクは残す)。
  **更新履歴 (`docs/ja/releases.md`) は 5 節 + warning** (ユーザー指示。節は
  プラグイン / 分子表面 / カメラ / 3D ビュー / 画面と操作)。
  **ユーザー指示: 不具合修正・「本来の動作が正しくなった」類は更新履歴にだけ書き、
  マニュアル本体には新機能として書かない。** これに従い、名前付き選択がどこでも
  解決するようになった件 (と入れ子参照)、空の選択での Zoom / Center、暗い背景での
  ホバー強調、IME の Enter、スタイルセット名 `user` → `style_N`、PyM console の
  map renderer、New Renderer のプリセット行の重複、カメラの死んだ `Properties` の
  削除は、リファレンス・チュートリアルに書いていない。
  **角度・二面角の「選択による定義」は書かなかった** (通常 GUI に経路が無く
  PyM console のコマンドのみ。`egroup` / `hover_hl_color` と同じ基準)。
  **dsurface の `proberad` / `cullface` / `showsel` / `target` も書いていない**
  (Properties タブに行が無く Generic タブのみ)。旧 `dsurf2.md` の note が
  `Probe radius` を共有プロパティとして挙げていたが、案内ページ化で落ちた。
  **Point density の既定 1 → 2 (/A) は更新履歴のみ** (既定値を書いているページが無い)。
  **ユーザー判断により更新履歴からも落としたもの**: 表面の頂点色のメモリ削減
  (リファクタリング)、大きな表面での異常終了の修正、画面全体の文字サイズ、
  日本語 IME の変換確定 Enter、名前付き選択が描画外でも解決するようになった件、
  空の選択での Zoom / Center (いずれも内部的な話か純粋な不具合修正で、読み手が
  何かする余地が無い)。**不具合修正は更新履歴にも載せない**のが今回確認できた基準。
  `docs/ja/ui/bottom-panels.md` のタブ表にあった「Output = ログ表示とコマンド入力」の
  「コマンド入力」は、Output にその欄が無く PyM console と紛らわしいので落とした。
  **要判断として残したもの**: Mol Struct パネルの名称 (実装は `Mol Struct`、
  ドキュメントは「Molecular structure パネル」。今回の差分ではない)、
  名前付き選択の定義方法 (Selection パネルの **Define name** ボタン) がどこにも
  書かれていないこと。
  **未着手の残件**: スクリーンショット全般 (Camera パネル / Settings &gt; Plugins /
  PyM console / AI Agent / dsurface の図を含む)、AI Agent と PyM console ページの本文、
  docs-verify の spec 追加 (NPR / 分子表面ダイアログ / 密度マップ / ピッキングとホバー)
  と、**View パネルがアクティビティビューを移ったことによる既存 spec の修正**
  (`specs/basic/loading.spec.ts` / `helpers/viewPane.ts`。ユーザー判断により今回は触っていない)。
  **`task e2e` は 2.3.15.530 のビルドでは 5 件すべてが起動の時点で失敗する**
  (`docs-verify/support/log.ts:8-13` の `READY_LINES` にある
  `CueMol2 nodejs add-on : INITIALIZED` を 60 秒待って現れない)。smoke も落ちるので
  ドキュメントとは無関係のハーネス側の問題。**これを直さないと spec による検証が
  できない**ので、次回はここから。
- 前回同期: 2026-09-29 / cuemol2 `7de1a63a` (branch: develop) / CueMol3 `2.3.20.539`。
  `af9509eb..7de1a63a` の差分を全件確認した (リリースノート
  `docs/release_notes/v2.3.20.539.md` を含む。2.3.16〜2.3.19 は未リリースなので
  更新履歴は 2.3.15.530 から直接飛ばした)。次回はこの hash から差分確認を行う。
  更新履歴は 6 本目になったので、2.3.11.507 を `releases-archive.md` へ移した。
  今回の主題は **MD トラジェクトリの大規模化**・**PyM console の拡張**・
  **AI Agent の Gemini 対応**・**新 Renderer tracestick**。
  `docs/ja/reference/renderers/tracestick.md` を新設した (nav と一覧表にも追加)。
  `docs/ja/reference/plugins/pymconsole.md` の「対応コマンド」の TODO を**ユーザー指示により
  一覧で埋めた**ほか、「スクリプトとログ」節を新設し、制限事項の obsolete な記述を直した。
  選択式の翻訳表の TODO は残っている。`ai-agent.md` に Google AI API key・パネル上端の
  Model・`capture_view` を追加した (「できること」の TODO は残っている)。
  **更新履歴の MD トラジェクトリは、ユーザー判断によりドロップ時の案内と Open File... の
  一覧の変更だけ**を載せた。遅延読み込み・メモリ上限・先読み再生・GRO 高速化は
  性能の話なので書いていない。
  **名前ラベルの `format` プロパティ (`NameLabelRenderer.qif:45-48`) は書かなかった**
  (Properties タブに行が無く Generic タブのみ。`egroup` と同じ基準)。GUI に行が付いたら書くこと。
  **`Trajectory.applyLoadSel` も書いていない** (スクリプトのみで GUI が無い)。
  **互換性の warning は書かなかった**: アニメーション中の分子の原子座標を個別に編集できなく
  なった件 (もともと動いていなかった)、トラジェクトリが xformMat を無視する件 (tritium の
  重ね合わせダイアログは以前からトラジェクトリを出していない)、座標の単精度化 (スクリプトからしか
  見えない)。
  **未着手の残件**: スクリーンショット全般 (tracestick を含む)、AI Agent の「できること」と
  PyM console の選択式の翻訳表、docs-verify の spec 追加と既存 spec の修正。
  **`task e2e` は 2.3.20.539 でも 5 件すべてが起動の時点で失敗する** (前回と同じ
  `READY_LINES` の待ちでタイムアウトする)。次回はここから。
  → **2026-11-26 に直した** (ログの文言が `nodejs add-on` → `nodejs module` に変わっていた)。あわせて 3.0 系の
  UI の変化 (フォームの id の廃止、pane のドロップダウンのネイティブメニュー化、Output が前面でない) に追随し、
  quick-tour / loading と目的別の新しい 6 本で 41 件が通る。
- 前回同期: 2026-10-10 / cuemol2 `d3a2038e` (tag `v2.3.21.544`, branch: develop) / CueMol3 `2.3.21.544`。
  `7de1a63a..d3a2038e` の差分を確認した (リリースノート `docs/release_notes/v2.3.21.544.md` を含む)。
  次回はこの hash から差分確認を行う。cuemol2 のローカル作業ツリーは古いままだったので、
  根拠は `git show d3a2038e:<path>` で取った。更新履歴は 6 本目になったので、2.3.12.517 を
  `releases-archive.md` へ移した。
  今回の主題は **外部からの操作** (PyM console → **Console** プラグインと native 方言、
  **MCP Server**、**tritium_cli**)・**ラベル**・**Color パネルの Paint 表**。
  **ユーザー判断により** `reference/plugins/console.md` (native 方言 + tritium_cli) と
  `reference/plugins/mcp-server.md` を新設し、`pymconsole.md` は「PyMOL 互換モード (Console)」の
  ページとして残した (ファイル名・既存の URL は維持)。**マニュアルでは「方言」と書かず「native モード」と書く** (PyMOL の方は 3.0.0.554 以後 **PyM console** と書く。下記) (ユーザー指示。コード側の dialect に対応。2.4.0.546 の同期で「CueMol モード」から改めた。GUI のボタン・プロンプトは今は **CueMol** / `CueMol>` なので、GUI の説明は実際の表示に合わせる。将来 GUI 側も native に変わる予定)。`reference/renderers/namelabel.md` も新設
  (name label のインスペクタページができ、`format` に GUI 行が付いたので前回の保留を解除)。
  **リリースノートとソースの食い違いはソースに従った**: `new_scene` → `create_scene`、
  `obj.rend` → `obj/rend`、native の `ray` → `render` (`ray` は PyMOL 方言)、
  CLI の PyMOL 方言プロンプトは `pymol <dir> ❯`。
  エッジラインが面を持たない Renderer (simple / trace / spline / contour / gpu_mapmesh /
  selection / unitcell / namelabel) に表示されない件を edge-lines / common / inspector /
  renderers/index に書いた (simple / trace / contour は以前から非表示だった)。
  **不具合修正としてマニュアル・更新履歴のどちらにも書かなかったもの**: Paint の Undo の
  重複行、Windows のウィンドウ表示の遅れ、レンダリングウィンドウで保存した PNG の DPI、
  クリックでホバー強調が消えない、name label のプロパティ変更での再描画、File Open で
  初めて選ぶ型の既定 Renderer (simple / contour / molsurf)、DefaultLabel のフォント名。
  **Label on top がレンダリングウィンドウ (Umbreon) で効くかは未確認**なので書いていない。
  AI Agent の「できること」の TODO は残した (ツール名の一覧は書いていない)。
  **未着手の残件**: スクリーンショット全般 (Console / MCP / namelabel を含む)、AI Agent の
  「できること」と PyMOL 互換モードの選択式の翻訳表、docs-verify の spec 追加と既存 spec の修正
  (今回もユーザー指示により e2e には触れていない)。
- 前回同期: 2026-10-17 / cuemol2 `eb1702e8` (tag `v2.4.0.546`, branch: develop) / CueMol3 `2.4.0.546`。
  `d3a2038e..eb1702e8` の差分を確認した (リリースノート `docs/release_notes/v2.4.0.546.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.3.13.523 を
  `releases-archive.md` へ移した。
  今回の主題は **US-align の重ね合わせ**・**Actions ビュー (History / Actions、qax、マクロ)**・
  **Console の zsh 化 (複数の対象とワイルドカード、補完メニュー、help、quit)**・
  **macOS の自己アップデート**・新アイコン。
  **ユーザー判断により** `reference/actions.md` (操作の記録と再生) と `install/update.md`
  (アップデート) を新設した (nav にも追加)。side-panels / settings / window-help / install には
  短い記述とリンクだけを置いた。**サイトのロゴと favicon を新アイコン
  (`tritium/react-gui/build/icon.png`) に差し替えた** (ユーザー判断)。`extra.css` の配色は変えていない。
  更新履歴は 5 節 + warning (ユーザー判断)。**MCP クライアントの登録し直し**は
  リリースノートに無いが、トークンが作り直される事実 (`main/localApi/index.ts:31-80`) から warning に入れた。
  Console の対応コマンド表は、op カタログを tsx で評価して主題ごとに取り直した。
  **書かなかったもの**: シーンツリーを上にドラッグしたときの修正、Settings の行の幅 (不具合修正・見た目)。
  **要判断として残したもの**: `pymconsole.md` の「コマンド名が確定しているときは補完せず」
  (現行ソースで裏取りできず、そのまま)、`mcp-server.md` の「Console のコマンドにあたる操作を
  すべて」(`set` / `get` は MCP に出ない。今回の差分ではない)、`releases.md` 冒頭の
  「Help &gt; About CueMol3」(macOS ではアプリケーションメニュー)。
  PyMOL 互換モードの**選択式の翻訳表を書いた** (`TODO(content)` と「準備中」を解消。根拠は
  `plugins/console/worker/dialects/pymol/sel/parse.ts` / `emit.ts` と `commands/helpers.ts` の
  `moleculeSelections`)。**AI Agent の「できること」はユーザー判断により当面更新しない**
  (MCP の方を優先)。
  **Console のページを `reference/plugins/console/` の階層にまとめた** (ユーザー判断):
  `console/index.md` (本体。旧 `console.md`)、`console/commands.md` (native モードのコマンド一覧)、
  `console/cli.md` (tritium_cli)、`console/pymconsole.md` (PyMOL 互換モード。旧 `plugins/pymconsole.md`)。
  **旧 URL (`/reference/plugins/console/` 以外の `pymconsole/` など) は変わった** (リダイレクトは無い)。
  サイト内のリンクは過去の更新履歴を含めて付け替えた。index.md には `## 対応コマンド` /
  `## ターミナルから使う (tritium_cli)` の見出しを案内として残した。
  **Tools メニューの 7 項目にツールごとのページを新設した** (ユーザー指示): `reference/tools/`
  (superpose / interaction / secondary-structure / morphing / mol-surface / surface-cutter / apbs)。
  **CueMol2 の対応ページ (`~/works/cuemol2_docs/docs/ja/cuemol2/` の MolSuperpose / IntrTool /
  Prot2ndryStr / Anim_MolMorph / MsmsMolSurface / MolSurfCut / APBS_ElePot) を元に**、ダイアログの
  ラベル・既定値は tritium のソース (`renderer/dialogs/*Dialog.tsx` と worker の services) で裏取りした。
  `menu/tools.md` の表は各ページへのリンクにし、関連ページ (molsurf / elepot / molanim / atomintr /
  ribbon) のリンクも付け替えた。`tutorials/surface-elepot.md` の「Point density の既定 1」は
  obsolete (2.3.15.530 で 2) なので直した。二次構造の **Ignore β bulge / Helix gap-fill angle の
  意味**は C++ の実装が見つからず `TODO(content)` にした。
  **開発側への指摘**: `analyze_interactions` op の既定値 (min 0 / max 4.0 / maxLabels 100 / 炭素を除く) が
  ダイアログ (2.5 / 3.5 / 30 / 炭素を含む) と違う (`catalog/ops/analysisOps.ts:22-25` のコメントは一致と書いている)。
  **未着手の残件**: スクリーンショット全般 (Actions / アップデート / Console を含む。
  `ui/main-window.webp` と `quick-tour/1-startup.webp` は下部パネルのタブの順が古い)、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e には触れていない)。
- 前回同期: 2026-10-24 / cuemol2 `bfad51d8` (tag `v2.4.1.547`, branch: develop) / CueMol3 `2.4.1.547`。
  `eb1702e8..bfad51d8` の差分を全件確認した (リリースノート `docs/release_notes/v2.4.1.547.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.3.14.525 を
  `releases-archive.md` へ移した。
  今回の主題は**性能** (tube / ribbon / cartoon / nucl の GPU メッシュとその場での更新、cartoon の
  スプラインの Reinsch 法、表面の着色の共有、Windows の clang-cl) で、react-gui の画面側の変更は無い。
  **ユーザー判断により、性能の話も更新履歴に 1 節だけ短く載せた** (2.3.20.539 の前例では書かなかった。
  主題が性能だけのリリースのため)。更新履歴は 速度 / tritium_cli の 2 節 + warning
  (dsurface の altloc、molsurf が分子の着色スキームに従う、ballstick の環の板が当たらない、
  約 2 GB を超える tube / ribbon / cartoon は描かない)。
  `reference/plugins/console/cli.md` に **npm でのインストール** (`@cuemol/tritium-cli`、
  `CUEMOL3_APP`、プロトコルの版の不一致の警告) を追加した (`tritium/cli/src/appLocator.ts` /
  `connection.ts` / `tritium_cli.ts:423-427`)。
  **書かなかったもの**: Windows の clang-cl ビルド、`coeff not found` のログ、4V6X / 3J3Q の異常終了の
  修正、molsurf のキャッシュ削除、tritium_cli のバナーのアイコン。
  **要判断として残したもの** (更新履歴の warning にだけ書き、本体には書いていない):
  `ui/mouse-input.md` の判定方式の表 (ballstick の環の板が対象外になった)、dsurface / molsurf の
  ページの別配座の扱い、cartoon ページの 2 GB の制限。
  **未着手の残件**: スクリーンショット全般、docs-verify の spec 追加と既存 spec の修正
  (今回も e2e には触れていない)。
- 前回同期: 2026-11-01 / cuemol2 `1a746bab` (tag `v2.4.2.550`, branch: develop) / CueMol3 `2.4.2.550`。
  `bfad51d8..1a746bab` の差分を全件確認した (リリースノート `docs/release_notes/v2.4.2.550.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.3.15.530 を
  `releases-archive.md` へ移した。
  今回の主題は **Get PDB の EMDB 対応とキーワード検索**・**分子ごとの既定の色 (Okabe-Ito) と細い
  ribbon / nucl**・**Console の `fetch_emdb` / `load_mmcif` と PyMOL 風の既定表示**・**Windows の
  自己アップデート**・**About の詳細化**。
  **ユーザー判断により** `reference/get-pdb.md` (PDB からの取得) を新設した (ja の nav のリファレンス、
  Tools の次)。ダイアログのラベルが変わった (`PDB Accession Code` → **PDB or EMDB ID, or keywords**、
  `Fetch coord file` → **Fetch coordinates** など) ので、quick-tour / loading / density-map /
  ribbon-figure の手順のラベルを直した。loading の「存在しない ID は Get PDB failed」は、照会で
  **No entry ... was found.** と出て取得できなくなったので直した。`docs-verify/specs/quick-tour.spec.ts` は
  本文を引用したコメントだけ追随した (セレクタは `#get-pdb-id` のまま)。
  **既定のパレットの切り替え (`<palette id="default_paint">`) はユーザー判断により更新履歴にだけ書いた**
  (GUI が無い。`coloring.md` には分子ごとの色の事実だけを書いた)。
  `reference/renderers/ribbon.md` の Default の「コイルは**太めの**チューブ」は、coil 0.35 → 0.2、
  helix / sheet 0.2 → 0.18 で差が小さくなったので、**ユーザー判断により「太めの」を削った**。
  Windows の自己アップデートに合わせて「アプリ内の更新は macOS のみ」の記述を update / window-help /
  install/index / changes/features / settings で直した。
  **書かなかったもの**: CCP4 / MRC が namdcoor と誤判別された件、マスクされた電顕マップの負の既定レベルと
  Level の範囲、数値ドラッグの端の挙動、Console の help 表の折り返し、枠付きリストのスクロール、
  Inspector の幅の行の範囲 (0〜1.5 Å / 0.01)、Electron の更新、作業記録に EMDB の取得が残る件
  (`actions.md` は op ごとに書いていない)。
  **未着手の残件**: スクリーンショット全般 (Get PDB ダイアログ。既定の色と ribbon / nucl の形が変わったので
  既存の図はほぼすべて古い。`quick-tour/2-getpdb.webp` / `tutorials/basic/loading/1-getpdb.webp` は
  旧ダイアログ、`ribbon/01-style-default-1.png` は旧い形)、`get-pdb.md` の英訳、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
- 前回同期: 2026-11-06 / cuemol2 `794fe4ac` (tag `v3.0.0.554`, branch: develop) / CueMol3 `3.0.0.554`。
  `1a746bab..794fe4ac` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.0.554.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.3.20.539 を
  `releases-archive.md` へ移した。**バージョン番号が 3 始まりになり、リポジトリが `CueMol/cuemol3` に
  移った** (旧アドレスは転送される。ローカルの作業ツリーは `~/proj64/cuemol2` のまま)。サイト内の
  GitHub へのリンクと `mkdocs.yml` の `repo_url` を付け替えた (英語版は触っていない)。
  今回の主題は **ChX console (ChimeraX 互換の console)**・**Console のモードのプラグイン化** (PyMOL console /
  ChX console、どちらも既定 ON)・**tritium_cli のファイル引数とサブコマンド**
  (`skill` / `mcp` / `status` / `version` / `help`)・**edit lock** (一度に 1 クライアント)。
  `reference/plugins/console/chx_console.md` (ChX console。ユーザー指示により名前は ChX console、説明は「ChimeraX 互換の console」) を新設した (ja の nav にも追加。
  英訳は未着手)。**ChimeraX のモードの名前は「ChX console」が正式名称** (略称ではない。ユーザー指示)。
  「ChimeraX console (ChX)」「ChimeraX 互換モード」とは書かない。説明が要るときは「ChimeraX 互換の console」。
  **PyMOL のモードも同様に「PyM console」が正式名称** (ユーザー指示、3.0.0.554 の同期の後)。「PyMOL 互換モード」とは
  書かない。説明が要るときは「PyMOL 互換の console」。プラグインの表示名 `'PyMOL console'`
  (`plugins/pymol-console/manifest.ts`) も docs では PyM console と書く。2.3.20.539 までの
  独立したプラグイン (当時の表記は大文字 C) も、ユーザー指示により PyM console に統一する。大文字 C は使わない。
  v3.0.0.554 のプラグインの表示名は `'ChimeraX console (ChX)'` (`plugins/chimerax-console/manifest.ts`) だが、
  cuemol2 側でも ChX console に変える予定なので、docs は ChX console のまま踏襲する (実装に合わせて戻さない)。根拠は cuemol2 の `docs/architecture/console-chimerax-dialect.md` と
  `plugins/chimerax-console/worker/`。native のコマンド表は op カタログを tsx で評価して取り直した
  (`focus_nodes` / `copy_node` / `orient_view` / `set_frame` の追加、`center_view` → `focus_selection`)。
  tritium_cli のプロンプトはモードのラベル (`CueMol` / `PyMOL` / `ChimeraX`) になった。
  **書かなかったもの**: 残基の一部を削除したときの Undo の修正、3D ビューの右クリックメニューの
  Invert / Toggle sidechain / Around の修正 (不具合修正)、`load_file` が File Open で選んだ reader を
  記録する件 (再生の正しさ)、CI の docs のみの変更でのスキップ。
  **要判断として残したもの**: Undo / Redo が失敗したときにエラーのアラートが出て履歴が消える件
  (更新履歴にもマニュアルにも書いていない)。`changes/status.md` はリンクだけ直し、
  「2.3.15.530 時点のスナップショット」なのでフッタは据え置いた。
  **未着手の残件**: スクリーンショット全般 (ChX consoleを含む)、`chx_console.md` / `get-pdb.md` の英訳、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
- 前回同期: 2026-11-10 / cuemol2 `f5061ea8` (tag `v3.0.1.555`, branch: develop) / CueMol3 `3.0.1.555`。
  `794fe4ac..f5061ea8` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.1.555.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.4.0.546 を
  `releases-archive.md` へ移した。
  今回の主題は **Get PDB の取得先の拡大** (Database: PDB / EMDB・AlphaFold DB・PubChem、PDB の Server:
  RCSB / PDBe / PDBj / PDB-REDO、EMDB の PDBj)・**B-factor の多色グラデーション** (AlphaFold pLDDT)・
  **視点の fit** (Focus / Center view が表示中のものに合わせる、最小 15 Å)・**ChX console の拡張**・
  **native モードは完全なコマンド名のみ**・**`~/.cuemol/` の起動スクリプトとスタイルファイル**。
  **ユーザー判断により** `reference/dotfiles.md` (ユーザーディレクトリ (~/.cuemol)) を新設した (ja の nav の
  リファレンス、Actions の次。英訳は未着手)。`coloring.md` の Bfac/Occ の `TODO(content)` を埋めた (ユーザー判断)。
  更新履歴は 5 節 + warning (ユーザー判断)。**native モードで省略形が実行されなくなった件は、ユーザー指示により
  更新履歴に書かず**、Console のページ (index / commands) にだけ書いた。
  ChX console のページは obsolete を直した (拒否 → 警告して飛ばす、`c` は `camera`、model 番号の再利用、
  非表示の原子のスタイルの保持、`color random` の拒否) ほか、コマンド表に新コマンドを足した。
  **書かなかったもの**: Linux の 3D ビューが黒くなる件の修正 (`4a1acbd9` / `edd3b495` / `4b75c147`。
  リリースノートにも無い)、同名の分子とマップの取り違え、繰り返しの着色が遅い件、EDS のメッシュの線幅
  (いずれも不具合修正)。
  **要判断として残したもの**: `changes/status.md` の「密度マップの Renderer 行を Focus すると原点に飛ぶ」
  (Renderer 行の Focus は `DensityMap::fitView` を使い、単位胞ではなくデータの範囲に合わせるようになったが、
  直ったとは確認していない)、`~/.cuemol/styles/*.xml` のスタイルが GUI のどこに現れるか (未確認なので書いていない)、
  AlphaFold pLDDT が Renderer の右クリックの Coloring に並ぶか (未確認)。
  **開発側への指摘**: `plugins/chimerax-console/worker/commands/registry.ts:6` のコメントが `c` = `cartoon` のまま。
  **未着手の残件**: スクリーンショット全般 (Get PDB の Database / Server、Bfac/Occ のグラデーション、
  起動スクリプトのステータスバー)、`dotfiles.md` / `chx_console.md` / `get-pdb.md` の英訳、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
- 前回同期: 2026-11-14 / cuemol2 `aad7cb52` (tag `v3.0.2.560`, branch: develop) / CueMol3 `3.0.2.560`。
  `f5061ea8..aad7cb52` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.2.560.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、2.4.1.547 を
  `releases-archive.md` へ移した。
  今回の主題は **アニメーションの Rock 要素 (RockSpin) と要素の Cut / Copy / Paste**・**Console からの
  視点の動き** (ChX `turn ... frames` / `roll` / `rock` / `wobble` / `stop`、PyM `movie.*` / `rock`)・
  **Styles ビュー** (スタイルセットがシーンツリーから外れた)・**Explorer に Camera / View パネル**
  (View アクティビティの廃止)・**MD トラジェクトリのドロップでの付加とトポロジーだけの読み込み**・
  **ダイアログの設定の記憶と Defaults ボタン**・**Get PDB の CCD**・**nucl の Base type None**・
  **Undo のステップのまとめ**。
  `reference/animation/rockspin.md` を新設した (ja の nav の SimpleSpin の次。英訳は未着手)。
  `ui/side-panels.md` に `## Styles` を新設し、`## View` の見出しを外して Camera / View パネルを Explorer の
  下に入れた (節の並びは Scene / Color / Camera / View のまま。実際のパネルの順は Scene / Camera / Color / View で、
  表にはそちらを書いた)。「View &gt; Camera」「アクティビティバーの View」を Explorer に直した
  (camera / camera-scene / ribbon-figure / animation-movie / loading / mouse-input)。
  Console の `load_namd` → `load_psf` をコマンド一覧と更新履歴の warning に書いた。
  **書かなかったもの**: renderer を足すとほかの renderer の色が戻る件、名前付きの色の変更で ribbon が
  描き直されない件、Trajectory が分子として扱われるようになった件 (palette の色・分子の一覧・重ね合わせなどでの拒否)、
  重ね合わせの既定の moving 分子、`Untitled 1.qsc` のシーン名、Mol Struct パネルの大きなチェインの段階的な表示
  (いずれも不具合修正か性能)、スクリプトの `iter.setTarget(mol)` (スクリプトからしか見えない)、
  History のインスペクタの **Merged** 行。
  **要判断として残したもの**: **PyMOL 2.x (Python 3) の `.pse` が開けるようになった件** (リリースノートの主な変更の
  1 つだが、不具合修正の形なので更新履歴にも本体にも書いていない)。
  **未着手の残件**: スクリーンショット全般 (Styles ビュー、Rock のインスペクタ、Attach Trajectory、
  `ui/side-panels.md` の Explorer の図を含む)、`rockspin.md` / `dotfiles.md` / `chx_console.md` / `get-pdb.md` の英訳、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
  **同期の後、ユーザー指示により次も行った**: 下部パネルを `ui/bottom-panels/` の階層にし
  (`index.md` + `sequence.md` / `trajectory.md` / `animation.md`。旧 URL `ui/bottom-panels/` の
  index は変わらないが、en も同じ場所へ移した)、更新履歴から ... メニュー・同梱スタイルセットの読み取り専用・
  Explorer の Camera / View パネル・ダイアログの設定の記憶の項目を落とした (本体には残っている。
  ... メニューは本体からも削除)。**文になっている文末には「。」を付ける** (箇条書き・表・定義リストでも。
  見出しと体言止めの語句には付けない)、**可能の表現は「作れます」ではなく「作ることができます」
  「可能です」「選択できます」などにする** (ユーザー指示)。どちらも今回は このブランチで書いた文だけを直した。
  サイト全体 (ja で文末約 500 + 表のセル約 290、en も約 270 + 200) は**未着手**で、別 PR で行う。
  **その後、ja の文末の「。」はサイト全体に適用した** (`docs/sentence-final-period`。です・ます形の文末のみ。
  手順の「〜する」や表の「〜する」のような常体の語句、見出し、体言止めには付けていない)。
  `→ [リンク]` が文に続くときは「。→ [リンク]」と書く。en のピリオドは 2026-11-26 にサイト全体に適用した
  (日本語版で「。」の付いた表のセル・箇条書き・定義リストに「.」を付け、`. → [link]` と書く。
  `features/` の記事と en だけのホーム `index.md` は対象外)。可能の表現の統一は en では未着手。
- 前回同期: 2026-11-18 / cuemol2 `7c11844a` (tag `v3.0.3.565`, branch: develop) / CueMol3 `3.0.3.565`。
  `aad7cb52..7c11844a` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.3.565.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 5 本目なので、アーカイブへの移動はしていない。
  今回の主題は **シーンの見た目 (CueMol3 / Legacy mode、`cuemol3_look` のシーンごとのスタイルセット)**・
  **カメラのインスペクタ (表示フラグのダイアログの廃止) と `__current` の常設**・**時間のかかる処理の表示**・
  **前面のタブによる GUI の有効・無効 (GUI gate)** と外部からの操作の対象のタブ。
  `reference/scene.md` に `## Compatibility`、`reference/settings.md` に Display &gt; Compatibility、
  `ui/index.md` に `## 時間のかかる処理`、`reference/camera.md` に
  `## __current` を新設した。`camera.md` の「カメラが保持する情報」と「表示フラグ」の `TODO(content)` を埋めた
  (削除されたダイアログを指していたため。各プロパティの意味の TODO は残した)。
  **ユーザー指示により `reference/save-scene.md` (シーンの保存 (Save Scene)) を新設した** (ja の nav の
  リファレンス、qsc-format の前。英訳は未着手)。Save Scene / Save Scene As の動作と Scene options ダイアログ
  (Embed possible / Compatibility / Compression / Enable text encoding)、QDF0 と QDF1 の違いを、
  `QscWriterOptionDialog.tsx` / `useEditCommands.ts` / `saveScene.ts` と C++ の `SceneXMLWriter.cpp` /
  `QdfStream.cpp` / `MolCoord.cpp` で裏取りして書いた。`qsc-format.md` はファイル形式のページなので、
  ダイアログの説明は置かない (一度 Compatibility の表を書いたが main の内容に戻した)。
  更新履歴は 3 節 + warning (3.0.2.560 以前の CueMol3 のシーンは Legacy mode で開く、Ver 3.0 の qsc は古い
  CueMol2 で開けない)。
  **ユーザー指示: タブが無いときや Settings タブが前面のときに無効になる操作 (GUI gate)、ようこそ画面、
  その場合に tritium_cli / MCP / AI Agent が直前の分子ビューのタブに切り替える件は、見ればわかるので
  マニュアルにも更新履歴にも書かない。** (一度書いたが削除した。)
  **書かなかったもの**: メインウィンドウ・レンダリングウィンドウのリサイズでパネルの幅が保たれる件と
  Render Settings の横スクロールバー (不具合修正)、ツールバーのアイコンの変更、ようこそ画面のアイコン。
  **未着手の残件**: スクリーンショット全般 (カメラのインスペクタ、Camera パネルのボタンが 7 つになった
  `ui/side-panels/camera-panel.webp`、New Tab ダイアログ、Scene の Compatibility、時間のかかる処理のカード、
  NPR の Detail タブ `reference/rendering-npr/detail.webp`)、英語版の追随、docs-verify の spec 追加と既存 spec の
  修正 (今回も e2e は実行していない)。
- 前回同期: 2026-11-24 / cuemol2 `def5cc44` (tag `v3.0.5.576`, branch: develop) / CueMol3 `3.0.5.576`。
  `7c11844a..def5cc44` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.5.576.md` を含む。
  3.0.4.570 / 571 は未リリースなので更新履歴は 3.0.3.565 から直接飛ばした)。次回はこの hash から差分確認を行う。
  更新履歴は 6 本目になったので、2.4.2.550 を `releases-archive.md` へ移した。cuemol2 のローカル作業ツリーは
  別ブランチだったので、根拠は `git show def5cc44:<path>` で取った。
  今回の主題は **Fast GI (AO の新方式、既定)**・**分子ビューへのマテリアルの反映**・**半透明の Renderer の合成**
  (ユーザー指示によりアピールする。`reference/renderers/common.md` に「半透明の Renderer の重なり方」を新設)・
  **密度マップの Level のヒストグラム**・**動画の Quality**。`reference/scene.md` の Ambient occlusion を
  Method / Fast GI / GTAO に分け、`## Lighting` (Brightness) を新設した。
  **ユーザー指示により `reference/renderers/material.md` を解説ページとして拡充した** (場所は renderers の下のまま)。
  表に「分子ビュー」列を足し、`## 見え方の比較` に分子ビューと Umbreon の図を系統ごとに並べた。図は
  `~/Desktop/files/1crn_material.qsc` (ユーザー提供) を起動中の CueMol3 で開き、tritium_cli で
  `set_prop 1crn/dsurface1.material, <名前>` → 分子ビューは `export_image <path>, 800, 600`、Umbreon は
  `render_image <path>, 800, 600` で撮った (toon の分子ビューだけ `aoEnabled` を false にして撮影)。
  **docShot ではない手作りの図** (`docs/assets/images/reference/renderers/material/{view,umbreon}-*.webp`)。
  **ユーザー指示により図に入れなかったもの**: `default` (`matte_plastic` と同じ。本文にそう書いた)、
  `metallic_chrome` / `metallic_copper` / `stone35` / `wood31` (Umbreon 側の対応が不十分。分子ビューでは
  `default` と同じ見た目)。「レイトレーシングのみ」という書き方はしない (ユーザー指示。出力先で
  分子ビュー / レンダリングウィンドウと書き分ける)。色ごとのマテリアル (`{material:...}`) は分子ビューに
  反映されない (cuemol2 `docs/architecture/renderer-material.md` §7)。例は ceramic / diff_metal / matte に差し替えた。
  **書かなかったもの**: Umbreon のエッジの新設定 (`umbreon.edgeMethod` / `screenEdgeDepth` / `screenEdgeJump`。
  GUI が無い) と回転中のエッジの点滅の解消 (不具合修正)、フォーカスリングとパネルの見出しの見た目、CueMol2 の
  py312 ビルドの廃止、Fast GI のベイクの性能改善、透明背景での書き出しの修正。
  **開発側への指摘**: Fast GI が有効のとき、白い背景が RGB 231 前後の灰色になる (AO を無効にすると 255)。
  `ao_composite_frag.glsl:161` / `:222` の `toneMap` が背景の画素にも掛かり、`toneMap(1.0)` ≈ 0.912 になるため
  (GTAO の合成は `clamp` だけなので白のまま)。material の比較図の分子ビューの背景が揃っていないのはこのため。
  cuemol2 側が直ったら撮り直す。
  **「効きます」「効く」は使わない** (ユーザー指示。AI 的な言い回しに見えるため)。「有効です」「反映されます」
  「〜のときに使われます」「対象になります」など、文脈に合う自然な表現にする。ja はサイト全体に適用済み
  (ユーザー指示により `releases-archive.md` の過去のエントリも直した)。言い換えだけのページのフッタは据え置いた。
  en には該当する言い回しが無い。
  あわせて `reference/rendering.md` の「エッジラインとマテリアル」の「レイトレーシング出力にだけ効く」は
  obsolete (マテリアルは分子ビューにも反映、エッジ線も分子ビューに描かれる) なので直した。
  **未着手の残件**: スクリーンショット (Scene インスペクタの AO / Lighting、Density map パネルの
  ヒストグラム、動画の出力設定。既定の AO と `default` マテリアルが変わったので分子ビューの既存の図は
  ほぼすべて見た目が古い。今ある図は差し替えまで残す (ユーザー指示))、英語版の追随 (material.md の図も)、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
- 前回同期: 2026-11-25 / cuemol2 `3c59b72f` (tag `v3.0.6.577`, branch: develop) / CueMol3 `3.0.6.577`。
  `def5cc44..3c59b72f` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.6.577.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.0.554 を
  `releases-archive.md` へ移した。
  今回の主題は **Paint coloring の配色の選択** (パレットのテーマの色 / CueMol2 default / CueMol1 (woody)、
  Molecule color が Coloring の種類の先頭に、Default の項目の廃止)・**Fast GI の明るさ**・
  **dsurface の Algorithm の既定が MeshMS**・**cuetty の Linux 版と動画のフレームの書き出し**・
  **核酸の bysidech / bymainch**。
  **ユーザー判断により `reference/cuetty.md` (コマンドラインでのレンダリング (cuetty)) を新設した**
  (ja の nav のリファレンス、NPR の次。英訳は未着手)。根拠は cuemol2 の `cli/README.md` と `cli/cli_main.cpp`。
  `rendering.md` の「コマンドラインでのレンダリング」は案内と Python の経路だけにした。旧記述は
  `--camera` (`-c`)・`-W` / `-H` を cuetty と Python の共通のように書いていたが、cuetty の `-c` は
  `--config` で `-W` / `-H` は無い (Python 側の短縮形) ので、Python の経路の説明として直した。
  **cuetty は macOS / Windows の CueMol3 には含まれない** (ユーザー確認。tritium_cli があるので実用上は
  不要)。cuetty.md の「入手」にそう書き、tritium_cli へ案内した。動画のフレームを分ける節の見出しは
  ユーザー指示により「PC クラスタを使った分散レンダリング」。`install/index.md` の配布物一覧には載せていない (ユーザー判断)。
  チュートリアル (`tutorials/basic/coloring.md`) の Paint の手順は、ユーザー指示により読み込み時の色に
  揃えて **Paint coloring &gt; Okabe-Ito &gt; Orange** にした (lysozyme がシーンの最初の分子のため)。
  **ユーザー指示により更新履歴に書かなかったもの**: 背景・線・ラベル・エッジ線が指定した色そのままで出る件
  (Fast GI の白い背景が灰色になる件の修正) と `nolighting` が約 1.2 倍明るかった件。
  **bysidech / bymainch は事実だけ `selection.md` に反映し、更新履歴には書いていない** (ユーザー指示)。
  **書かなかったもの**: macOS で Coloring のドロップダウンがネイティブメニューになった件 (見た目)、
  Windows のビルドの LLVM、半解像度 GTAO の既知の制限、線や label が AO を落とさなくなった件。
  `reference/rendering.md` の Shadows の注記「影はメッシュにのみ落ちます」は、書いた時点 (umbreon `169ab1c`) から
  誤りだった (ユーザーの指摘。球・円柱 (cpk / ballstick) も影を受け・落とし、対象外はエッジ線だけ。
  umbreon `hit_shader.hpp` の `primShadows = !fromEdge && shadowsActive`)。**当たり前のことなので書かない**
  (ユーザー指示) ため、注記ごと削除した。en は未追随 (次の追随 PR で同じ注記を削除する)。
  `reference/dotfiles.md` の「例: CueMol2 と同じ既定の色を使う」は、Legacy mode があるので意味がなく
  誤解を招く (ユーザー指示) ため、「例: 読み込んだ分子の色のパレットを変える」(`<palette id="default_paint">`
  とテーマ名の表) に差し替えた。根拠は `data/cuemol3_style.xml` と `docs/architecture/default-paint-palette.md`。
  3.0.5.576 の同期で挙げた**開発側への指摘 (Fast GI で白い背景が RGB 231 前後になる) は解消した**
  (`ao_composite_frag.glsl` が法線の無い画素にトーンカーブを掛けなくなった)。
  **未着手の残件**: スクリーンショット (`reference/renderers/material.md` の分子ビューの比較図は背景を揃えて
  撮り直せる。`reference/scene.md` の AO の比較図は Fast GI が明るくなったので古い。Color パネルの
  Paint coloring のメニュー)、英語版の追随 (`cuetty.md` を含む)、docs-verify の spec 追加と既存 spec の修正
  (今回も e2e は実行していない)。
- 前回同期: 2026-11-28 / cuemol2 `9ee46d29` (tag `v3.0.7.578`, branch: develop) / CueMol3 `3.0.7.578`。
  `3c59b72f..9ee46d29` の差分を全件確認した (リリースノート `docs/release_notes/v3.0.7.578.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.1.555 を
  `releases-archive.md` へ移した (アーカイブのフッタは前例どおり据え置き)。
  今回の主題は **MD トラジェクトリのコマンド** (native の `load_trajectory` / `add_traj_block` /
  `list_traj_blocks` / `remove_traj_block` / `move_traj_block`、PyM console の `load_traj`、MCP と AI Agent の
  `md` ツールセット、GUI の操作の History への記録)・**Console の ++ctrl+r++ の履歴検索**・**Fast GI で表面が
  陰影を落とす**。ほかは `DEV_ISSUES.md` (未追跡) で開発側に挙げた #1〜9・#11〜24 の修正。
  更新履歴は 3 節 + warning (Windows / Linux の Console の入力欄で ++ctrl+r++ が Reload Scene ではなく履歴の検索になる)。
  **ユーザー指示により更新履歴に書かなかったもの**: Tab で `, ` が入る件、`superpose` が結果を返す件、
  `list_anim_props`、スクリプトの末尾の `save_scene`、`set_view` の `null` / `[x, y, z]`、取得した結晶のマップが
  ビュー中心に描かれる件、New Renderer の Center view の既定がオフ、Mol Struct の **Properties**、Renderer の名前の
  付け方の変更と存在しないプリセット・Renderer の種類のエラー (warning からも落とした)。本体には事実として書いた。
  `reference/actions.md` の「MD トラジェクトリの編集は記録されない」(3 か所) は obsolete なので直した。
  `tutorials/experimental/density-map.md` の「読み込んだ直後は視点が単位格子の中央に移る → Focus と Redraw」は
  obsolete (`e67b152e`) なので、マップがビュー中心に描かれる記述に直し、図 `2-redrawn` の参照を外した
  (spec も追随。`2-redrawn.webp` は en が参照しているので残した)。チュートリアルの「同じことをコマンドで」から
  `set_mol_selection` の解除と `superpose` / `save_scene` / Renderer の名前の注記を外し、alphafold の
  `2ocj/cartoon1` を `cartoon2` に直した。
  **書かなかったもの**: ダブルクリックの判定と右クリックメニュー直後のクリック、EMDB の推奨レベルを待つ件、
  Animation パネルのインスペクタと全体の長さ、Trajectory パネルのヘッダの折り返し (more メニュー)、ffmpeg の取得元、
  local-api.json、`add_paint` の 2 回目で 1 回目の色が保たれる件、依存の更新。
  `reference/settings.md` の Plugins の表 (MD Tools で増えるもの) は要約なので Console のコマンドを足していない。
  同期の後、3.0.7.578 で確かめた: superpose / alphafold / ribbon-figure / protein-dna の「同じことをコマンドで」を
  tritium_cli で流し、RMSD (7.13 / 1.98 / 0.51 Å)・`2ocj/cartoon2`・選択が残らないこと・スクリプトの末尾の
  `save_scene` での保存 (後ろに続けるとエラー) が本文どおり。`set_anim_prop` の名前の検証と `list_anim_props`、
  MD トラジェクトリの 5 コマンド (Dropbox の `test_data/traj_test` の psf + dcd) と History への記録も確認した。
  density-map の spec を流して `2-loaded` などを撮り直した (4 件 pass)。既定の向きでは格子軸と視線が揃い
  立体感が出ないので、spec の手順 2 の撮影前に View パネルで RotY 30・RotX 20 だけ回してから撮る
  (ユーザー指示。本文には回す手順を書かない)。
- 前回同期: 2026-12-02 / cuemol2 `122a6506` (tag `v3.0.8.583`, branch: develop) / CueMol3 `3.0.8.583`。
  `9ee46d29..122a6506` の差分を確認した (リリースノート `docs/release_notes/v3.0.8.583.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.2.560 を
  `releases-archive.md` へ移した。cuemol2 のローカル作業ツリーは別ブランチだったので、根拠は
  `git show v3.0.8.583:<path>` で取った (zsh では `$R:t...` が修飾子になるので `${R}:` と書く)。
  今回の主題は **PyMOL セッション (.pse) の読み込み**・**PyM console の拡張** (`.pml` は無いコマンドを飛ばす、
  原子ごとの色、新コマンド・設定・選択式)・**ラベルの Outline / Shadow / Background**・**isosurf の Hide dust**
  (ChX `surface dust`)・**AI Agent が MCP の操作をすべて使う**・**MCP の Connect a client...**。
  **ユーザー指示により `reference/pymol-session.md` (PyMOL セッションの読み込み (.pse)) を新設した**
  (ja の nav のリファレンス、qsc-format の次。英訳は未着手)。根拠は C++ の `PSEFileReader.cpp` と
  cuemol2 の `docs/architecture/pymol-state-mapping.md`。**AI Agent の「できること」はユーザー指示により書いた**
  (ツールセットを日本語の分類名で表にした。`TODO(content)` は解消)。更新履歴は 5 節 + warning (ユーザー判断)。
  `reference/selection.md` の NEIGHBOR / EXTEND の「常に空の選択」は obsolete (`906d4ef0`) なので直した。
  **書かなかったもの**: 自己参照の名前付き選択での異常終了、粗い LoD の等値面の隙間、MCP の `list_scenes` が
  空のシーンを作る件、Claude のモデルでの失敗、console からの `load` 失敗のアラート、pseudoatom で固まる件
  (いずれも不具合修正)、選択のキャッシュの件数。
  **開発側への指摘**: native の `load_file x.pse` は `SCENE_FILE_RE = /\.qsc$/i` (`catalog/fileLoad.ts:37`) のため
  txn の外で開く扱いにならない。MCP の `load_file` の結果に PSE の警告が載らない (`McpRoot.tsx:52-53`)。
  **未着手の残件**: スクリーンショット (MCP のポップオーバー `mcp-server/popover.webp` と Connect a client
  ダイアログ `connect-a-client.webp` は古い。ラベルの縁取り、Hide dust)、英語版の追随 (`pymol-session.md` を含む)、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。
- 前回同期: 2026-12-10 / cuemol2 `117edb58` (tag `v3.0.9.585`, branch: develop) / CueMol3 `3.0.9.585`。
  `122a6506..117edb58` の差分を確認した (リリースノート `docs/release_notes/v3.0.9.585.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.3.565 を
  `releases-archive.md` へ移した (`releases.md` の版番号はアーカイブへの案内の 2 か所だけ。冒頭の案内には版番号が無い)。
  今回の主題は **Slab caps** (スラブの手前の面で切れた断面のふた)・**アップデートの確認** (起動中の 1 日ごとと
  Settings を開いたとき、設定名 **Check for Updates Automatically**、理由の表示と **Show Log**)・**contour の
  Hide dust**・**名前の引用符と Console のエスケープ**。
  **ユーザー判断により Slab caps は `reference/renderers/common.md` に節を新設した** (`## スラブの断面のふた (Slab caps)`)。
  ふたの付く 10 の Renderer のページには Clip cap / Cap color (/ Cap grid) を短く書いて common.md へリンクし、
  旧書式のフッタを移行した (cpk / ballstick / tube / cartoon)。根拠は `schema/shared/clipCap.ts`、各 `*.qif`、
  `docs/architecture/slab-{surface,atom,tube}-cap.md`。Scene インスペクタには `clip_cap` の行が無い (View パネルのみ) ので
  `scene.md` は触っていない。更新履歴は 4 節 (warning なし)。
  **ユーザー判断により書かなかったもの**: `$molcol` で塗った等値面が保存・再読み込みで灰色になる件 (修正前のシーンは
  灰色のまま開く)、Reset to default style で `$molcol` が solid のまま残る既知の制限。
  **書かなかったもの**: グループが無い Renderer が Scene ツリーから消える件、起動中の MCP 呼び出しの失敗、Settings で
  ボタンを使った後に更新が通知されなくなる件、制御文字を含む名前の `.qsc`、Coloring の「Coloring mol」→「Mol」
  (docs に記述なし)、プロパティの書き込みエラーの理由、中断した更新の報告、nucl の ring plate、CI。
  **未着手の残件**: スクリーンショット (View パネルの Slab caps、ふたの図。`install/update/settings-updates.webp` は
  設定名が古い)、英語版の追随、docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。

- 前回同期: 2026-12-20 / cuemol2 `2e3fb937` (tag `v3.0.10.586`, branch: develop) / CueMol3 `3.0.10.586`。
  `117edb58..2e3fb937` の差分を確認した (リリースノート `docs/release_notes/v3.0.10.586.md` を含む)。
  次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.5.576 を
  `releases-archive.md` へ移した。cuemol2 のローカル作業ツリーは develop が先行していたので、根拠は
  `git show v3.0.10.586:<path>` で取った。
  今回の主題は **視点の移動のアニメーション** (カメラの適用・Focus・Center、設定名 **View Transition Length**)・
  **スラブが視距離の 2 倍で切られなくなった**・**主鎖の Renderer の Link mode** (C-N link / CA link) と
  disorder の点線・**`~/.cuemol/toppar/*.xml`** (辞書に無い残基の結合の距離)・**Clip cap の行の Basic settings への移動**
  (Clip cap color / Clip cap grid、isosurf の Cap mode → **Seal boundary**)。
  **ユーザー判断により**: ふたの付く 10 の Renderer のページから Clip cap の行を外して `reference/renderers/common.md` に
  一本化した。Link mode の説明も common.md に節を新設し (`## 主鎖のつながりの判定 (Link mode)`)、6 つの Renderer の
  ページには行とリンクだけを置いた。toppar は GUI が無いが `reference/dotfiles.md` に節を新設し、更新履歴に 1 項目載せた。
  View パネルの Zoom / Slab のドラッグの向きが逆になった件は、warning にせず更新履歴のスラブの節に 1 行書いた。
  視点の移動のアニメーションは `ui/mouse-input.md` に節を新設し、settings / side-panels / camera からリンクした。
  更新履歴は 5 節 (warning なし)。Console のページ (`set_view` の `fitSlab`、PyM `zoom` / `orient` / `reset`、ChX `view`) は
  矛盾が無いので触っていない。
  **書かなかったもの**: ピッキングとラベルの near clip、数値のドラッグの最初の 4 px、View パネルのドラッグが離すと戻る件、
  1 残基のコイルのエラーログ (不具合修正)、Kd-tree の再構築、AO probes のログ、CI、既知の制限のうち POV-Ray / Umbreon と
  タイムラインでの深いスラブが未検証である件、toppar の `<resid>` (正式な機能ではない)。
  同期の後、`ui/mouse-input/settings-mouse-navigation.webp` (View Transition Length の行まで入れた) と
  `ui/inspector/properties.webp` (Basic settings の Clip cap の行) を撮り直した。どちらも**手作りの図**で、
  リリースの dmg から取り出した 3.0.10.586 の `.app` を `CUEMOL_E2E_TARGET=packaged` / `CUEMOL3_APP` で起動し、
  使い捨ての spec で撮って `task images:import -- <png> <webp> --width 0` で取り込んだ (設定画面はメニューの
  `CueMol3 > Preferences...` で開く)。インストール済みの CueMol3 は更新していない。`DEV_ISSUES.md` はユーザー指示により削除した。
  **未着手の残件**: スクリーンショット (Link mode の比較図)、
  docs-verify の spec 追加と既存 spec の修正 (今回も e2e は実行していない)。

- 前回同期: 2026-12-29 / cuemol2 `5ff32c37` (tag `v3.0.11.592`, branch: develop) / CueMol3 `3.0.11.592`。
  `2e3fb937..5ff32c37` の差分を確認した (リリースノート `docs/release_notes/v3.0.11.592.md` を含む。大半は
  リファクタリングとテスト)。次回はこの hash から差分確認を行う。更新履歴は 6 本目になったので、3.0.6.577 を
  `releases-archive.md` へ移した。
  今回の主題は **Renderer ごとの clip plane** (Tools の **Mol surface cutter...** が **Cut by slab plane...** になり、
  Clip renderer / Cut surface / Remove clip の 3 つの Method を持つ)・**密度マップの Filter (B-factor)**・
  **Level の単位メニュー** (σ / abs / % / kDa)・**修飾残基**・**コマンドや AI Agent の実行中の GUI の編集の拒否**。
  操作は `reference/tools/surface-cutter.md` (題名を「スラブ面での切断」に変えた。ファイル名と URL は据え置き)、
  性質と制限は `reference/renderers/common.md` の `## Renderer を切る面 (Clip plane)` に書いた。フィルタと単位は
  `reference/objects/densitymap.md`、修飾残基の一覧は、ユーザー指示により
  新設した `reference/topology.md` (残基の辞書 (トポロジー)。ja の nav の `~/.cuemol` の前) に置いた。
  `dotfiles.md` にあった toppar の結合の距離の説明もここへ移し、`dotfiles.md` と `molcoord.md` からはリンクだけを置く。
  ユーザー指示により、辞書で決まること・辞書にある残基・結合の決まり方も `topology.md` に書いた (根拠は
  `TopoBuilder.cpp`、`data/{prot,nucl,sugar,mono}_*.xml`、PDB / mmCIF / MOL2 / SDF の reader)。`<resid>` での残基の追加は
  正式な機能ではないので書いていない。
  6400 万格子点以下のマップを埋め込んだシーンは、Compatibility の設定によらず古い版で開けない
  (`QdfDenMapWriter` が float のマップを常に `MAP3` で書く) ので、`save-scene.md` に warning を足した。
  更新履歴は 5 節 + warning。MOL2 は全ファイルが読めなかったので、重大な不具合の修正として 1 行だけ載せた。
  **書かなかったもの**: SDF / OpenDX / `LINK` / `.cif.gz` / MSMS / STL の修正、contact map、AO を切ったときの再描画、
  数値欄の操作の統一、PyM / ChX の `save x.qsc` の形式、`clip_planes` の書式 (GUI が無い)、WebGPU の準備。
  **開発側への指摘**: Cut by slab plane ダイアログは、シーンツリーで選んだ Renderer を Target renderer の初期値に
  するはずだが、効果が無い (`DialogProvider` が `SceneTreeProvider` の外側にあり (`renderer/index.tsx` /
  `state/AppStateProviders.tsx`)、`useSceneTreeSelectionIfAny` が常に null を返す。3.0.11.592 の実機で確認)。
  本文には書いていない。直ったら書くこと。
  新しい図 5 枚 (`common/clip-plane.webp`、`tools/surface-cutter/{dialog,clip-renderer,cut-surface}.webp`、
  `ui/side-panels/density-map-panel.webp`) は**手作りの図**で、リリースの dmg から取り出した `.app` を使い捨ての spec で
  動かして撮った。題材は 4HHB (dsurface を `add_paint` で chain A,C / B,D に塗り分け、`set_view slab=1` →
  `clip_renderer` → `set_view slab=200`) と EMD-8118。cryoem-map と density-map の図は docShot で撮り直した。
  docs-verify は、無くなったボタン名 `Level mode` を使っていた `helpers/densityPane.ts` と cryoem-map の spec を直した
  (cryoem-map / density-map の 8 件が通る。ほかの spec は実行していない)。
  **未着手の残件**: スクリーンショット (Link mode の比較図)。

## E2E 検証と画像生成 (docs-verify/)

`docs-verify/` は、クイックツアーなどの手順を実アプリ (tritium) 上で Playwright により
自動実行し、ドキュメントと実装の齟齬を機械検出する仕組み (`task e2e`、ローカル専用)。
ドキュメント用のスクリーンショットも同じ spec から生成する (`task e2e:shots`)。

**新しいページに spec や画像を用意するとき、既存の spec を直すときは、
[`docs-verify/PLAYBOOK.md`](docs-verify/PLAYBOOK.md) に従うこと。**
作業手順・セレクタの調べ方 (使い捨て DOM ダンプ spec)・セレクタ台帳・既知の落とし穴を
まとめてあり、これを読めば再調査は不要。以下はそこから外せない要点のみ:

- **spec はページの写像**。1 spec = 1 ページ、test 名 = h2 の節、`test.step` 名 = 見出しと
  一字一句一致。**ページを改稿したら spec を追随させる** (逆も同じ)。
- spec が書けないページは、ページ自体が曖昧。題材・操作対象・値・**結果の見え方**を
  特定し、手順は順序付きリストで **1 ステップ = 1 GUI 操作**にしてから spec を書く。
- **spec が落ちて、原因がページの記述と実装の食い違いだった場合はページを直す**
  (これが docs-verify の目的。実例: 「Start」→ 実際は Start Render)。
  意図的な簡略化か obsolete か判断がつかないときは書き換えず報告する。
- 画像は `docs/assets/images/<spec の docShot id>.webp` に自動生成される。再生成は
  `task e2e:shots`。**自動生成された図を手動で撮り直さないこと**。
- ただし**手作りの図は許容**する (注釈付き・変更前後の並べ図など)。docShot はハッシュを
  `docs-verify/docshot-manifest.json` に記録し、**自分が書いたまま手つかずのファイル以外は
  上書きしない** (手作り・手加工した図は `SKIP` と報告して残す)。詳細と操作は PLAYBOOK 参照。
- 撮影した画像は必ず目視確認する (Read で `.webp` を開く)。
- 仕上げは `task build` (strict) / `task check:images` / `task e2e` の 3 点。
  `test-results/` や `.last-run.json` をコミットしない。

## チュートリアル (tutorials/)

分野ごとのディレクトリ (`basic/` / `figures/` / `structure/` / `experimental/` / `prediction/` /
`animation/` / `scripting/`) に置く (2026-11-26 に階層化。旧 URL のリダイレクトは無い)。
冒頭の「このチュートリアルについて」ブロックと、目的別のページの「同じことをコマンドで」
(native モード) の書き方は README.md の「チュートリアルの構成とひな形」を参照。

- 題材は ChimeraX のチュートリアル・図のスクリプトと同じものにしない (ユーザー指示)。
  分野は参考にしてよいが、題材 (PDB / EMDB ID) と流れは独自に選ぶ。
- 「同じことをコマンドで」のコマンドは、tritium_cli で起動中の CueMol3 に流して確かめてから書く。
  既存の目的別 6 本には 2026-11-26 に CueMol3 3.0.6.577 で書いた (各行を新しいシーンで
  `tritium_cli -c` に 1 行ずつ流して確認)。確かめ方の要点:
  - `;` やカンマを含む選択式は引用符で囲む (`selection="r; RET"`)。
  - `save_scene` は、まとめて実行するときは最後に置く (3.0.7.578 から。それまでの変更を確定してから保存し、
    後ろにコマンドを続けるとエラーになる。3.0.6.577 以前はスクリプトの中では実行されなかった)。
  - `add_paint` は分子の選択を変えない (3.0.7.578 から。3.0.6.577 以前は塗った範囲を選択にしたので、
    チュートリアルに `set_mol_selection <obj>, ""` で解除する行を置いていた。3.0.7.578 の同期で外した)。
  - `set_anim_prop` の `rend` / `endcam` / `mol` は、存在しない名前をエラーにする (3.0.7.578 から)。
    アニメーション要素のプロパティは `list_anim_props` で読み出せる。見た目は `animate seek` と
    `export_image` で画像を書き出して確かめる。
  - レンダリング設定のキーには接頭辞が要る (`umbreon.useGI`)。`width` / `height` は接頭辞なし。
  - 選択式: `A.*` は不可 (`chain A` か `A.*.*`)。残基番号だけなら `resi 96:289` (`96:289` は不可)。
    `A.1:29,60:121.CA` のような階層表記の列挙は可。温度因子の比較は `<` / `>` / `=` のみ (`>=` は不可)。
  - `superpose` は結果 (RMSD・対応づけた残基 / 原子の数・回転角、US-align では TM-score と配列の一致率) を
    返す (3.0.7.578 から)。本文に書く RMSD はこの値で確かめる。
  - `set_map_contour` の `level` は、cryo-EM マップでは常に上位 % (Density map パネルの単位の
    切り替えとは無関係)。
  - 2026-11-26 に A〜F (binding-site / alphafold / superpose / cryoem-map / protein-dna / chx-console)
    を同じ方法で書いた。A は表面の部分表示をやめた (ビオチンが β バレルに埋まっていて表面でポケットが見えない)。
  - **tritium_cli は CueMol3 に同梱の版を使う** (`/Applications/CueMol3.app/Contents/Resources/cli/tritium_cli`)。
    PATH 上の npm 版が古いことがある (2.4.0 は `--dialect chimerax` を受け付けない)。
  - 確かめ終えたシーンは **名前か番号を指定して** 閉じる (`close_scene <名前>, true`)。名前なしの `close_scene` は
    前面のシーンを閉じるので、ユーザーが開いたシーンを閉じてしまうことがある (2026-11-26 に実際に起きた)。
  - Renderer の名前は、GUI でもコマンド (`fetch_pdb` など) でもシーン全体で重ならないように付く
    (2 つ目の分子の cartoon は `cartoon2`)。3.0.6.577 以前はコマンドだと分子ごとに `cartoon1` から付いた。
  - 基本操作コースの 6 ページにも spec がある (`docs-verify/specs/basic/`、2026-11-27)。右クリックメニューは
    harness の driver (`pickNextContextItem`) で実際の項目名を選んで操作する (PLAYBOOK の「既知の落とし穴」)。
    ページにある手作りの図 (camera-created / distance / dashed-stick1) は、ユーザー指示により撮り直さない。
  - `figures/publication-images.md` の Lighting の比較図 (`publication-images/lighting-{rt,gi}.webp`) は
    tritium_cli で作った**手作りの図** (ribbon-figure と同じ 3UG9 の cartoon を `render_image` で 800×800、
    Raytrace only は `set_render_settings` で切り替え、450×600 に切り出して `task images:import`)。
    Slab は 200 Å に広げてフォグがかからないようにした (`set_view slab=200`)。GI の差は cartoon では出る (ヘリックスの筒が重なる奥が暗くなる)、細い ribbon では出にくい (ユーザー指摘)。
    `lighting-gi-bright.webp` は同じ GI で `umbreon.lightIntensity=1.7` にしたもの (GI は全体が暗く見えるので、
    明るくするのは Light intensity。GI lighting の段は奥行き感が減るので変えない、とユーザー判断)。
  - ribbon-figure の題名の「リボン図」は一般的な呼び名として残し、cartoon を使う旨の note を置いた (ユーザー判断)。
  - チュートリアルの目次 (`tutorials/index.md`) のカードのサムネイルは、各 spec の `thumbShot` で撮る。
  - 目的別のチュートリアル (上記 6 本) には docs-verify の spec がある (`docs-verify/specs/{structure,prediction,
    experimental,figures,scripting}/`)。ページを直したら spec も直し、図は `task e2e:shots` で撮り直す。

## 注目の機能 (features/)

目玉の機能を 1 回に 1 つ紹介するブログ風のページ (`docs/{ja,en}/features/`)。書き方・ひな形・
公開の手順は README.md の「注目の機能」を参照。動画 (YouTube) と X への投稿はユーザーが手作業で行う。

- ファイル名は `YYYY-MM-DD-<slug>.md` (日付は公開日。README.md 参照)。
- **記事は書いた時点のスナップショット**。cuemol2 との同期作業では書き換えない
  (フッタも据え置く。`changes/status.md` と同じ扱い)。
- 記事を書くときは、事実をマニュアル本体と同じ基準 (cuemol2 のソース) で裏取りする。
- **ja と en を同じ PR で書く** (英語版を別 PR にする通常の運用の例外)。
- 記事を書いたら、X への投稿文の下書き (日本語・英語の 2 本、記事の URL を含む) を作業報告に添える。
  X の上限は重み付きで 280 (日本語は 1 字 2、URL は長さによらず 23) なので、日本語の本文は約 128 字まで。

## その他の規約

- 執筆規約 (画像は LFS 不使用・1 枚 300 KB 目安、`TODO(screenshot)` の書式) は README.md を参照。
- 動作しないメニュー項目には `<span class="badge-wip">開発中</span>` + 定型文
  「現在のバージョンでは動作しません」(凡例は `docs/ja/menu/index.md`)。
- 配色は `docs/stylesheets/extra.css` で定義 (アイコン由来、基調 #269999 / 背景 #f7ffff)。
  mkdocs.yml の palette は `custom` のまま変えない。
- コミットメッセージは英語、Co-Authored-By 行なし。
