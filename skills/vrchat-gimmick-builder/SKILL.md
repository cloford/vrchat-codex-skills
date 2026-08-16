---
name: vrchat-gimmick-builder
description: VRChat Avatars 3.0向けアバターギミックを、安全なバックアップと最小差分で新規作成、修正、部分置換、再構築するSkill。追従オブジェクト、視点別表示、Expressions Menu、Parameters、Animator、AnimationClip、Material、Modular Avatarを扱う実装依頼で使用する。
---

# VRChat Gimmick Builder

ユーザーが観測できる完成状態を目的にする。既存実装の維持や修正は手段であり、目的ではない。

## 実装する

1. 完成状態と保護すべき既存機能を確認する。
2. Unityのロック、対象SceneまたはPrefab、依存関係、共有資産を監査する。
3. `references/implementation-selection.md`で修正、部分置換、再構築を比較する。
4. 対象パスを限定し、必要なら `scripts/backup-unity-paths.ps1` でバックアップする。
5. 関係するリファレンスを読む。
   - 追従、親子関係、一人称と第三者: `references/hierarchy-and-views.md`
   - 全方向画像の症状診断: `references/all-angle-image-troubleshooting.md`
   - Menu、Parameters、Animator、Clip: `references/expressions-and-animators.md`
   - Material、Renderer、PC/Quest: `references/materials-and-compatibility.md`
6. 専用の名前空間と資産で最小差分の実装を行う。
7. `$vrchat-gimmick-verifier`で完成状態を検証する。

## 実装方針を選ぶ

単純で検証可能かつ復元可能な構成を優先する。再構築が総複雑性とリスクを下げる場合は再構築を選ぶ。ただし、共有ControllerやPrefabを無条件に置換しない。Modular Avatarが既に導入され、目的に適する場合は非破壊統合を優先する。

## 守る

- Unity起動中や未保存変更がある状態で外部編集を進めない。
- 変更前に対象と影響範囲を特定する。
- `.meta`とGUIDの対応を壊さない。
- Unity資産の生成や構造変更はUnity Editor APIを優先し、Scene、Prefab、ControllerのYAMLを安易に直接編集しない。再importとserialization後の参照を確認する。
- Blueprint ID、既存Expressions、既存Animator、衣装や表情を意図せず失わない。
- Menuの8項目上限とParametersのコストを事前に確認する。
- 依頼にない外部公開やVRChatアップロードを行わない。

削除、共有資産の置換、大規模再生成、機能喪失の可能性がある操作は、直前にユーザー確認を取る。
