# my-claude-config

Claude の Skill と指示（ユーザー設定）を Git で管理するリポジトリ。

## 構成

```
skills/          # スキル本体（<スキル名>/SKILL.md）
instructions/    # claude.ai の設定テキストの控え
scripts/
  package.sh     # claude.ai アップロード用 ZIP を dist/ に作成
  link.sh        # Claude Code 用に ~/.claude/skills/ へシンボリックリンク
```

## 使い方

### Claude Code

```bash
scripts/link.sh
```

### claude.ai / デスクトップアプリ

```bash
scripts/package.sh            # 全スキル
scripts/package.sh my-skill   # 指定スキルのみ
```

`dist/<スキル名>.zip` を 設定 > Capabilities からアップロードする。

## 注意

- スキルのフォルダ名と `SKILL.md` の `name` は一致させる。
- claude.ai にアップロードするスキルの `description` は200文字以内。
- claude.ai 側の編集は Git に自動反映されない。変更時はこのリポジトリを更新してから再アップロードする。
- API キーやパスワードなどの秘密情報はコミットしない。
