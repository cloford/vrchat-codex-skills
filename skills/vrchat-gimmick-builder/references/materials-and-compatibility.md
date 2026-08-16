# Material・Renderer・互換性

- 対象Rendererと全Materialスロットを列挙してから変更する。
- 共有Materialを直接変更すると他オブジェクトにも影響するため、必要なら複製する。
- lilToonなどのシェーダー設定は、透明度、深度、Cull、Render Queue、発光を目的別に確認する。
- 明るさ統一では単一Materialだけでなく、衣装、顔、身体、Emission、ライト影響を比較する。
- PC専用シェーダーをQuestで使えると仮定しない。Quest用Materialまたは非対応表記を用意する。
- テクスチャや購入資産を公開リポジトリへ含めない。
