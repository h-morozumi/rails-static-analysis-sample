# rails-static-analysis-sample
Ruby on Railsの静的解析ツールの検証

## 概要

このプロジェクトは、Ruby on Railsアプリケーションの脆弱性を静的解析ツールで検出できるかをテストするためのサンプルアプリケーションです。意図的に様々な脆弱性とコードスメルを含んでいます。

## 使用している静的解析ツール

1. **Brakeman** - セキュリティ脆弱性の検出
2. **RuboCop** - Rubyのスタイルガイドとベストプラクティスのチェック
3. **RubyCritic** - コード品質の分析
4. **Reek** - コードスメルの検出
5. **Rails Best Practices** - Railsのベストプラクティス違反の検出

## セットアップ

```bash
bundle install
```

## すべての静的解析ツールを一括実行

```bash
./run_analysis.sh
```

このスクリプトは以下のツールを順番に実行します：
1. Brakeman
2. RuboCop
3. Reek
4. Rails Best Practices
5. RubyCritic

## 静的解析ツールの個別実行方法

### Brakeman（セキュリティ脆弱性検出）
```bash
bundle exec brakeman
```

### RuboCop（スタイルチェック）
```bash
bundle exec rubocop
```

### RubyCritic（コード品質分析）
```bash
bundle exec rubycritic app
```

### Reek（コードスメル検出）
```bash
bundle exec reek app
```

### Rails Best Practices
```bash
bundle exec rails_best_practices .
```

## 検証結果

詳細な検証結果は [TEST_RESULTS.md](TEST_RESULTS.md) を参照してください。

### サマリー
- ✅ Brakeman: 14件のセキュリティ警告を検出
- ✅ RuboCop: 多数のスタイル違反を検出
- ✅ Reek: 67件のコードスメルを検出
- ✅ Rails Best Practices: 20件の警告を検出
- ✅ RubyCritic: コード品質スコア 89.53

すべてのツールが正常に動作し、意図的に埋め込まれた問題を検出できることを確認しました。

## 含まれている脆弱性の一覧

### セキュリティ脆弱性（Brakemanで検出可能）

1. **SQLインジェクション**
   - `app/controllers/users_controller.rb` - `index`, `search`アクションでの文字列補間を使用したクエリ
   
2. **XSS（クロスサイトスクリプティング）**
   - `app/views/users/show.html.erb` - `raw()`と`html_safe`の使用
   - `app/views/posts/show.html.erb` - ユーザー入力の未エスケープ
   - JavaScriptでのユーザー入力の直接使用
   
3. **マスアサインメント脆弱性**
   - `app/controllers/users_controller.rb` - Strong Parametersなしでの`params[:user]`の使用
   - `app/controllers/posts_controller.rb` - `params[:post]`の直接使用
   
4. **コマンドインジェクション**
   - `app/controllers/posts_controller.rb` - `system()`での未サニタイズ入力使用
   
5. **コード実行（eval）**
   - `app/controllers/posts_controller.rb` - `eval(params[:code])`
   
6. **オープンリダイレクト**
   - `app/controllers/users_controller.rb` - `redirect_to params[:return_to]`
   
7. **パストラバーサル**
   - `app/controllers/posts_controller.rb` - `send_file params[:filename]`
   
8. **安全でないデシリアライゼーション**
   - `app/controllers/posts_controller.rb` - `Marshal.load()`の使用
   
9. **ハードコードされた認証情報**
   - `config/initializers/app_config.rb` - APIキー、パスワード、秘密鍵のハードコード
   
10. **プレーンテキストパスワード保存**
    - `app/models/user.rb` - パスワードのプレーンテキスト保存
    - `db/migrate/..._create_users.rb` - password_digestの代わりにpasswordカラム

11. **CSRFトークンのスキップ**
    - `app/controllers/posts_controller.rb` - `skip_before_action :verify_authenticity_token`

12. **タイミング攻撃**
    - `app/controllers/users_controller.rb` - 単純な`==`比較でのパスワード検証

### コードスメル（Reek、RubyCriticで検出可能）

1. **長いメソッド**
   - `app/helpers/users_helper.rb` - `format_user_info`
   - `app/services/user_service.rb` - `process_user_data`
   
2. **長いパラメータリスト**
   - `app/models/post.rb` - `initialize_post`
   - `app/helpers/users_helper.rb` - `create_user_summary`
   
3. **Feature Envy**
   - `app/models/user.rb` - `can_edit_post?`
   
4. **重複コード**
   - `app/helpers/users_helper.rb` - `admin_email`と`moderator_email`
   
5. **ネストしたイテレータ**
   - `app/models/post.rb` - `complex_processing`
   
6. **多すぎるインスタンス変数**
   - `app/models/user.rb` - `setup_user_data`
   
7. **意味不明な変数名**
   - `app/models/user.rb` - `x`メソッド
   - `app/services/user_service.rb` - 一文字変数

8. **Control Couple**
   - `app/controllers/users_controller.rb` - `create`アクション

### スタイル違反（RuboCopで検出可能）

1. **行が長すぎる**
   - `app/services/user_service.rb` - 120文字以上の行
   
2. **演算子周りのスペース不足**
   - `app/services/user_service.rb` - 複数箇所
   
3. **メソッドが長すぎる**
   - 複数のファイル
   
4. **循環的複雑度が高い**
   - `app/services/user_service.rb` - `complex_check`
   
5. **未使用のメソッド引数**
   - `app/services/user_service.rb` - `calculate`
   
6. **空のメソッド**
   - `app/services/user_service.rb` - `placeholder`
   
7. **クラス変数の使用**
   - `app/services/user_service.rb` - `@@instance_count`

### Rails Best Practices違反

1. **バリデーションの欠如**
   - `app/models/user.rb` - name、email、passwordのバリデーションなし
   - `app/models/post.rb` - title、contentのバリデーションなし
   
2. **N+1クエリ**
   - `app/controllers/posts_controller.rb` - `index`アクションで`includes`なし
   
3. **認証フィルターの欠如**
   - `app/controllers/users_controller.rb` - `before_action`なし
   
4. **認可チェックの欠如**
   - 複数のコントローラーアクション
   
5. **インデックスの欠如**
   - `db/migrate/..._create_users.rb` - emailカラムにインデックスなし

## 注意事項

⚠️ **警告**: このコードは教育目的の脆弱性デモンストレーション用です。本番環境では絶対に使用しないでください。

## ライセンス

MIT License

