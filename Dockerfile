FROM ruby:3.3

# 開発時の基本環境変数（言語/タイムゾーン/Bundle設定）
ENV LANG=C.UTF-8 \
    TZ=Asia/Tokyo \
    BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3

# 必要なパッケージをインストール
RUN apt-get update -y && apt-get install -y --no-install-recommends \
    # Rubyのネイティブ拡張ビルドに必要
    build-essential \
    # PostgreSQLクライアント/ヘッダ
    libpq-dev \
    # JSランタイム（Railsのアセット等で必要）
    nodejs \
    # git依存のGem取得に必要
    git \
    && rm -rf /var/lib/apt/lists/*

# Railsアプリの作業ディレクトリ
WORKDIR /rails

# アプリをコンテナへコピー
COPY . /rails

# Bundler/Rails をインストール
RUN gem update --system && gem install bundler && gem install rails

# 起動時に依存を入れ、PIDファイルを掃除してRailsを起動
CMD ["bash", "-lc", "bundle install && rm -f /rails/tmp/pids/server.pid && bundle exec rails server -b 0.0.0.0 -p 3000"]
