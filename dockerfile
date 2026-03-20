# 直接引用官方镜像
FROM ghcr.io/metatube-community/metatube-server:latest

# 暴露端口
EXPOSE 8080

# 启动命令：内存模式 + 跳过更新检查
CMD ["/metatube-server", "-addr", "0.0.0.0:8080", "-db", ":memory:", "-s"]
