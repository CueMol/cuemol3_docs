# DensityMap (密度マップ)

電子密度マップなどの 3 次元スカラー場を保持する Object です。

!!! info "準備中"
    プロパティの一覧は今後追加されます。

## 作成

File メニューの **Open File...** で密度マップファイルまたは
構造因子ファイルを読み込むか、**Get PDB...** で取得します。Get PDB では EMDB の電顕マップも取得できます
(→ [File メニュー](../../menu/file.md)、[PDB からの取得](../get-pdb.md))。

## プロパティ

<!-- TODO(content): densitymap のプロパティ表 (名前 / 型 / 説明) を
     C++ の qif 定義とインスペクタから起こす -->

### マップの種類 (Map type)

結晶学的マップ (周期的) とクライオ電子顕微鏡マップ (非周期的) を区別して扱います。
種類はファイルのヘッダから自動的に判別され、表示範囲の既定値
(→ [contour](../renderers/contour.md) / [isosurf](../renderers/isosurf.md) の **Region**)、
等高線レベルの単位 ([下記](#レベルの単位))、Renderer に適用される既定のスタイル (*Default* / *Cryo-EM*)
がこれで決まります。

判別結果を変えたいときは、ファイルを開くときのオプション画面 (CCP4/MRC の場合) の **Map type** で
*Auto (from header)* / *Crystallographic (periodic)* / *Cryo-EM (whole map, level of detail)*
のいずれかを指定します (→ [File メニュー](../../menu/file.md))。読み込んだあとは
プロパティインスペクタの **Properties** タブの **Density map** セクションにある **Map type**
で変更できます。判別の結果は同じセクションの **Effective kind** に表示されます。
Map type を変えると、contour / isosurf のスタイルも *Default* と *Cryo-EM* の間で
入れ替わります (自分で別のスタイルにした Renderer は変わりません)。

### レベルの単位

等高線レベルは、マップの種類に応じた単位で持ちます。結晶学的マップでは σ (マップの
標準偏差を 1 とする単位、既定 1.1)、クライオ電子顕微鏡マップでは格子点の値の上位何 % を
囲むか (既定は上位 1 %) です。Density map パネルの **Level** では、ほかの単位でも
指定できます (→ [サイドパネル](../../ui/side-panels.md#density-map-パネル))。

| 単位 | 使えるマップ | 意味 |
|---|---|---|
| σ | 両方 | マップの標準偏差の何倍か |
| abs | 両方 | マップの密度の値 (絶対値) |
| % | クライオ電子顕微鏡 | 格子点の値の上位何 % を囲むか |
| kDa | クライオ電子顕微鏡 | 等値面が囲む体積にあたるタンパク質の質量 (1 Da あたり 1.21 Å³) |

kDa は目安として使ってください。登録者の推奨レベルが囲む体積は、ふつうモデルの体積よりかなり小さく、
分子量どおりの値を入れるとレベルは低めになります。レベルは 256 段階で動くので、% や kDa で入力した値は
近い段階の値になります。クライオ電子顕微鏡マップで選んだ σ と kDa は、シーンには保存されません。

### 原点

MRC ファイルの ORIGIN も読み込むので、原点が 0 でないマップも、そこに当てはめた
モデルと正しく重なります。

### ぼかしとシャープ化 (Filter)

マップに B-factor のフィルタを掛けて、ぼかしたり (blur)、細部を強調したり (sharpen) することができます。
Density map パネルの **Filter** か、プロパティインスペクタの **Filter** セクションで設定します。

B-factor
:   正の値でぼかし、負の値で細部を強調します (-200〜200 Å²)。0 でフィルタなしになります。
    クライオ電子顕微鏡マップをぼかすと、ノイズが減って全体の形が見やすくなります。

Resolution limit (パネルでは Res. limit)
:   細部を強調するとき、これより高い分解能の成分を取り除きます。0 (既定) では自動で決まります。
    MTZ や mmCIF の構造因子から計算したマップでは、データの分解能になります。
    クライオ電子顕微鏡などのマップファイルには分解能の情報が無く、格子の細かさから決まる値になるので、
    ノイズまで強調されます。報告されている分解能を入力してください。

- フィルタはマップの設定です。Undo の対象で、シーンに保存されます。元のデータは残るので、いつでも元に戻せます。
- 使えるのは 6400 万格子点 (各辺 400 の格子に相当) までのマップです。大きなマップでは、
  ドラッグへの追従が遅くなります。
- [Console](../plugins/console/index.md) では、native モードの `set_map_filter`、ChX console の
  `volume gaussian` / `volume sharpen` で設定できます。

## 対応する Renderer

[contour](../renderers/contour.md) / [isosurf](../renderers/isosurf.md) /
[gpu_mapmesh](../renderers/gpu_mapmesh.md)

表示範囲や等高線レベルは Density map パネルからも調整できます
(→ [サイドパネル](../../ui/side-panels.md))。

## 関連項目

- [Object の一覧](index.md)
- [Renderer](../renderers/index.md)

---

*確認対象: CueMol3 3.0.11.592*
