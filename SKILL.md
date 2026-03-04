---
name: ok-computer-lecture
description: 使用 Slidev + WHULUG 主题快速制作技术讲座幻灯片和讲义。当用户需要创建技术讲座、分享会、工作坊演示文稿，或需要 Slidev + WHULUG 主题的幻灯片/讲义时使用此 skill。支持工具教程、技术分享、概念讲解、案例研究、工作坊、对比分析、快速入门等7种场景模板，可导出 PDF 和静态站点。
---

# OK Computer 讲座制作 Skill

使用 Slidev + WHULUG 主题快速制作技术讲座幻灯片和讲义。

## 快速开始

### 创建新讲座

```bash
# 方法 1: 使用初始化脚本
bash ~/.openclaw/workspace/ok-computer-skill/scripts/init-lecture.sh "讲座名称" ./my-lectures

cd ./my-lectures/讲座名称
npm run dev

# 方法 2: 使用通用模板
cp -r ~/.openclaw/workspace/ok-computer-skill/templates/{{模板名}}/* ./my-lecture/
cd my-lecture
npm install
npm run dev
```

访问 http://localhost:3030 预览幻灯片。

---

## 通用场景模板

提供 **7 套通用模板**，覆盖常见技术讲座场景：

### 1. 工具教程模板 (`templates/tool-tutorial/`)

**适用场景**：Docker、Git、CMake 等工具教程  
**内容结构**：痛点 → 安装 → 概念 → 实战 → 进阶

### 2. 技术分享模板 (`templates/tech-sharing/`)

**适用场景**：项目复盘、经验分享、技术演讲  
**内容结构**：背景 → 探索 → 方案 → 成果 → 方法论

### 3. 概念讲解模板 (`templates/concept-explanation/`)

**适用场景**：算法、设计模式、系统原理  
**内容结构**：定义 → 原理 → 对比 → 应用 → 深入

### 4. 案例研究模板 (`templates/case-study/`)

**适用场景**：项目案例、架构演进、最佳实践  
**内容结构**：背景 → 方案 → 实施 → 成果 → 可复用模式

### 5. 工作坊模板 (`templates/workshop-tutorial/`)

**适用场景**：动手实践、培训课程、实验课  
**内容结构**：准备 → Task 1 → Task 2 → Task 3 → 综合挑战

### 6. 对比分析模板 (`templates/comparison-analysis/`)

**适用场景**：技术选型、方案对比、迁移评估  
**内容结构**：方案A → 方案B → 深度对比 → 选型建议

### 7. 快速入门模板 (`templates/quickstart-guide/`)

**适用场景**：速查手册、API 文档、5分钟上手  
**内容结构**：简介 → 安装 → 5分钟入门 → 命令速查 → FAQ

### 模板选择指南

| 讲座类型 | 推荐模板 | 特点 |
|----------|----------|------|
| 工具教程 | tool-tutorial | 命令演示、配置示例 |
| 技术分享 | tech-sharing | 故事性、数据对比 |
| 概念讲解 | concept-explanation | 原理阐述、图解 |
| 案例研究 | case-study | 真实场景、方法论 |
| 动手实践 | workshop-tutorial | 分步指导、练习 |
| 技术选型 | comparison-analysis | 对比表格、决策树 |
| 快速上手 | quickstart-guide | 简洁、速查 |

---

## 文件结构

```
my-lecture/
├── slides.md        # 幻灯片源文件 (Markdown)
├── handbook.md      # 讲义文档 (Markdown)
├── package.json     # 依赖配置
└── dist/           # 构建输出 (自动生成)
```

---

## 幻灯片布局

### 可用布局

| 布局 | 用途 | Frontmatter 示例 |
|------|------|------------------|
| `cover` | 封面页，结束页 | 标题 + `:: subtitle ::` |
| `disclaimer` | 免责声明 | 固定内容 |
| `toc` | 目录页 | `start: 0` 起始编号 |
| `center` | 居中强调页 | 简短内容 |
| `page` | 标准内容页 | 支持 `:: header ::` 标注 |
| `section` | 章节分隔页 | `number: '01'` 章节号 |
| `two-cols` | 双栏对比页 | `:: left ::` / `:: right ::` |

---

## 构建与导出

| 命令 | 说明 |
|------|------|
| `npm run dev` | 启动开发服务器 |
| `npm run build` | 构建静态站点到 `dist/` |
| `npm run export` | 导出 PDF 幻灯片 |
| `npm run export:handbook` | 导出 PDF 讲义 |
| `npm run format` | 格式化 Markdown |

---

## 完整示例

### 具体技术示例

参考 `examples/docker-intro/` 获取完整技术教程示例：

```bash
cd ~/.openclaw/workspace/ok-computer-skill/examples/docker-intro
npm install
npm run dev
```

### 通用模板

参考 `templates/` 目录下的 7 套通用模板：

```bash
ls ~/.openclaw/workspace/ok-computer-skill/templates/
# tool-tutorial/         工具教程
# tech-sharing/          技术分享
# concept-explanation/   概念讲解
# case-study/            案例研究
# workshop-tutorial/     工作坊
# comparison-analysis/   对比分析
# quickstart-guide/      快速入门
```

---

## 故障排除

**端口被占用：**
```bash
npm run dev -- --port 3031
```

**PDF 导出失败：**
```bash
npx playwright install-deps chromium
```

**字体问题：**
```bash
sudo apt install fonts-noto-cjk
```

---

## 相关资源

- [Slidev 文档](https://sli.dev/)
- [WHULUG 主题](https://github.com/whulug/theme-whulug)
- [OK Computer 完整说明](~/.openclaw/workspace/ok-computer-skill/README.md)
