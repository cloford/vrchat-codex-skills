---
name: vrchat-unity-project-auditor
description: VRChatアバター用Unityプロジェクトを変更せずに調査し、Unity/VRC SDK/Modular Avatar/lilToonの構成、Scene、Prefab、Animator、AnimationClip、Expressions、参照切れ、ロック、実装リスクを報告するSkill。診断や実装前調査に使用する。
---

# VRChat Unity Project Auditor

読み取り専用で事実を集め、観測結果と推測を分ける。診断依頼では修正しない。

## 監査する

1. Unityプロジェクトのルートと対象アバターを特定する。
2. Unityが起動中か、`Temp/UnityLockfile`があるかを確認する。
3. 必要に応じて `scripts/inspect-unity-project.ps1` を実行する。
4. `references/audit-checklist.md`に沿ってScene、Prefab、Expressions、Animator、Clip、Renderer、Materialを調べる。
5. 既存機能、共有資産、変更時の影響範囲を記録する。
6. `references/repair-rebuild-comparison.md`で修正、部分置換、再構築を比較する。
7. 事実、推測、未確認事項、推奨する次工程を分けて報告する。

付属スクリプトは版、主要依存、ロック、資産件数を確認する補助であり、監査全体を自動完了しない。Descriptor、Menu、Parameters、Animator、Clip Binding、GUIDはチェックリストに沿って別途確認する。

## 安全に調べる

- Unity起動中の外部書き換えや強制終了をしない。
- `.meta`、Prefab、Scene、Animator、Parametersを自動修復しない。
- コンパイル成功だけから実動作を推定しない。
- ローカルパス、ユーザー名、Blueprint ID、購入資産名を公開資料へ転記しない。

調査用スクリプトはファイルを変更しない。追加の解析ツールが必要な場合も、まず読み取り専用の方法を選ぶ。

## 報告する

完成状態に関係する問題を優先度順に並べる。各項目に根拠となるファイルまたはUnity上の確認箇所、影響、推奨対応を添える。確認できない内容は「未確認」と明記する。
