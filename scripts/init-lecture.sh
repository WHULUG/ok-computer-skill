#!/bin/bash
#
# OK Computer Lecture - 初始化脚本（支持多模板）
# 用法: init-lecture.sh <讲座名称> [模板类型] [目标目录]
#
# 模板类型:
#   tool-tutorial      - 工具教程（docker、git、cmake等）
#   tech-sharing       - 技术分享/演讲
#   concept-explanation - 概念讲解（算法、设计模式等）
#   case-study         - 案例研究/项目复盘
#

set -e

SKILL_DIR="$HOME/.openclaw/workspace/ok-computer-skill"
LECTURE_NAME="${1:-my-lecture}"
TEMPLATE_TYPE="${2:-tool-tutorial}"
TARGET_DIR="${3:-.}"

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 显示帮助
show_help() {
    echo "用法: init-lecture.sh <讲座名称> [模板类型] [目标目录]"
    echo ""
    echo "模板类型:"
    echo "  tool-tutorial       工具教程（docker、git、cmake等）"
    echo "  tech-sharing        技术分享/演讲"
    echo "  concept-explanation 概念讲解（算法、设计模式等）"
    echo "  case-study          案例研究/项目复盘"
    echo ""
    echo "示例:"
    echo "  init-lecture.sh 'docker-intro' tool-tutorial ./lectures"
    echo "  init-lecture.sh 'my-project-review' case-study ./shares"
}

# 检查参数
if [ "$1" == "-h" ] || [ "$1" == "--help" ]; then
    show_help
    exit 0
fi

# 验证模板类型
VALID_TEMPLATES="tool-tutorial tech-sharing concept-explanation case-study"
if ! echo "$VALID_TEMPLATES" | grep -qw "$TEMPLATE_TYPE"; then
    echo -e "${RED}错误: 未知的模板类型 '$TEMPLATE_TYPE'${NC}"
    echo ""
    show_help
    exit 1
fi

# 检查模板目录是否存在
TEMPLATE_DIR="$SKILL_DIR/templates/$TEMPLATE_TYPE"
if [ ! -d "$TEMPLATE_DIR" ]; then
    echo -e "${RED}错误: 模板目录不存在: $TEMPLATE_DIR${NC}"
    exit 1
fi

# 创建目标目录
FULL_PATH="$TARGET_DIR/$LECTURE_NAME"
if [ -d "$FULL_PATH" ]; then
    echo -e "${YELLOW}警告: 目录已存在: $FULL_PATH${NC}"
    read -p "是否覆盖? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "已取消"
        exit 1
    fi
    rm -rf "$FULL_PATH"
fi

mkdir -p "$FULL_PATH"

echo -e "${BLUE}🎓 正在创建讲座项目...${NC}"
echo "   名称: $LECTURE_NAME"
echo "   模板: $TEMPLATE_TYPE"
echo "   目录: $FULL_PATH"
echo ""

# 复制模板文件
cp "$TEMPLATE_DIR/slides.md" "$FULL_PATH/"
cp "$TEMPLATE_DIR/handbook.md" "$FULL_PATH/"
cp "$SKILL_DIR/templates/package.json" "$FULL_PATH/"

# 替换占位符
sed -i "s/{{工具名称}}/{{讲座名称}}/g" "$FULL_PATH/slides.md" 2>/dev/null || true
sed -i "s/{{讲座名称}}/$LECTURE_NAME/g" "$FULL_PATH/slides.md"
sed -i "s/{{project-name}}/$LECTURE_NAME/g" "$FULL_PATH/package.json"
sed -i "s/{{项目描述}}/$LECTURE_NAME 讲座/g" "$FULL_PATH/package.json"

echo -e "${GREEN}✅ 模板文件已复制${NC}"

# 安装依赖
cd "$FULL_PATH"
echo -e "${BLUE}📦 正在安装依赖...${NC}"
if npm install >/devdev/null 2>&1; then
    echo -e "${GREEN}✅ 依赖安装完成${NC}"
else
    echo -e "${YELLOW}⚠️ 依赖安装可能有问题，请手动运行 npm install${NC}"
fi

echo ""
echo -e "${GREEN}🎉 讲座项目创建成功!${NC}"
echo ""
echo "快速开始:"
echo -e "  ${BLUE}cd $FULL_PATH${NC}"
echo -e "  ${BLUE}npm run dev${NC}"
echo ""
echo "可用命令:"
echo "  npm run dev      - 启动开发服务器"
echo "  npm run build    - 构建静态站点"
echo "  npm run export   - 导出 PDF 幻灯片"
echo "  npm run export:handbook - 导出 PDF 讲义"
echo ""
echo "文件说明:"
echo "  slides.md    - 幻灯片内容（使用 {{占位符}} 标记需要替换的内容）"
echo "  handbook.md  - 讲义内容（更详细的说明和补充材料）"
echo ""
echo -e "${YELLOW}提示: 使用文本编辑器替换所有 {{占位符}} 为你的实际内容${NC}"
