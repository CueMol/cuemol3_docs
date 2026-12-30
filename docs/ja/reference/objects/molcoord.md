# MolCoord (分子)

原子座標を保持する Object です。タンパク質・核酸・低分子など、
分子構造データはすべてこのクラスになります。

!!! info "準備中"
    このページは骨組みのみです。プロパティの一覧は今後追加されます。

## 作成

File メニューの **Open File...** で分子座標ファイルを読み込むか、
**Get PDB...** で PDB ID を指定して取得します
(→ [File メニュー](../../menu/file.md))。

読み込める形式は
[対応ファイル形式](../../getting-started/index.md#対応ファイル形式)を参照してください。

## プロパティ

<!-- TODO(content): molcoord のプロパティ表 (名前 / 型 / 説明) を
     C++ の qif 定義とインスペクタから起こす -->

## 対応する Renderer

[simple](../renderers/simple.md) / [trace](../renderers/trace.md) /
[spline](../renderers/spline.md) / [ballstick](../renderers/ballstick.md) /
[cpk](../renderers/cpk.md) / [anisou](../renderers/anisou.md) /
[tube](../renderers/tube.md) / [ribbon](../renderers/ribbon.md) /
[cartoon](../renderers/cartoon.md) / [nucl](../renderers/nucl.md) /
[atomintr](../renderers/atomintr.md) / [disorder](../renderers/disorder.md) /
[dsurface](../renderers/dsurface.md)

## 結合と残基の種類

結合と残基の種類は、残基名をもとに辞書で決まります。扱える修飾残基と、辞書に無い残基の結合の決め方は
[残基の辞書 (トポロジー)](../topology.md) を参照してください。

## 書き出せる形式

PDB / MOL・SDF / PQR / XYZR 形式で書き出すことができます
(File &gt; Save File As...)。

## 関連項目

- [Object の一覧](index.md)
- [Renderer](../renderers/index.md)

---

*確認対象: CueMol3 3.0.11.592*
