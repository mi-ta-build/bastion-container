FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

# /workディレクトリを作成し、アクセス権を設定
RUN mkdir /work && chmod 777 /work

# dnfでnginx、tarをインストール
RUN microdnf -y install nginx tar && microdnf clean all

# コンテナ起動時にnginxをフォアグラウンドで実行
# -g 'daemon off;'は、nginxをバックグラウンドで実行させないための設定
CMD ["nginx", "-g", "daemon off;"]
