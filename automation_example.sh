#!/bin/bash
# =====================================================
# WeChat Group QR Code Automation Example
# 微信群二维码自动化示例脚本
# =====================================================
#
# IMPORTANT / 重要提醒:
# - Make sure your phone is switched to English input method!
#   运行前请确保手机已切换到英文输入法！
# - This script requires cliclick: brew install cliclick
#   此脚本需要 cliclick：brew install cliclick
# - Copy config.example.sh to config.sh and customize
#   将 config.example.sh 复制为 config.sh 并自定义配置
# =====================================================

# Load configuration / 加载配置
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/config.sh"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Error: Configuration file not found / 错误：找不到配置文件"
    echo "Please copy config.example.sh to config.sh and customize it"
    echo "请将 config.example.sh 复制为 config.sh 并自定义配置"
    exit 1
fi

source "$CONFIG_FILE"

# Path to cliclick / cliclick 路径
CLICLICK="${CLICLICK_PATH:-/opt/homebrew/bin/cliclick}"

# Verify cliclick exists / 验证 cliclick 存在
if [ ! -x "$CLICLICK" ]; then
    echo "Error: cliclick not found at $CLICLICK"
    echo "错误：在 $CLICLICK 未找到 cliclick"
    echo "Install with: brew install cliclick"
    echo "安装方法：brew install cliclick"
    exit 1
fi

# =====================================================
# Functions / 函数定义
# =====================================================

# Position iPhone Mirroring window
# 定位 iPhone 镜像窗口
position_iphone_window() {
    osascript <<EOF
tell application "iPhone Mirroring" to activate
delay 0.5
tell application "System Events"
    tell process "iPhone Mirroring"
        set position of window 1 to {${WINDOW_X}, ${WINDOW_Y}}
    end tell
end tell
EOF
    echo "iPhone Mirroring window positioned at ($WINDOW_X, $WINDOW_Y)"
    echo "iPhone 镜像窗口已移动到 ($WINDOW_X, $WINDOW_Y)"
}

# Find text on screen and click it
# 查找屏幕上的文字并点击
find_and_click() {
    local target_text="$1"
    local coords
    
    echo "Finding / 正在查找: $target_text"
    coords=$(python3 "$SCRIPT_DIR/screen_ocr.py" --no-delay "$target_text" 2>/dev/null)
    
    if [ -z "$coords" ]; then
        echo "Error: Text not found / 错误：未找到文字 '$target_text'"
        return 1
    fi
    
    echo "Found at / 找到坐标: $coords, clicking / 点击中..."
    $CLICLICK c:"$coords"
    return 0
}

# Type text slowly (character by character)
# 缓慢输入文字（逐字符）
type_slowly() {
    local text="$1"
    for (( i=0; i<${#text}; i++ )); do
        $CLICLICK t:"${text:$i:1}"
        sleep "${TYPE_DELAY:-0.05}"
    done
}

# =====================================================
# Main Script / 主脚本
# =====================================================

echo "========================================"
echo "WeChat Group QR Code Automation"
echo "微信群二维码自动化脚本"
echo "========================================"

# Check if GROUP_NAMES array is defined / 检查 GROUP_NAMES 数组是否定义
if [ ${#GROUP_NAMES[@]} -eq 0 ]; then
    echo "Error: No groups defined in config.sh"
    echo "错误：config.sh 中未定义群组"
    exit 1
fi

echo "Groups to process / 要处理的群组: ${#GROUP_NAMES[@]}"
echo ""

# Position iPhone Mirroring window / 定位 iPhone 镜像窗口
echo "Positioning iPhone Mirroring window..."
echo "正在定位 iPhone 镜像窗口..."
position_iphone_window

echo ""
echo "Starting automation in 3 seconds..."
echo "3秒后开始自动化..."
echo "Please make sure target app is visible!"
echo "请确保目标应用可见！"
sleep 3

# Process each group / 处理每个群组
for GROUP_NAME in "${GROUP_NAMES[@]}"; do
    echo ""
    echo "========================================"
    echo "Processing / 正在处理: $GROUP_NAME"
    echo "========================================"

    # Step 1: Click search box / 点击搜索框
    $CLICLICK c:${SEARCH_BOX_X},${SEARCH_BOX_Y}
    sleep $STEP_DELAY

    # Step 2: Type group name slowly / 缓慢输入群名
    type_slowly "$GROUP_NAME"
    sleep $STEP_DELAY

    # Step 3: Click first search result / 点击第一个搜索结果
    $CLICLICK c:${FIRST_RESULT_X},${FIRST_RESULT_Y}
    sleep $STEP_DELAY

    # Step 4: Click menu button (top right) / 点击右上角菜单
    $CLICLICK c:${MENU_BUTTON_X},${MENU_BUTTON_Y}
    sleep $STEP_DELAY

    # Step 5: Find and click QR code button (dynamic OCR)
    # 动态查找并点击二维码按钮（使用 OCR）
    if ! find_and_click "$QR_CODE_TEXT"; then
        echo "Skipping / 跳过 $GROUP_NAME - QR code button not found / 未找到二维码按钮"
        # Return to main screen / 返回主界面
        for i in {1..2}; do
            $CLICLICK c:${BACK_BUTTON_X},${BACK_BUTTON_Y}
            sleep $STEP_DELAY
        done
        continue
    fi
    sleep $STEP_DELAY

    # Step 6: Click Save Image button / 点击保存图片按钮
    $CLICLICK c:${SAVE_BUTTON_X},${SAVE_BUTTON_Y}
    sleep $STEP_DELAY

    # Step 7: Return to main screen (click back multiple times)
    # 返回主界面（多次点击返回）
    echo "Returning to main screen / 返回主界面..."
    for i in {1..3}; do
        $CLICLICK c:${BACK_BUTTON_X},${BACK_BUTTON_Y}
        sleep $STEP_DELAY
    done

    # Step 8: Clear search box / 清空搜索框
    $CLICLICK c:${CLEAR_BUTTON_X},${CLEAR_BUTTON_Y}
    sleep $STEP_DELAY

    echo "Finished / 完成: $GROUP_NAME"
    sleep 1.0
done

echo ""
echo "========================================"
echo "All groups processed! / 所有微信群处理完成！"
echo "========================================"
