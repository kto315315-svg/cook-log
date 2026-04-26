# アーキテクチャ設計

担当: シャンクス（構成・設計方針） → レイリー（実装方針・API詳細）

## ディレクトリ構成方針

Rails 8 標準構成をベースに、追加ディレクトリは設けない。

```
app/
  models/
    recipe.rb
    ingredient.rb
    step.rb
  controllers/
    recipes_controller.rb       # 一覧・詳細・投稿・編集・検索
    favorites_controller.rb     # お気に入り一覧（マイリスト＋ランキング）
    shopping_list_controller.rb # 買い物リスト
  views/
    recipes/
      index.html.erb
      show.html.erb
      new.html.erb
      edit.html.erb
      _form.html.erb
    favorites/
      index.html.erb
    shopping_lists/
      show.html.erb
    layouts/
      application.html.erb
  javascript/
    controllers/                        # importmap ピン対象ディレクトリ
      ingredient_fields_controller.js  # 材料行の動的追加・削除
      step_fields_controller.js        # 手順行の動的追加・削除
      shopping_list_controller.js      # レシピ選択状態の管理
      tab_controller.js                # お気に入り画面のタブ切り替え
  # フルパス: app/javascript/controllers/
```

## 画面一覧と対応するコントローラ

| 画面名 | URL | コントローラ#アクション |
|---|---|---|
| 一覧画面 | GET /recipes | recipes#index |
| 詳細画面 | GET /recipes/:id | recipes#show |
| 投稿画面 | GET /recipes/new | recipes#new |
| 投稿処理 | POST /recipes | recipes#create |
| 編集画面 | GET /recipes/:id/edit | recipes#edit |
| 更新処理 | PATCH /recipes/:id | recipes#update |
| 削除 | DELETE /recipes/:id | recipes#destroy |
| 検索 | GET /recipes?q= | recipes#index |
| お気に入り切替 | PATCH /recipes/:id/toggle_favorite | recipes#toggle_favorite |
| お気に入り一覧 | GET /favorites | favorites#index |
| 買い物リスト | GET /shopping_list | shopping_lists#show |
| 買い物リスト更新 | POST /shopping_list | shopping_lists#create |

## 技術判断・設計方針

**認証あり（Devise）**
複数ユーザー対応のため Devise を導入する。レシピはユーザー所有（`recipes.user_id`）とし、
全操作を `current_user.recipes` 経由でスコープする。他ユーザーのレシピは参照・操作不可。

**買い物リストはセッション管理**
選択レシピIDをセッションに保持する。DBテーブル不要。

**材料の動的フォーム**
Stimulus で ingredient_fields を動的追加・削除。フォーム内の動的操作はクライアントサイドのみで完結させる。

**Turbo Streams の使用方針**
部分更新が必要なアクション（`toggle_favorite` など）は `respond_to format.turbo_stream` で対応する。ページ全体のリロードを避け、差分のみを置き換える。フォームの動的追加・削除は Stimulus で完結させ Turbo Streams は使わない。

**検索はSQL LIKE**
MVP段階では全文検索エンジン不使用。料理名・材料名で `LIKE` 検索。

**お気に入りランキング**
総合点 = `ease_rating + taste_rating` の降順ソート。

**Stimulus コントローラの管理**
importmap で管理する。新規コントローラ追加時は `bin/importmap pin` を使用。

## 実装戦略

担当: レイリー（Tech Lead）

### ルーティング方針

`resources :recipes` を基本とし、`toggle_favorite` のみ `member` ルートで追加する。
`shopping_list` は単一リソース（`resource`）として扱う。検索は `recipes#index` に `?q=` パラメータで吸収する。
Devise の認証ルートを先頭に追加する。

```ruby
devise_for :users

root "recipes#index"

resources :recipes do
  member do
    patch :toggle_favorite
  end
end

resource :shopping_list, only: [:show, :create]

get "favorites", to: "favorites#index"
```

### 認証・認可方針

- `ApplicationController` に `before_action :authenticate_user!` を設定（全画面ログイン必須）
- レシピ操作はすべて `current_user.recipes` 経由でスコープ
  - `set_recipe` で `current_user.recipes.find(params[:id])` → 他ユーザーのIDを直打ちされても `RecordNotFound` で404
- `FavoritesController` も同様に `current_user.recipes` でスコープ
- 買い物リストはセッションベースのまま変更なし（ログイン後セッションは維持される）

### バリデーション方針

| モデル | バリデーション |
|---|---|
| Recipe | `name` — presence |
| Recipe | `ease_rating`, `taste_rating` — inclusion: 1..5, allow_nil: true |
| Ingredient | `name` — presence; `unit` — inclusion: %w[g ml 個 適量], allow_nil: true |
| Step | `body` — presence; `position` — presence, numericality |

### エラーハンドリング方針

- バリデーションエラー：`render :new` / `render :edit` でフォームを再表示（Rails 標準）
- 存在しない ID へのアクセス：`ActiveRecord::RecordNotFound` を `rescue_from` でハンドリングし 404 へ
- 買い物リストはセッション操作のみのため例外は発生しない前提

### Stimulus コントローラの実装方針

| コントローラ | 責務 |
|---|---|
| `ingredient_fields_controller` | 材料行の追加（テンプレート複製）・削除（行を DOM から除去）、`position` の連番更新 |
| `step_fields_controller` | 手順行の追加・削除、`position` の連番更新 |
| `shopping_list_controller` | チェックボックスの状態をフォーム送信にまとめる |

各コントローラは `app/javascript/controllers/` に配置し、`importmap` で自動ピン済みの `stimulus` を使用する。

### ネストなしの理由

`ingredients` / `steps` は Recipe フォームの `accepts_nested_attributes_for` でまとめて送受信する。個別 CRUD エンドポイントは不要（MVP）。
