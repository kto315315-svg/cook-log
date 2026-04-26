# デプロイ（Kamal）

```bash
bin/kamal deploy
bin/kamal rollback
bin/kamal logs
bin/kamal console
bin/kamal shell
```

- `RAILS_MASTER_KEY` を `.kamal/secrets` に設定する
- SQLite DB とファイルは Docker volume `cooklog_storage` に永続化
