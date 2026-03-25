#!/bin/bash
# ===================================
# Rangvis - 快速启动脚本
# ===================================

set -e

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  Rangvis 快速启动脚本${NC}"
echo -e "${GREEN}================================${NC}"
echo ""

# 检查 .env 文件是否存在
if [ ! -f .env ]; then
    echo -e "${YELLOW}未找到 .env 文件，正在从 .env.example 创建...${NC}"
    cp .env.example .env
    echo -e "${GREEN}✓ .env 文件已创建${NC}"
    echo -e "${YELLOW}请编辑 .env 文件配置必要的环境变量${NC}"
    echo ""
fi

# 检查 Docker 是否安装
if ! command -v docker &> /dev/null; then
    echo -e "${RED}✗ 未找到 Docker，请先安装 Docker${NC}"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo -e "${RED}✗ 未找到 Docker Compose，请先安装 Docker Compose${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Docker 和 Docker Compose 已安装${NC}"
echo ""

# 询问用户操作
echo "请选择操作："
echo "1) 启动服务"
echo "2) 停止服务"
echo "3) 重启服务"
echo "4) 查看日志"
echo "5) 查看状态"
echo "6) 重新构建并启动"
echo "7) 退出"
echo ""
read -p "请输入选项 (1-7): " choice

case $choice in
    1)
        echo -e "${GREEN}正在启动服务...${NC}"
        docker-compose -f ./docker/docker-compose.yml up -d
        echo -e "${GREEN}✓ 服务已启动${NC}"
        echo ""
        echo "访问地址: http://localhost:8000"
        ;;
    2)
        echo -e "${YELLOW}正在停止服务...${NC}"
        docker-compose -f ./docker/docker-compose.yml down
        echo -e "${GREEN}✓ 服务已停止${NC}"
        ;;
    3)
        echo -e "${YELLOW}正在重启服务...${NC}"
        docker-compose -f ./docker/docker-compose.yml restart
        echo -e "${GREEN}✓ 服务已重启${NC}"
        ;;
    4)
        echo -e "${GREEN}查看日志 (Ctrl+C 退出)...${NC}"
        docker-compose -f ./docker/docker-compose.yml logs -f
        ;;
    5)
        echo -e "${GREEN}服务状态:${NC}"
        docker-compose -f ./docker/docker-compose.yml ps
        ;;
    6)
        echo -e "${YELLOW}正在重新构建并启动...${NC}"
        docker-compose -f ./docker/docker-compose.yml up -d --build
        echo -e "${GREEN}✓ 服务已重新构建并启动${NC}"
        echo ""
        echo "访问地址: http://localhost:8000"
        ;;
    7)
        echo -e "${GREEN}退出${NC}"
        exit 0
        ;;
    *)
        echo -e "${RED}无效的选项${NC}"
        exit 1
        ;;
esac
