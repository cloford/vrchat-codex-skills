# QAチェックリスト

## 静的検査

- Unityコンソールに関連エラーがない。
- Missing Script、Missing Motion、Missing Material、壊れた参照がない。
- ClipのBindingが実Hierarchyに一致する。
- Menuの各階層が8項目以内である。
- Parametersの名前、型、Default、Saved、Synced、コストが意図どおりである。
- AnimatorのStateとTransitionが到達可能である。
- 既存表情、衣装、ギミック、Blueprint IDへの影響がない。
- 変更前の対象Menu、Parameters、Animator Layer、主要衣装状態、主要表情状態を基線として記録し、変更後に同じ操作で比較する。

## 動作検査

- 初期状態、ON、OFFを確認する。
- 一人称、三人称、鏡、カメラ、他人視点を必要範囲で確認する。
- 正面、側面、上下、移動、姿勢変更を確認する。
- リスポーン、アバター再読込、ワールド移動後の状態を必要に応じて確認する。
- PC/Quest差、同期、Parameter Saveを必要に応じて確認する。
- 他人への同期は別クライアントで、一人称非遮蔽はHMDで確認する。実機確認できない場合は条件付き合格とする。

## 復元

- バックアップの場所と対象が明確である。
- 復元手順が対象資産を特定している。
- 公開物に個人情報や配布禁止資産がない。
