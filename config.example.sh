#!/bin/bash
# =====================================================
# Configuration Template / 配置模板
# Copy this file to config.sh and customize
# 将此文件复制为 config.sh 并自定义配置
# =====================================================

# -----------------------------------------------------
# GROUP NAMES / 群组名称列表
# Add your group names here / 在此添加群名称
# -----------------------------------------------------
GROUP_NAMES=(
    "Group1"
    "Group2"
    "Group3"
)

# -----------------------------------------------------
# TOOL PATHS / 工具路径
# -----------------------------------------------------
# Path to cliclick (install with: brew install cliclick)
# cliclick 路径（安装方法：brew install cliclick）
CLICLICK_PATH="/opt/homebrew/bin/cliclick"

# -----------------------------------------------------
# WINDOW POSITION / 窗口位置
# iPhone Mirroring window position
# iPhone 镜像窗口位置
# -----------------------------------------------------
WINDOW_X=566
WINDOW_Y=38

# -----------------------------------------------------
# UI ELEMENT COORDINATES / UI 元素坐标
# Adjust these based on your screen resolution
# 根据你的屏幕分辨率调整这些坐标
# -----------------------------------------------------

# Search box position / 搜索框位置
SEARCH_BOX_X=758
SEARCH_BOX_Y=160

# First search result position / 第一个搜索结果位置
FIRST_RESULT_X=794
FIRST_RESULT_Y=270

# Menu button (top right) / 菜单按钮（右上角）
MENU_BUTTON_X=949
MENU_BUTTON_Y=145

# Save image button / 保存图片按钮
SAVE_BUTTON_X=780
SAVE_BUTTON_Y=848

# Back button / 返回按钮
BACK_BUTTON_X=607
BACK_BUTTON_Y=143

# Clear search button / 清除搜索按钮
CLEAR_BUTTON_X=937
CLEAR_BUTTON_Y=156

# -----------------------------------------------------
# TEXT TO FIND (OCR) / 要查找的文字（OCR）
# The text displayed on QR code button
# 二维码按钮上显示的文字
# -----------------------------------------------------
QR_CODE_TEXT="群二维码"

# -----------------------------------------------------
# TIMING SETTINGS / 时间设置
# -----------------------------------------------------
# Delay between steps (seconds) / 步骤间延迟（秒）
STEP_DELAY=1

# Delay between key presses when typing (seconds)
# 输入时按键间延迟（秒）
TYPE_DELAY=0.05
