FROM ghcr.io/metatube-community/metatube-server:latest

# 1. 设置工作目录
WORKDIR /tmp

# 2. 核心配置：Render 默认会分配一个端口，我们通过变量捕获它
# 禁用联网检查更新，防止启动卡死
ENV METATUBE_AUTO_CHECK_UPDATE=false

# 3. 暴露端口（Render 习惯用 10000 端口，但它会自动映射）
EXPOSE 10000

# 4. 启动命令：强制指定端口和内存数据库
# 使用 -s 跳过启动时的规则更新，实现秒开
CMD ["/metatube-server", "-addr", "0.0.0.0:10000", "-db", ":memory:", "-s"]
