# Expressions・Animator・AnimationClip

- Menuは1階層8項目を超えないようサブメニューを使う。
- Parametersは型、Default、Saved、Synced、コスト、名前衝突を確認する。
- 他人にも状態変化を見せるParameterは原則 `Synced` を有効にする。ローカルだけの補助状態は同期しない。
- 「毎回初期ON」を優先するならDefaultをON、Savedを無効にする。ユーザーの前回選択を保持する要件がある場合だけSavedを有効にし、初回Defaultとの違いを説明する。
- 現行SDKでは同期対象カスタムParametersは合計256 bitsまでで、boolは1 bit、intとfloatは8 bits。数値は将来変わりうるため、導入済みSDKのInspector警告と公式資料を最終基準にする。
- Animatorは既存Layerを無断置換せず、専用Layerまたは非破壊統合を使う。
- Write Defaultsの方針を既存Controllerと揃える。
- Transitionの条件、Exit Time、Durationが操作感に合うか確認する。
- ClipのBindingパスはPrefabの実Hierarchyと一致させる。
- ON/OFF両方の状態を明示し、初期状態とParameter Defaultを一致させる。
- ControllerにClipが入っているだけでなく、MenuからStateまで到達する経路を確認する。

公式資料:

- https://creators.vrchat.com/avatars/expression-menu-and-controls/
- https://creators.vrchat.com/avatars/animator-parameters/
