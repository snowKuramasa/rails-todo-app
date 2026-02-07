# rails-todo-app

## 目的
Docker 環境で Rails + PostgreSQL を起動するための手順をまとめています。

## 目次
- [目的](#目的)
- [事前準備](#事前準備)
- [コンテナの起動/停止/再起動](#コンテナの起動停止再起動)
- [初回セットアップ](#初回セットアップ)
- [Gem 更新時の手順](#gem-更新時の手順)
- [アクセス](#アクセス)
- [開発メモ（手順/順番）](#開発メモ手順順番)

## 事前準備
- Docker Desktop を起動しておく

## コンテナの起動/停止/再起動
### 起動（バックグラウンド）
`docker compose up -d`

### 停止
`docker compose stop`

### 再起動
`docker compose restart`

### 停止して削除（ボリュームは残す）
`docker compose down`

### DBを含めて完全に削除（※DBデータが消えます）
`docker compose down -v`

## 初回セットアップ
### Gemのインストール
`docker compose run --rm web bundle install`

### DB作成/マイグレーション
`docker compose run --rm web bin/rails db:prepare`

## Gem 更新時の手順
Gemfile / Gemfile.lock を更新したら以下を実行してください。

1) Gemのインストール
`docker compose run --rm web bundle install`

2) （必要に応じて）DB反映
`docker compose run --rm web bin/rails db:migrate`

## アクセス
- http://localhost:3000

## 開発メモ（手順/順番）
1) モデル生成（マイグレーションも作成される）
2) `db:migrate` で DB 反映＆ `db/schema.rb` 更新
3) コントローラ/ルーティング/ビュー作成
