# DB設計

担当: シャンクス（ローが migration を書く際の設計書）

## テーブル一覧

### users
| カラム名 | 型 | NULL | 説明 |
|---|---|---|---|
| id | integer | NO | PK |
| email | string | NO | メールアドレス（ユニーク） |
| encrypted_password | string | NO | Devise が管理 |
| reset_password_token | string | YES | Devise recoverable が管理 |
| reset_password_sent_at | datetime | YES | Devise recoverable が管理 |
| remember_created_at | datetime | YES | |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

### recipes
| カラム名 | 型 | NULL | 説明 |
|---|---|---|---|
| id | integer | NO | PK |
| user_id | integer | NO | FK → users.id |
| name | string | NO | 料理名 |
| memo | text | YES | 一言メモ |
| salt_note | text | YES | 塩加減メモ |
| heat_note | text | YES | 火加減メモ |
| tips | text | YES | コツメモ |
| ease_rating | integer | YES | 作りやすさ評価（1〜5） |
| taste_rating | integer | YES | 美味しさ評価（1〜5） |
| favorited | boolean | NO | お気に入りフラグ（default: false） |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

### ingredients
| カラム名 | 型 | NULL | 説明 |
|---|---|---|---|
| id | integer | NO | PK |
| recipe_id | integer | NO | FK → recipes.id |
| name | string | NO | 材料名 |
| amount | string | YES | 分量（例: 200） |
| unit | string | YES | 単位（g / ml / 個 / 適量） |
| position | integer | NO | 表示順（default: 0） |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

### steps
| カラム名 | 型 | NULL | 説明 |
|---|---|---|---|
| id | integer | NO | PK |
| recipe_id | integer | NO | FK → recipes.id |
| body | text | NO | 手順内容 |
| position | integer | NO | 手順番号（1始まり） |
| created_at | datetime | NO | |
| updated_at | datetime | NO | |

## リレーション

```
User has_many :recipes, dependent: :destroy
Recipe belongs_to :user
Recipe has_many :ingredients, dependent: :destroy
Recipe has_many :steps, dependent: :destroy
Ingredient belongs_to :recipe
Step belongs_to :recipe
```

## 設計方針・補足

- **User モデルあり（Devise）**：複数ユーザー対応。レシピは `user_id` でユーザーに紐づく。
- **unit カラム**：選択肢は `g / ml / 個 / 適量` の4種。バリデーションはモデル層で対応。`適量` 選択時は `amount` を空欄とする（UI側でも入力不要として扱う）。
- **favorited**：boolean フラグ1本。将来的に favorites テーブルへの移行を想定して `favorited` の命名にとどめる。
- **position**：ingredients・steps ともに整数で順序管理。acts_as_list gem は使わず手動管理（MVP）。
- **買い物リスト**：テーブルなし。セッションに `shopping_recipe_ids: [id, ...]` を保持。
