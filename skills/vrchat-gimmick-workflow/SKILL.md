---
name: vrchat-gimmick-workflow
description: VRChat Avatars 3.0向けアバターギミックの相談、要件整理、Unityプロジェクト診断、実装、検証、公開資料作成を一括で進行する入口Skill。Expressions Menu、Expression Parameters、Animator、AnimationClip、Modular Avatar、lilToon、追従物、視点差、表示制御を扱う。WorldやUdonの依頼には使用しない。
---

# VRChat Gimmick Workflow

ユーザーが観測できる完成状態を最上位の判断基準にする。既存実装の維持や修正を目的化しない。修正、部分置換、再構築を比較し、必要な資産と機能を守れる範囲で、最も単純で検証可能かつ復元可能な方法を選ぶ。

## 専門Skillを選ぶ

必要なSkillを一つ以上選び、明確な実装依頼では順番に連携させる。

| 依頼 | 使用するSkill |
|---|---|
| 目的、要件、完成条件の整理 | `$vrchat-gimmick-planner` |
| 読み取り専用の現状調査、原因診断 | `$vrchat-unity-project-auditor` |
| 新規実装、修正、再構築 | `$vrchat-gimmick-builder` |
| 動作確認、制限確認、完成判定 | `$vrchat-gimmick-verifier` |
| GitHub、BOOTH、配布資料 | `$vrchat-gimmick-release-docs` |

相談や診断だけの依頼ではファイルを変更しない。実装が明示されている場合は、要件不足だけを短く補い、診断、バックアップ、実装、検証まで継続する。

## 実行する

1. 完成状態を一文で定義する。
2. 対象がVRChatアバターであることを確認する。WorldやUdonは対象外と伝える。
3. 現状を読み取り専用で調査する。
4. 修正、部分置換、再構築を比較する。
   - 相談または診断のみの依頼なら、ここで提案を報告して停止する。バックアップも作成しない。
5. 必要なバックアップを作成する。
6. 最小限の変更で実装する。
7. Unity上の整合性とVRChat上の観測結果を検証する。
8. 変更点、未確認事項、復元方法、次の手動操作を報告する。

開始時に、自動検証できる範囲と、HMDや別クライアントを使うユーザー手動テストの範囲を分けて示す。

## 実行前に確認する

次の場合だけ、該当操作の直前にユーザー確認を取る。

- Unityに未保存変更があり、終了や再起動が必要
- 共有Menu、Parameters、Animator、Prefabを置換する
- ファイル削除、大規模再生成、Blueprint IDへの影響がある
- GitHub、BOOTH、VRChatへ公開またはアップロードする
- 必要機能を失う可能性がある

それ以外の依頼範囲内の可逆な編集、バックアップ、静的検査、テストは継続する。

## 完成を判定する

コンパイル成功だけで完成としない。完成条件、参照整合性、Menu上限、Parameterコスト、AnimatorとClip、対象視点、対象アバター、復元可能性を確認する。確認できない項目は推測で合格にせず、手動テスト項目として明示する。
