---
name: vrchat-gimmick-release-docs
description: VRChatアバターギミックのGitHub、BOOTH、配布用ドキュメントを日本語で作成し、導入手順、互換性、制約、QA結果、ライセンス、第三者資産の除外、変更履歴を整理するSkill。公開準備や配布資料の作成に使用する。
---

# VRChat Gimmick Release Docs

公開物だけを読んだ利用者が、安全に導入、確認、復元できる資料を日本語で作る。公開操作そのものはユーザーの明示確認後に行う。

## 資料を作る

1. 対象機能、対応環境、依存関係、導入対象を確認する。
2. `references/release-template.md`でREADMEまたは配布説明を作る。
3. `references/compatibility-table.md`でUnity、VRC SDK、PC/Quest、任意依存を表にする。
4. `references/licensing-and-assets.md`でライセンスと第三者資産を確認する。
5. 導入、使い方、制約、検証結果、復元、トラブルシュート、変更履歴を記載する。
6. ローカル専用情報や配布禁止資産が含まれないか点検する。

## 公開情報を守る

- ローカル絶対パス、ユーザー名、非公開URL、Blueprint IDを除外する。
- 購入アセット、本体アバター、テクスチャ、SDK本体を無断で同梱しない。
- 実機未確認を確認済みと書かない。
- 必須依存と任意依存を分ける。
- サポート範囲外と既知の制約を明記する。

README、docs、リリースノート、配布説明は、ユーザーが別言語を指定しない限り日本語で記述する。
