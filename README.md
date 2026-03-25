# Rangvis

欢迎来到 Rangvis 项目！

## 📋 目录

- [功能特性](#-功能特性)
- [快速开始](#-快速开始)
  - [方式一：本地运行](#方式一本地运行)
  - [方式二：Docker 部署](#方式二docker-部署)
- [配置说明](#-配置说明)
- [开发指南](#-开发指南)
- [常见问题](#-常见问题)
- [贡献指南](#-贡献指南)
- [许可证](#-许可证)

## ✨ 功能特性

- 🚀 快速部署：支持本地运行和 Docker 部署
- 🔧 灵活配置：通过环境变量轻松配置
- 📦 容器化：使用 Docker 实现跨平台部署
- 🔄 自动重启：支持服务自动重启
- 📊 日志管理：完整的日志记录和管理

## 🚀 快速开始

### 方式一：本地运行

#### 1. 克隆项目

```bash
git clone https://github.com/rangvis/rangvis.git
cd rangvis
```

#### 2. 安装依赖

```bash
# 如果有 requirements.txt
pip install -r requirements.txt

# 或者使用虚拟环境
python -m venv venv
source venv/bin/activate  # Linux/Mac
# 或
venv\Scripts\activate  # Windows
pip install -r requirements.txt
```

#### 3. 配置环境变量

```bash
# 复制配置模板
cp .env.example .env

# 编辑配置文件
vim .env
# 或
nano .env
```

#### 4. 运行程序

```bash
python main.py
# 或根据项目实际启动方式运行
```

### 方式二：Docker 部署

Docker 部署是推荐的部署方式，无需配置 Python 环境，开箱即用。

#### 前置要求

- Docker
- Docker Compose

#### 1. 克隆项目

```bash
git clone https://github.com/rangvis/rangvis.git
cd rangvis
```

#### 2. 配置环境变量

```bash
# 复制配置模板
cp .env.example .env

# 编辑配置文件
vim .env
```

#### 3. 启动服务

```bash
# 构建并启动容器
docker-compose -f ./docker/docker-compose.yml up -d

# 查看运行状态
docker-compose -f ./docker/docker-compose.yml ps

# 查看日志
docker-compose -f ./docker/docker-compose.yml logs -f
```

#### 4. 停止服务

```bash
# 停止服务
docker-compose -f ./docker/docker-compose.yml down

# 停止并删除数据卷（谨慎使用）
docker-compose -f ./docker/docker-compose.yml down -v
```

#### Docker 常用命令

```bash
# 重启服务
docker-compose -f ./docker/docker-compose.yml restart

# 重新构建镜像
docker-compose -f ./docker/docker-compose.yml build

# 进入容器
docker-compose -f ./docker/docker-compose.yml exec app bash

# 查看容器资源使用
docker stats rangvis-app
```

## ⚙️ 配置说明

所有配置项都在 `.env` 文件中设置。主要配置项包括：

### 基础配置

```env
# 应用端口
APP_PORT=8000

# 日志级别（DEBUG/INFO/WARNING/ERROR）
LOG_LEVEL=INFO

# 数据目录
DATA_DIR=./data
```

### 定时任务配置

```env
# 是否启用定时任务
SCHEDULE_ENABLED=false

# 执行时间（24小时制）
SCHEDULE_TIME=18:00
```

更多配置项请参考 `.env.example` 文件。

## 🛠️ 开发指南

### 项目结构

```
rangvis/
├── docker/              # Docker 相关配置
│   ├── Dockerfile       # Docker 镜像构建文件
│   └── docker-compose.yml  # Docker Compose 配置
├── data/                # 数据目录（运行时生成）
├── logs/                # 日志目录（运行时生成）
├── .env.example         # 环境变量配置模板
├── .dockerignore        # Docker 构建忽略文件
├── .gitignore           # Git 忽略文件
└── README.md            # 项目说明文档
```

### 本地开发

```bash
# 1. 创建虚拟环境
python -m venv venv
source venv/bin/activate

# 2. 安装依赖
pip install -r requirements.txt

# 3. 配置环境变量
cp .env.example .env

# 4. 运行开发服务
python main.py
```

### Docker 开发

```bash
# 构建开发镜像
docker-compose -f ./docker/docker-compose.yml build

# 运行开发容器
docker-compose -f ./docker/docker-compose.yml up
```

## ❓ 常见问题

### Q: Docker 容器无法访问？

A: 检查以下几点：
1. 确认容器是否正常运行：`docker ps`
2. 检查端口映射是否正确
3. 查看容器日志：`docker-compose -f ./docker/docker-compose.yml logs`

### Q: 如何修改端口？

A: 在 `.env` 文件中修改 `APP_PORT` 变量，然后重启服务。

### Q: 数据如何持久化？

A: Docker 部署时，`data` 和 `logs` 目录已经通过 volume 挂载，数据会持久化到宿主机。

### Q: 如何更新镜像？

```bash
# 拉取最新代码
git pull

# 重新构建并启动
docker-compose -f ./docker/docker-compose.yml up -d --build
```

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建特性分支：`git checkout -b feature/AmazingFeature`
3. 提交更改：`git commit -m 'Add some AmazingFeature'`
4. 推送到分支：`git push origin feature/AmazingFeature`
5. 提交 Pull Request

## 📄 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 📞 联系方式

如有问题或建议，欢迎通过以下方式联系：

- 提交 [Issue](https://github.com/rangvis/rangvis/issues)
- 发起 [Pull Request](https://github.com/rangvis/rangvis/pulls)

---

⭐ 如果这个项目对你有帮助，请给个 Star 支持一下！
