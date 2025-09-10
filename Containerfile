FROM registry.access.redhat.com/ubi9/ubi-minimal:latest

# /tmpディレクトリを作成し、アクセス権を設定
RUN mkdir /work && chmod 777 /work

# dnfでtarをインストール
RUN microdnf -y install tar && microdnf clean all

# コンテナが非特権ユーザーで実行されることを推奨
USER 1001