# Dockerfile
# １. Node.jsが入ったベースのOSイメージを使う
FROM node:18-alpine

# ２．コンテナ内の作業ディレクトリ作成
WORKDIR /app

# ３．パッケージ情報をコピーしてインストール
COPY package.json ./
RUN npm install

# ４．ソースコードをコピー
COPY . . 

# ５．3000番ポートを開放してサーバー起動
EXPOSE 3000
CMD ["node", "server.js"]
