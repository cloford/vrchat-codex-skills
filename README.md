# VRChat Avatar Gimmick Codex Skills

VRChat Avatars 3.0向けギミック開発を、要件整理からUnity診断、実装、検証、公開資料作成まで安全に進めるCodex Skills集です。WorldおよびUdonは初版の対象外です。

## 特徴

- ユーザーが観測する完成状態を最上位の判断基準にします。
- 既存実装の修正を目的化せず、修正・部分置換・再構築を比較します。
- 必要な資産と既存機能を守り、単純・検証可能・復元可能な方式を優先します。
- コンパイル成功だけで完成とせず、視点差、Expressions制限、Animator、PC/Quest差まで確認します。

## 収録Skills

| Skill | 役割 |
|---|---|
| `$vrchat-gimmick-workflow` | 入口。依頼に合わせて以下のSkillを自動選択 |
| `$vrchat-gimmick-planner` | 目的、要件、完成条件の整理 |
| `$vrchat-unity-project-auditor` | Unityプロジェクトの読み取り専用診断 |
| `$vrchat-gimmick-builder` | バックアップ付きの実装、修正、再構築 |
| `$vrchat-gimmick-verifier` | 静的検査、視点別QA、完成判定 |
| `$vrchat-gimmick-release-docs` | GitHub・BOOTH向け日本語資料 |

通常は `$vrchat-gimmick-workflow` だけを呼び出せば、依頼内容に応じて必要な専門Skillが選ばれます。

## 依頼例

```text
$vrchat-gimmick-workflow
顔の前に画像を表示し、第三者がどの方向から見ても顔の位置で読めるギミックを作ってください。既存の衣装と表情は維持してください。
```

相談だけならファイルを変更せず、明確な実装依頼なら安全な範囲で診断、バックアップ、実装、検証まで進みます。Unityの未保存変更、共有資産の置換、削除、公開・アップロードなどは直前に確認します。

## インストール

Codexに次のように依頼してください。

```text
$skill-installer を使って、cloford/vrchat-codex-skills の skills/ 以下にある6個のSkillをインストールしてください。
```

インストール後、新しい会話で `$vrchat-gimmick-workflow` を使用してください。

## ドキュメント

- [全体ワークフロー](docs/全体ワークフロー.md)
- [設計原則](docs/設計原則.md)
- [安全なUnity改変](docs/安全なUnity改変.md)
- [ExpressionsとAnimator](docs/ExpressionsとAnimator.md)
- [追従物と視点差](docs/追従物と視点差.md)
- [アバター互換性](docs/アバター互換性.md)
- [QAチェックリスト](docs/QAチェックリスト.md)
- [依頼例](docs/依頼例.md)

## ライセンス

このリポジトリのコードと文章はMIT Licenseです。VRChat SDK、Modular Avatar、lilToon、購入アバター、衣装、テクスチャ等の第三者資産は含まず、それぞれのライセンスに従います。
