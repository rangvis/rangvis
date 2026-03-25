# Docker 部署指南

本文档提供 Rangvis 项目的 Docker 部署详细说明。

## 📋 前置要求

- Docker 20.10+
- Docker Compose 1.29+
- 2GB 可用内存
- 10GB 可用磁盘空间

## 🚀 快速开始

### 使用快速启动脚本（推荐）

```bash
# 克隆项目
git clone https://github.com/rangvis/rangvis.git
cd rangvis

# 运行快速启动脚本
./start.sh
```

脚本会自动：
1. 检查 Docker 环境
2. 创建 .env 配置文件（如果不存在）
3. 提供交互式菜单进行操作

### 手动部署

#### 1. 配置环境变量

```bash
# 复制配置模板
cp .env.example .env

# 编辑配置
vim .env
```

#### 2. 启动服务

```bash
# 启动服务（后台运行）
docker-compose -f ./docker/docker-compose.yml up -d

# 查看服务状态
docker-compose -f ./docker/docker-compose.yml ps

# 查看日志
docker-compose -f ./docker/docker-compose.yml logs -f
```

#### 3. 访问服务

服务启动后，访问：http://localhost:8000

## 🔧 配置说明

### 环境变量

所有配置通过 `.env` 文件进行设置：

```env
# 应用端口
APP_PORT=8000

# 日志级别
LOG_LEVEL=INFO

# 数据目录
DATA_DIR=./data

# 定时任务
SCHEDULE_ENABLED=false
SCHEDULE_TIME=18:00
```

### 端口配置

默认端口是 8000，修改方法：

1. 在 `.env` 文件中修改 `APP_PORT`
2. 重启服务：`docker-compose -f ./docker/docker-compose.yml restart`

### 数据持久化

以下目录会自动持久化到宿主机：

- `./data` - 应用数据
- `./logs` - 应用日志

数据保存在项目根目录下，即使容器删除，数据也不会丢失。

## 🛠️ 常用操作

### 启动和停止

```bash
# 启动服务
docker-compose -f ./docker/docker-compose.yml up -d

# 停止服务
docker-compose -f ./docker/docker-compose.yml down

# 重启服务
docker-compose -f ./docker/docker-compose.yml restart
```

### 日志查看

```bash
# 查看所有日志
docker-compose -f ./docker/docker-compose.yml logs

# 实时查看日志
docker-compose -f ./docker/docker-compose.yml logs -f

# 查看最近100行日志
docker-compose -f ./docker/docker-compose.yml logs --tail=100
```

### 更新和重建

```bash
# 拉取最新代码
git pull

# 重新构建镜像
docker-compose -f ./docker/docker-compose.yml build

# 重新构建并启动
docker-compose -f ./docker/docker-compose.yml up -d --build
```

### 进入容器

```bash
# 进入容器 bash
docker-compose -f ./docker/docker-compose.yml exec app bash

# 或使用 sh（如果 bash 不可用）
docker-compose -f ./docker/docker-compose.yml exec app sh
```

### 清理数据

```bash
# 停止并删除容器（保留数据）
docker-compose -f ./docker/docker-compose.yml down

# 停止并删除容器和数据卷（危险操作）
docker-compose -f ./docker/docker-compose.yml down -v
```

## 📊 资源管理

### 查看资源使用

```bash
# 查看容器资源使用情况
docker stats rangvis-app

# 查看容器详细信息
docker inspect rangvis-app
```

### 资源限制

在 `docker-compose.yml` 中已配置资源限制：

```yaml
deploy:
  resources:
    limits:
      memory: 512M
    reservations:
      memory: 256M
```

可根据实际需要调整。

## 🐛 故障排查

### 容器无法启动

1. 查看日志：
   ```bash
   docker-compose -f ./docker/docker-compose.yml logs
   ```

2. 检查端口占用：
   ```bash
   netstat -tuln | grep 8000
   # 或
   lsof -i :8000
   ```

3. 检查 Docker 服务：
   ```bash
   docker info
   ```

### 容器频繁重启

1. 检查日志找出错误原因
2. 检查 .env 配置是否正确
3. 检查磁盘空间是否充足

### 无法访问服务

1. 确认容器正在运行：
   ```bash
   docker ps | grep rangvis
   ```

2. 检查端口映射：
   ```bash
   docker port rangvis-app
   ```

3. 检查防火墙设置

## 🔐 安全建议

1. 不要将 `.env` 文件提交到版本控制
2. 定期更新 Docker 镜像
3. 使用非 root 用户运行容器（如需要）
4. 限制容器资源使用
5. 定期备份数据目录

## 📚 更多资源

- [Docker 官方文档](https://docs.docker.com/)
- [Docker Compose 文档](https://docs.docker.com/compose/)
- [项目 README](../README.md)

## 💡 提示

- 使用 `./start.sh` 脚本可以更方便地管理服务
- 生产环境建议使用反向代理（如 Nginx）
- 定期备份 `data` 和 `logs` 目录
- 监控容器资源使用情况

## ❓ 常见问题

### Q: 如何修改时区？

A: 在 `.env` 文件中设置：
```env
TZ=Asia/Shanghai
```

### Q: 如何使用自定义网络？

A: 在 `docker-compose.yml` 中添加：
```yaml
networks:
  custom_network:
    driver: bridge
```

### Q: 如何添加多个服务？

A: 在 `docker-compose.yml` 的 `services` 部分添加新服务配置。

---

如有其他问题，请提交 [Issue](https://github.com/rangvis/rangvis/issues)。
