# アップデート

**macOS (Apple Silicon)** 版と **Windows (x64)** 版の CueMol3 は、新しいリリースをアプリの中から確認して
入れ替えられます。Linux 版は、新しい配布物をダウンロードしてインストールし直してください
(→ [ダウンロード](index.md#ダウンロード))。

!!! warning "2.3.21.544 以前からは、一度だけ手動でインストールしてください"
    アプリ内のアップデートは 2.4.0.546 から入った機能です。2.3.21.544 以前の CueMol3 には
    この仕組みが無いため、2.4.0.546 以降の配布物を一度[手動でインストール](macos.md)
    してください。それ以降のリリースは、アプリの中から入れ替えられます。

!!! warning "Windows では、2.4.1.547 以前からは一度だけ手動でインストールしてください"
    Windows 版のアプリ内のアップデートは 2.4.2.550 から入った機能です。2.4.2.550 以降の配布物を
    一度[手動でインストール](windows.md)してください。それ以降のリリースは、アプリの中から入れ替えられます。

![新しいリリースの通知。Release Page / Update ボタンが表示される](../../assets/images/install/update/available.webp){ width="341" .on-glb }

## 新しいリリースを確認する

- **自動の確認**: 起動してしばらくすると、GitHub に新しいリリースがあるかを確認します。
  あれば通知で知らせます。起動したままにしている間も、前回の確認から 1 日たつと確認し直します。
  **Settings &gt; General &gt; Updates** を開いたときにも確認します。
  確認できなかったとき (オフラインなど) は何も表示しません。
  **Settings &gt; General &gt; Updates** の **Check for Updates Automatically** で止められます
  (既定は ON)。
- **手動の確認**: アプリケーションメニュー (Windows では **Help** メニュー) の **Check for Updates...** か、
  **Settings &gt; General &gt; Updates** の **Check Now** で、いつでも確認できます。
  最新版を使っているときは、そのことが表示されます。
  通知を閉じて隠した更新も、**Check for Updates...** で再び表示されます。

ダウンロード済みでまだインストールしていない版があるときに、さらに新しいリリースが見つかると、
新しい方に置き換わります。

Linux でも **Help &gt; Check for Updates...** はありますが、
「Updates are not available in this build.」と表示されるだけです。

## 更新する

1. 新しいリリースの通知 (または Settings の行) で **Update** を押します。
   **Release Page** を押すと、そのリリースの GitHub のページを開きます。
2. ダウンロードが始まり、進み具合が表示されます (**Cancel** で取り消せます)。
   ダウンロードしたファイルは検証されます。

    ![ダウンロード中の通知。進み具合と Cancel ボタンが表示される](../../assets/images/install/update/downloading.webp){ width="346" .on-glb }

3. **Install Update** ダイアログにリリースノートが表示されます。**Restart and Update** を押すと更新に進みます。
   **Later** を押した場合は、あとで通知の **Restart to Update** から続けられます。

    ![Install Update ダイアログ。リリースノートと Later / Restart and Update ボタン](../../assets/images/install/update/install-dialog.webp){ width="410" .on-glb }

4. **Installing CueMol3 &lt;バージョン&gt;** の画面に、新しい版を準備する進み具合が表示されます (この間は操作できません)。
   準備が終わると、保存していないシーンの確認を経て CueMol3 が終了し、新しい版に置き換わってから起動し直します。

    ![Restart and Update を押したあと、新しい版の準備中に表示される進み具合](../../assets/images/install/update/installing.webp){ width="370" .on-glb }

5. 起動すると、「CueMol3 has been updated to &lt;バージョン&gt;.」と表示されます。

    ![更新後の起動時に表示される通知](../../assets/images/install/update/updated.webp){ width="352" .on-glb }

新しい版が起動しなかった場合は、元の版に戻して起動し直し、そのことを通知で知らせます。
戻した版は、起動時の確認では再び案内されません。

アプリが取得した配布物には quarantine 属性が付かないため、
[初回起動時の警告](macos.md#初回起動時の警告を回避する)は出ません。

### Windows の場合

Windows では、更新のたびに管理者権限の確認 (UAC) が出ます。確認の画面には
`CueMol3 Updater.exe` (発行元: 不明) と表示されるので、許可してください。許可しなかった場合は
更新を取りやめ、元の版が起動し直します。アプリが取得した配布物には、
[SmartScreen の警告](windows.md#初回実行時の警告を回避する)は出ません。

### Update が表示されない場合

次の場合はその場で置き換えられないため、**Update** は表示されず **Release Page** だけになります。
配布物をダウンロードして、手動でインストールしてください。

- アプリのあるフォルダに書き込む権限がない場合 (macOS)
- ダウンロードした場所から移動せずに起動している場合 (App Translocation、macOS)。
  `CueMol3.app` を `Applications` フォルダに移してから起動してください。
- インストーラーでインストールした場所とは別の場所から起動している場合、またはインストールの記録が
  見つからない・読めない場合 (Windows)

置き換えられない理由はその場に表示されます。

### うまく更新できない場合

更新を案内できないときや更新が完了しなかったときは、理由に続けてログファイルの場所と
**Show Log** が表示されます。**Show Log** を押すと、ログファイル (アプリのデータフォルダの
`updater/swap.log`) をファイルマネージャで表示します。問題を報告するときは、このファイルを添付してください。

## 通知センター

アップデートの通知は、ステータスバー右端の**ベル**のアイコンから開く通知センターに
まとまります。未読の通知があるとベルに印が付き、ダウンロード中はベルの横に進み具合が
表示されます。新しい通知は画面の右下にも表示されます。

## Settings &gt; General &gt; Updates

![Settings &gt; General &gt; Updates。最新版を使っているときの表示](../../assets/images/install/update/settings-updates.webp){ width="474" .on-glb }

| 項目 | 既定値 | 説明 |
|---|---|---|
| Check for Updates Automatically | ON | 起動後と、その後 1 日ごと、この画面を開いたときに新しいリリースを確認し、あれば通知します。OFF でも、手動の確認はできます。 |
| Check for Updates | — | 今の版と状態を表示します。**Check Now** / **Release Page** / **Update** のボタンがあり、ここから更新できます。 |

## 関連項目

- [macOS へのインストール](macos.md)
- [Windows へのインストール](windows.md)
- [更新履歴](../releases.md) — リリースごとの主な変更点
- [設定項目](../reference/settings.md#general)

---

*確認対象: CueMol3 3.0.9.585*
