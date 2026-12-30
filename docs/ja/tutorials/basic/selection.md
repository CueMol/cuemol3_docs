# 分子の一部の選択

CueMol では、分子の一部分に対して操作を行うとき (一部だけ表示方法を変える、
色を塗るなど)、まずその部分を**選択**してから操作します。選択のやり方は
複数あるので、このページでまとめて練習します。
前のページ ([構造の読み込みと表示](loading.md)) の `lysozyme` を使います。

!!! abstract "このチュートリアルについて"
    - **題材**: リゾチーム (`lysozyme`)
    - **学ぶこと**: ダブルクリック・右クリックメニュー・Mol Struct パネル・選択ビルダー・選択式による選択
    - **前提**: [構造の読み込みと表示](loading.md)

選択された部分は、分子ビュー上で半透明のハイライトで強調表示されます。

![Val2〜Phe3 を選択したところ。選択した原子が水色のハイライトで強調表示される](../../../assets/images/tutorials/basic/selection/0-highlight.webp){ .on-glb }

## 1. ダブルクリックで選択する

分子ビューで原子をダブルクリックすると、その**残基**が選択されます。
続けて別の残基をダブルクリックすると選択に追加され、選択済みの残基を
もう一度ダブルクリックすると解除されます。

## 2. 右クリックメニューで選択する

原子の上で右クリックすると、選択に関する項目が並んだメニューが開きます。
メニューの先頭には、クリックした原子と Renderer の名前、その原子をビューの中心に移す
**Center at this atom** もあります (→ [構造の読み込みと表示](loading.md))。

| 項目 | 選択されるもの |
|---|---|
| **Select Atom** / **Select Residue** / **Select Chain** | クリックした原子 / 残基 / チェイン |
| **Select Molecule** | クリックした分子の全体 |
| **Add Select Atom / Residue / Chain** | 現在の選択を保ったまま、クリックした原子 / 残基 / チェインを追加します。 |
| **Unselect** | 選択をすべて解除 |
| **Invert Selection** | 選択を反転 |
| **Toggle Sidechain** | 現在の選択を側鎖だけに限定 (もう一度選ぶと元に戻る。→ [BYSIDECH 演算子](../../reference/selection.md#bysidech-演算子)) |
| **Around** / **Around Byres** | クリックした位置の周囲 (3〜10 Å) を原子単位 / 残基単位で選択します。 |

「手早く分子全体を選択したい」ときは **Select Molecule**、
「まっさらに戻したい」ときは **Unselect** が手早い方法です。

![分子ビューで原子を右クリックしたときのメニュー。先頭に原子と Renderer の名前、その下に Center at this atom と Select 系の項目が並ぶ](../../../assets/images/tutorials/basic/selection/2-context-menu.webp){ width="300" .on-glb }

## 3. Mol Struct パネルで選択する

残基番号や原子名から選びたいときは、左サイドパネルの
**Selection &gt; Mol Struct** パネルを使用してください
(→ [サイドパネル](../../ui/side-panels.md))。

1. パネル上部で対象の分子 (`lysozyme`) を選びます。
2. ツリーがチェイン → 残基 → 原子の階層で表示されるので、残基 Val2 と Phe3 を
   選びます (++cmd++ / ++ctrl++ + クリックで複数選択、++shift++ + クリックで範囲選択)。
3. パネルの見出しの右にある **Select atoms** ボタンを押すと、分子の対応する部分が選択されます。

    ![Mol Struct パネルで Val2 と Phe3 を選び、Select atoms ボタンを押す](../../../assets/images/tutorials/basic/selection/3-molstruct.webp){ width="304" .on-glb }

ツリーで項目を選んだだけでは、分子はまだ選択されていません。
**Select atoms** を押して初めて選択に反映される点に注意してください。

**Center at** ボタンは選んだ範囲をビュー中央へ、**Zoom at** は中央に寄せたうえで
範囲の大きさに合わせて拡大します。見出しのボタンはアイコンで、ポインタを重ねると名前が表示されます。

## 4. Selection パネルと選択ビルダー

選択を組み立てる専用パネルが、左サイドパネルの **Selection &gt; Selection**
パネルです (→ [サイドパネル](../../ui/side-panels.md))。

1. **Molecule** で対象の分子 (`lysozyme`) を選びます。
2. **Selection** 欄に、その分子の**現在の選択**が選択式として表示されます。
   ここまでの手順で作った選択も、式になって入っているはずです。

このパネルでの操作は分子の選択に即座に反映され、Undo で戻すことができます。

### 選択ビルダーで組み立てる

Selection 欄の下の**選択ビルダー**を使うと、選択式を書かずに選択を組み立てられます。
4 つのタブがあります。

- **Named** — `protein` や `water` などの定義済み選択を**クリック 1 回**で適用します。
- **History** — 過去に使った式をクリックで再適用します。
- **Term** — チェイン・残基番号・残基名などの条件を 1 つ作り、**Set** (置き換え) /
  **Add** (追加) / **Sub** (除外) / **Intsec** (共通部分) で現在の選択に合成します。
  値の候補は読み込んだ分子から自動で補完されます。
- **Mod** — 現在の選択を変換します。**Invert** (反転) / **Byres** (残基単位に拡張) /
  **Sidech** / **Mainch** (側鎖・主鎖だけに) / **Arnd** / **Expn** (指定距離の周囲へ)

各ボタンには、適用した場合に選択される**原子数**が表示されるので、
結果を予想しながら操作できます。試しに、**Named** タブで `protein` をクリックし、
続けて **Mod** タブで **Invert** を押してみてください。タンパク質の選択が反転して、
水分子とイオン (Na⁺ と Cl⁻) だけが選択された状態になります。

![Named タブの protein](../../../assets/images/tutorials/basic/selection/4-named.webp){ width="304" .on-glb }
![Mod タブの Invert。ボタンに、適用したときに選択される原子数 (183) が表示されている](../../../assets/images/tutorials/basic/selection/4-mod.webp){ width="304" .on-glb }

この選択ビルダーは、New Renderer の Selection 欄をはじめ、選択式を入力する
ほぼすべての場面で ▼ ボタンから同じものが開きます。タブごとの機能の詳細は
[選択ビルダー](../../ui/selection-builder.md) を参照してください。

### 選択式を直接書く

**Selection** 欄は手で編集することもできます。たとえば、手順 3 と同じ
Val2〜Phe3 は次の式です。

```
A.2:3.*
```

「chain A の残基番号 2〜3 の全原子」という意味です。入力中に式の妥当性が
検証され、誤りがあると警告表示になります。手で入力した式は、欄の下の **Apply selection**
ボタンを押すか ++enter++ を押して適用します。
ビルダーで組み立てた式もこの欄にそのまま現れるので、
文法を覚える近道にもなります (→ [選択式の文法](../../reference/selection.md))。

![Selection 欄に A.2:3.* を入力し、Apply selection ボタンで適用する](../../../assets/images/tutorials/basic/selection/4-expression.webp){ width="304" .on-glb }

!!! note "CueMol2 との違い"
    CueMol2 の選択パネルにあった階層型エディタ (Hierarchical / Terminal /
    Around-Expand) は、上記の**選択ビルダー**に置き換わりました。定義済み選択の
    ワンクリック適用や原子数のプレビューなど、機能は強化されています。

## 次のステップ

次のページで使うので、Val2〜Phe3 (`A.2:3.*`) を選択した状態にしておいてください。

- [Renderer の追加・削除と設定](renderers.md) — 選択部分だけを別の表示にする
- [選択式の文法](../../reference/selection.md) — 式で書ける条件の全体

---

*確認対象: CueMol3 3.0.6.577*
