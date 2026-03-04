# Docker 入门指南

## 课程信息

- **时间**: 2 小时
- **目标受众**: 开发者、运维工程师、技术爱好者
- **前置知识**: 基础 Linux 命令、了解 Web 应用
- **预期收获**: 掌握 Docker 核心概念，能够容器化自己的应用

---

## 封面

### 讲座主题

《Docker 入门指南：从安装到部署》

本讲座面向 Docker 初学者，通过理论讲解 + 实战演练的方式，帮助你快速掌握容器化技术的基础知识和实践技能。

### 讲师介绍

- **姓名**: （待填写）
- **背景**: （待填写）
- **联系方式**: （待填写）

---

## 为什么要学 Docker？

### "在我电脑上能跑"

这是程序员最经典的笑话，也是最痛的经历。

### 常见痛点

**1. 环境不一致**
- 开发环境配置好了，测试环境出问题
- Windows 开发的代码，Linux 服务器跑不起来
- Python 2 vs Python 3 的噩梦

**2. 依赖地狱**
- 项目 A 需要 Node 14，项目 B 需要 Node 16
- 全局安装的包版本冲突
- 系统库版本不兼容

**3. 部署困难**
- 上线步骤复杂，容易出错
- 回滚更痛苦，没有版本控制
- 测试环境与生产环境差异大

**4. 资源浪费**
- 每台服务器只跑一个服务
- 虚拟机开销大，启动慢
- 难以充分利用服务器资源

### Docker 的解决方案

| 问题 | Docker 方案 |
|------|-------------|
| 环境不一致 | 一次构建，到处运行 |
| 依赖冲突 | 容器隔离，互不干扰 |
| 部署困难 | 镜像版本控制，快速部署 |
| 资源浪费 | 轻量级容器，高密度部署 |

---

## 第零部分：什么是 Docker

### 0.1 Docker 简介

**Docker 是一个开源的容器化平台**，让开发者可以打包应用及其依赖到一个可移植的容器中，然后发布到任何流行的 Linux 或 Windows 机器上。

#### 核心概念

**镜像 (Image)**
- 类似于面向对象中的**类 (Class)**
- 只读模板，包含运行应用所需的一切
- 包括：代码、运行时、库、环境变量、配置文件

**容器 (Container)**
- 类似于**对象 (Object)**
- 镜像的运行实例
- 可以被创建、启动、停止、删除

**仓库 (Registry)**
- 类似于 Maven Central 或 PyPI
- 存储和分发镜像的服务
- Docker Hub 是默认的公共仓库

### 0.2 容器 vs 虚拟机

| 特性 | 虚拟机 (VM) | Docker 容器 |
|------|-------------|-------------|
| 启动时间 | 分钟级 | 秒级 |
| 资源占用 | 占用整个操作系统 | 共享宿主机内核 |
| 隔离级别 | 硬件级隔离 | 进程级隔离 |
| 镜像大小 | GB 级别 | MB 级别 |
| 性能 | 有虚拟化开销 | 接近原生性能 |
| 移植性 | 依赖特定虚拟化平台 | 跨平台兼容 |

**容器优势**：
- 更轻量：不需要完整的操作系统
- 更快：秒级启动
- 更高效：单台机器可以运行更多实例
- 更便携：一次构建，到处运行

---

## 第一部分：安装与配置

### 1.1 安装 Docker

#### macOS

1. 下载 Docker Desktop：https://www.docker.com/products/docker-desktop
2. 双击安装包，拖拽到 Applications
3. 打开 Docker Desktop，等待启动完成
4. 验证安装：`docker --version`

#### Windows

1. 下载 Docker Desktop（需要 Windows 10/11 Pro 或 Enterprise）
2. 安装过程中可能需要启用 WSL2
3. 重启后打开 Docker Desktop
4. 验证安装：`docker --version`

#### Linux (Ubuntu/Debian)

```bash
# 更新包索引
sudo apt-get update

# 安装依赖
sudo apt-get install ca-certificates curl gnupg

# 添加 Docker 官方 GPG 密钥
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# 添加仓库
sudo chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 安装 Docker
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io

# 将当前用户加入 docker 组（避免每次使用 sudo）
sudo usermod -aG docker $USER
newgrp docker
```

### 1.2 验证安装

```bash
# 查看 Docker 版本
docker --version
# 输出类似：Docker version 24.0.0, build abc123

# 运行测试容器
docker run hello-world

# 查看容器列表（包括已停止的）
docker ps -a

# 查看本地镜像
docker images
```

### 练习 1

1. 在你的机器上安装 Docker
2. 运行 `docker run hello-world` 并观察输出
3. 查看生成的容器和镜像

---

## 第二部分：核心概念

### 2.1 Dockerfile

**Dockerfile 是一个文本文件**，包含一系列指令，用于自动化构建 Docker 镜像。

#### 常用指令

| 指令 | 说明 | 示例 |
|------|------|------|
| FROM | 指定基础镜像 | `FROM node:18-alpine` |
| WORKDIR | 设置工作目录 | `WORKDIR /app` |
| COPY | 复制文件 | `COPY . /app` |
| RUN | 执行命令 | `RUN npm install` |
| EXPOSE | 暴露端口 | `EXPOSE 3000` |
| CMD | 容器启动命令 | `CMD ["npm", "start"]` |
| ENV | 设置环境变量 | `ENV NODE_ENV=production` |

#### 示例 Dockerfile

```dockerfile
# 使用官方 Node.js 运行时作为基础镜像
FROM node:18-alpine

# 设置容器内的工作目录
WORKDIR /usr/src/app

# 复制 package.json 和 package-lock.json
COPY package*.json ./

# 安装依赖
RUN npm ci --only=production

# 复制应用代码
COPY . .

# 暴露端口
EXPOSE 3000

# 定义启动命令
CMD ["node", "server.js"]
```

### 2.2 常用命令

#### 镜像管理

```bash
# 构建镜像
docker build -t myapp:1.0 .

# 查看镜像列表
docker images

# 删除镜像
docker rmi myapp:1.0

# 给镜像打标签
docker tag myapp:1.0 myapp:latest

# 推送镜像到仓库
docker push username/myapp:1.0

# 从仓库拉取镜像
docker pull username/myapp:1.0
```

#### 容器管理

```bash
# 运行容器
docker run -d -p 3000:3000 --name myapp myapp:1.0

# 参数说明：
# -d: 后台运行 (detached)
# -p: 端口映射 (主机端口:容器端口)
# --name: 指定容器名称

# 查看运行中的容器
docker ps

# 查看所有容器（包括已停止）
docker ps -a

# 停止容器
docker stop myapp

# 启动已停止的容器
docker start myapp

# 重启容器
docker restart myapp

# 删除容器
docker rm myapp

# 查看容器日志
docker logs -f myapp

# 进入容器内部
docker exec -it myapp /bin/sh
```

### 2.3 数据管理

#### 数据卷 (Volume)

Docker 卷是持久化数据的首选方式，数据独立于容器生命周期。

```bash
# 创建卷
docker volume create mydata

# 查看卷列表
docker volume ls

# 使用卷运行容器
docker run -v mydata:/data myapp

# 删除卷
docker volume rm mydata
```

#### 绑定挂载 (Bind Mount)

将主机的目录或文件挂载到容器中，适合开发环境。

```bash
# 挂载本地目录到容器
docker run -v $(pwd):/app myapp

# 使用 --mount 语法（更推荐）
docker run --mount type=bind,source=$(pwd),target=/app myapp
```

**卷 vs 绑定挂载**：
- **卷**：由 Docker 管理，适合持久化数据
- **绑定挂载**：直接挂载主机路径，适合开发时的实时同步

### 练习 2

1. 编写一个简单应用的 Dockerfile
2. 构建镜像并运行容器
3. 尝试进入容器内部查看文件系统
4. 停止、重启、删除容器

---

## 第三部分：实战演练

### 3.1 实战目标

将一个 Python Flask Web 应用容器化，包含：
- 应用代码
- 依赖管理
- Dockerfile 编写
- 镜像构建和运行

### 3.2 应用代码

创建项目目录结构：

```
flask-demo/
├── app.py
├── requirements.txt
└── Dockerfile
```

**app.py**：

```python
from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def hello():
    return jsonify({
        'message': 'Hello, Docker!',
        'status': 'success'
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
```

**requirements.txt**：

```
flask==2.3.0
```

### 3.3 Dockerfile

```dockerfile
# 使用 Python 3.11 轻量镜像
FROM python:3.11-slim

# 设置工作目录
WORKDIR /app

# 复制依赖文件
COPY requirements.txt .

# 安装依赖（不使用缓存减小镜像体积）
RUN pip install --no-cache-dir -r requirements.txt

# 复制应用代码
COPY app.py .

# 暴露端口
EXPOSE 5000

# 启动应用
CMD ["python", "app.py"]
```

### 3.4 构建与运行

```bash
# 进入项目目录
cd flask-demo

# 构建镜像
docker build -t flask-demo:1.0 .

# 查看构建的镜像
docker images flask-demo

# 运行容器
docker run -d -p 5000:5000 --name my-flask-app flask-demo:1.0

# 验证运行状态
docker ps

# 测试应用
curl http://localhost:5000
# {"message":"Hello, Docker!","status":"success"}

curl http://localhost:5000/health
# {"status":"healthy"}

# 查看日志
docker logs -f my-flask-app

# 停止容器
docker stop my-flask-app

# 删除容器
docker rm my-flask-app
```

### 练习 3

1. 按照步骤完成 Flask 应用的容器化
2. 修改应用代码，添加一个新接口
3. 重新构建镜像并验证新功能
4. 尝试使用数据卷持久化日志

---

## 第四部分：最佳实践

### 4.1 Dockerfile 最佳实践

#### 1. 使用多阶段构建

减小最终镜像体积，只保留运行时需要的文件。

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

#### 2. 指定具体版本

避免使用 `latest` 标签，确保构建可重现。

```dockerfile
# 不推荐
FROM node:latest

# 推荐
FROM node:18.16.0-alpine
```

#### 3. 优化层缓存

将不常变化的指令放在前面，充分利用缓存。

```dockerfile
# 先复制依赖文件（变化少）
COPY package*.json ./
RUN npm ci

# 后复制应用代码（变化多）
COPY . .
```

#### 4. 使用 .dockerignore

排除不需要的文件，减小镜像体积。

**.dockerignore**：

```
node_modules
.git
.env
*.md
.github
tests
docs
```

#### 5. 使用非 root 用户

提高容器安全性。

```dockerfile
FROM node:18-alpine

# 创建非 root 用户
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nodejs -u 1001

# 切换到非 root 用户
USER nodejs
```

### 4.2 常见误区

| 误区 | 正确做法 |
|------|----------|
| 在一个容器里运行多个服务 | 一个容器只运行一个进程 |
| 把敏感信息写在 Dockerfile | 使用环境变量或密钥管理 |
| 镜像越大越好 | 保持镜像精简，减少攻击面 |
| 忽略日志管理 | 配置日志驱动，避免容器膨胀 |
| 不设置资源限制 | 使用 --memory 和 --cpus 限制 |

### 4.3 下一步学习路径

#### 进阶方向

1. **Docker Compose** - 多容器编排
2. **Docker Swarm** - 容器集群管理
3. **Kubernetes** - 云原生容器编排
4. **CI/CD 集成** - 自动化构建和部署

#### 推荐资源

**官方文档**：
- Docker 官方文档：https://docs.docker.com/
- Docker Hub：https://hub.docker.com/

**书籍**：
- 《Docker 技术入门与实战》
- 《深入浅出 Docker》

**在线课程**：
- Docker 官方教程
- Play with Docker（在线实验环境）

---

## 附录

### A. 术语表

| 术语 | 解释 |
|------|------|
| 镜像 (Image) | 只读模板，包含运行应用所需的一切 |
| 容器 (Container) | 镜像的运行实例 |
| 仓库 (Registry) | 存储和分发镜像的服务 |
| Dockerfile | 定义镜像构建步骤的脚本 |
| 卷 (Volume) | Docker 管理的持久化存储 |
| 绑定挂载 (Bind Mount) | 将主机目录挂载到容器 |
| 层 (Layer) | 镜像的组成单位，每层代表一个指令 |
| 多阶段构建 | 使用多个 FROM 指令减小镜像体积 |

### B. 命令速查表

```bash
# 镜像命令
docker build -t name:tag .    # 构建镜像
docker images                 # 列出镜像
docker rmi image_id           # 删除镜像
docker pull image:tag         # 拉取镜像
docker push image:tag         # 推送镜像

# 容器命令
docker run -d -p 80:80 image  # 运行容器
docker ps                     # 列出运行中的容器
docker ps -a                  # 列出所有容器
docker stop container_id      # 停止容器
docker start container_id     # 启动容器
docker rm container_id        # 删除容器
docker logs -f container_id   # 查看日志
docker exec -it container_id /bin/sh  # 进入容器

# 卷命令
docker volume create name     # 创建卷
docker volume ls              # 列出卷
docker volume rm name         # 删除卷
```

### C. 参考链接

- Docker 官方文档：https://docs.docker.com/
- Docker Hub：https://hub.docker.com/
- Dockerfile 最佳实践：https://docs.docker.com/develop/dev-best-practices/
- Docker Compose 文档：https://docs.docker.com/compose/

### D. 反馈与支持

遇到问题或有建议？

- 在 GitHub 提交 Issue
- 发送邮件至：（待填写）
- 加入讨论群：（待填写）
