# 開発環境セットアップ

## 初回セットアップ

```bash
bin/setup                # bundle install + db:prepare + サーバー起動
bin/setup --reset        # db:reset（データ全消去して再作成）
bin/setup --skip-server  # サーバー起動をスキップ
```

## Tailwind 単発ビルド

```bash
bin/rails tailwindcss:build
```

## ロケール（日本語化）

1. `config/locales/ja.yml` を作成
2. `config/application.rb` に追加:
   ```ruby
   config.i18n.default_locale = :ja
   ```
