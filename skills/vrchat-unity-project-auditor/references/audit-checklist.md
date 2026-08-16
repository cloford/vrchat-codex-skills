# Unityプロジェクト監査チェックリスト

1. `ProjectSettings/ProjectVersion.txt` と `Packages/manifest.json` を確認する。
2. Unityロック、Git差分、バックアップの有無を確認する。
3. 対象Scene、Avatar Descriptor、Prefab、Blueprint IDの所在を特定する。
4. Expressions Menuの接続、1メニュー8項目上限、サブメニューを確認する。
5. Expression Parametersの型、Default、Saved、Synced、コスト、名前衝突を確認する。
6. FXなどのAnimator Controller、Layer、State、Transition、Parameterを確認する。
7. AnimationClipのBindingが対象Hierarchyに一致するか確認する。
8. Missing Script、Missing Material、Missing Motion、壊れたGUID参照を探す。
9. Renderer、Material、Shader、衣装差分、複数Materialを列挙する。
10. Headなどの追従先、Constraint、視点別レイヤーを確認する。
11. Modular Avatar、lilToon、その他依存の導入状況と版を記録する。
12. 既存機能と共有資産への影響範囲をまとめる。
