FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

# /workディレクトリを作成し、アクセス権を設定
# oc cp -r が適切に動作するために必要
RUN mkdir /work \
    && chmod 1777 /work

RUN microdnf -y install nginx tar \
    && microdnf clean all \
    && mkdir -p /var/log/nginx /var/cache/nginx /var/lib/nginx \
    && chown -R 1001:0 /var/log/nginx /var/cache/nginx /var/lib/nginx \
    && chmod -R g+rwX /var/log/nginx /var/cache/nginx /var/lib/nginx

# コンテナが非特権ユーザーで実行されることを推奨
USER 1001

# nginxの設定ファイルをコンテナにコピー
# コンテナのデフォルト設定を上書き
COPY nginx.conf /etc/nginx/nginx.conf

# コンテナ起動時にnginxをフォアグラウンドで実行
# -g 'daemon off;'は、nginxをバックグラウンドで実行させないための設定
CMD ["nginx", "-g", "daemon off;"]