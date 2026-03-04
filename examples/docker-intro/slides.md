---
theme: whulug
layout: cover
canvasWidth: 980
fonts:
  sans: 'Noto Sans SC'
  mono: 'Fira Code'
---

# Docker 入门指南

:: subtitle ::
从安装到部署：容器化你的第一个应用

---
layout: disclaimer
---

本讲座旨在分享 Docker 容器化技术的实践经验，内容基于个人经历和社区最佳实践。

技术选型没有标准答案，只有适合当前场景的方案。请结合自身情况理性参考。

---
layout: toc
start: 0
---

- 第零部分：什么是 Docker
- 第一部分：安装与配置
- 第二部分：核心概念
- 第三部分：实战演练
- 第四部分：最佳实践

---
layout: center
---

# 为什么要学 Docker？

## "在我电脑上能跑"

:: header ::
讲座介绍

---
layout: page
---

# 你可能会遇到这些情况

- **环境不一致**：开发机OK，测试机报错
- **依赖地狱**：各种版本冲突，配环境配到崩溃
- **部署困难**：上线一堆问题，回滚更痛苦
- **资源浪费**：每台服务器只跑一个服务

:: header ::
常见问题

---
layout: page
---

## 这不是你的问题，是传统的痛

传统部署：
- ❌ 环境配置复杂
- ❌ 难以复现
- ❌ 扩展困难

**Docker 解决方案**：
- ✅ 一次构建，到处运行
- ✅ 环境隔离，互不干扰
- ✅ 快速部署，弹性伸缩

:: header ::
解决方案

---
layout: section
number: '00'
---

# 第零部分

:: subtitle ::
什么是 Docker

---
layout: page
---

# Docker 是什么

**Docker 是一个容器化平台**

| 概念 | 类比 | 说明 |
|------|------|------|
| 镜像 (Image) | 类 (Class) | 只读模板，包含应用和依赖 |
| 容器 (Container) | 对象 (Object) | 镜像的运行实例 |
| 仓库 (Registry) | Maven/PIP | 存储和分发镜像 |

:: header ::
核心概念

---
layout: page
---

# 容器 vs 虚拟机

:: header ::
技术对比

**虚拟机**：
- 完整操作系统
- 启动慢（分钟级）
- 资源占用大

**容器**：
- 共享宿主机内核
- 启动快（秒级）
- 轻量级隔离

---
layout: section
number: '01'
---

# 第一部分

:: subtitle ::
安装与配置

---
layout: page
---

# 安装 Docker

## macOS / Windows

```bash
# 下载 Docker Desktop
# https://www.docker.com/products/docker-desktop
```

## Linux (Ubuntu/Debian)

```bash
# 安装依赖
sudo apt-get update
sudo apt-get install ca-certificates curl gnupg

# 添加 Docker 官方 GPG 密钥
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# 安装 Docker
sudo apt-get install docker-ce docker-ce-cli containerd.io
```

:: header ::
安装指南

---
layout: page
---

# 验证安装

```bash
# 查看版本
docker --version
# Docker version 24.0.0, build xxx

# 运行测试容器
docker run hello-world

# 查看容器列表
docker ps -a
```

:: header ::
验证安装

---
layout: section
number: '02'
---

# 第二部分

:: subtitle ::
核心概念

---
layout: page
---

# Dockerfile

**定义镜像构建步骤的脚本**

```dockerfile
# 基础镜像
FROM node:18-alpine

# 设置工作目录
WORKDIR /app

# 复制依赖文件
COPY package*.json ./

# 安装依赖
RUN npm install

# 复制应用代码
COPY . .

# 暴露端口
EXPOSE 3000

# 启动命令
CMD ["npm", "start"]
```

:: header ::
镜像构建

---
layout: page
---

# 常用命令

```bash
# 构建镜像
docker build -t myapp:1.0 .

# 运行容器
docker run -d -p 3000:3000 myapp:1.0

# 查看日志
docker logs -f container_id

# 进入容器
docker exec -it container_id /bin/sh

# 停止容器
docker stop container_id
```

:: header ::
命令速查

---
layout: two-cols
---

# 数据管理

:: left ::

## 数据卷 (Volume)

持久化数据，独立于容器生命周期

```bash
# 创建卷
docker volume create mydata

# 使用卷
docker run -v mydata:/data myapp
```

:: right ::

## 绑定挂载 (Bind Mount)

将主机目录挂载到容器

```bash
# 挂载本地目录
docker run -v $(pwd):/app myapp
```

---
layout: section
number: '03'
---

# 第三部分

:: subtitle ::
实战演练

---
layout: page
---

# 实战：容器化 Flask 应用

**目标**：将一个 Python Flask 应用容器化

**步骤**：
1. 准备应用代码
2. 编写 Dockerfile
3. 构建镜像
4. 运行容器

:: header ::
实战演练

---
layout: page
---

# 应用代码

```python
# app.py
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    return 'Hello, Docker!'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
```

```
# requirements.txt
flask==2.3.0
```

:: header ::
应用代码

---
layout: page
---

# Dockerfile

```dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
```

:: header ::
Dockerfile

---
layout: page
---

# 构建与运行

```bash
# 构建镜像
docker build -t flask-demo:1.0 .

# 运行容器
docker run -d -p 5000:5000 flask-demo:1.0

# 访问应用
curl http://localhost:5000
# Hello, Docker!
```

:: header ::
运行应用

---
layout: section
number: '04'
---

# 第四部分

:: subtitle ::
最佳实践

---
layout: page
---

# Dockerfile 最佳实践

1. **使用多阶段构建** - 减小镜像体积
2. **指定具体版本** - 避免 `latest` 标签
3. **利用缓存** - 将不常变的指令放前面
4. **使用 .dockerignore** - 排除不需要的文件
5. **最小化镜像** - 使用 alpine 等轻量基础镜像

:: header ::
最佳实践

---
layout: page
---

# 多阶段构建示例

```dockerfile
# 构建阶段
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# 生产阶段
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
```

:: header ::
多阶段构建

---
layout: page
---

# 核心要点回顾

1. **镜像** - 应用的打包格式，只读模板
2. **容器** - 镜像的运行实例，轻量级隔离
3. **Dockerfile** - 定义镜像构建步骤
4. **数据卷** - 持久化数据，独立于容器

:: header ::
总结

---
layout: center
---

# 下一步行动

## 今天就可以开始

1. 安装 Docker
2. 跑通 hello-world
3. 容器化你的一个应用
4. 学习 Docker Compose

---
layout: cover
---

# 感谢聆听

:: subtitle ::
Questions & Discussion

## 资源与联系

- Docker 官方文档: https://docs.docker.com
- Docker Hub: https://hub.docker.com
- 示例代码: https://github.com/yourname/docker-intro

:: header ::
致谢
