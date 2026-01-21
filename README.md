# Auto-WeChat-QRCode

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

### 📱 Overview

Automatically capture WeChat group QR codes using macOS iPhone Mirroring and OCR technology.

This tool uses:
- **macOS iPhone Mirroring** - Mirror your iPhone screen to Mac
- **macOS Vision Framework** - Built-in OCR for text recognition
- **cliclick** - Command-line tool for mouse/keyboard automation

### 🖥️ Requirements

- macOS 15.0+ (Sequoia) with iPhone Mirroring support
- iPhone with iOS 18+
- Python 3.8+
- [cliclick](https://github.com/BlueM/cliclick) - Install with `brew install cliclick`

### 📦 Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/auto-wechat-qrcode.git
cd auto-wechat-qrcode

# Install Python dependencies
pip install pyobjc-framework-Vision pyobjc-framework-Quartz

# Install cliclick
brew install cliclick
```

### 🚀 Quick Start

1. **Test OCR Tool**
   ```bash
   # Find text on screen (with 5-second countdown)
   python screen_ocr.py "Search"
   
   # Find text immediately (no delay)
   python screen_ocr.py --no-delay "群二维码"
   ```

2. **Setup Automation**
   ```bash
   # Copy and customize configuration
   cp config.example.sh config.sh
   
   # Edit config.sh with your group names and screen coordinates
   vim config.sh
   ```

3. **Run Automation**
   ```bash
   # Make script executable
   chmod +x automation_example.sh
   
   # Run the automation
   ./automation_example.sh
   ```

### ⚙️ Configuration

Edit `config.sh` to customize:

| Setting          | Description                               |
| ---------------- | ----------------------------------------- |
| `GROUP_NAMES`    | Array of group names to process           |
| `WINDOW_X/Y`     | iPhone Mirroring window position          |
| `SEARCH_BOX_X/Y` | Search box coordinates                    |
| `QR_CODE_TEXT`   | Text on QR code button (e.g., "群二维码") |
| `STEP_DELAY`     | Delay between operations (seconds)        |

### 📍 Finding Coordinates

Use the built-in OCR tool to find UI element positions:

```bash
# This will print x,y coordinates of the text
python screen_ocr.py "群二维码"
```

### ⚠️ Important Notes

1. **Switch to English Input** - Make sure your iPhone is using English input method
2. **Keep iPhone Unlocked** - The iPhone must remain unlocked during automation
3. **Adjust Coordinates** - Screen coordinates may vary based on resolution and window position

---

<a name="中文"></a>
## 中文

### 📱 概述

使用 macOS iPhone 镜像和 OCR 技术自动获取微信群二维码。

本工具使用：
- **macOS iPhone 镜像** - 将 iPhone 屏幕镜像到 Mac
- **macOS Vision 框架** - 内置 OCR 文字识别
- **cliclick** - 鼠标/键盘自动化命令行工具

### 🖥️ 系统要求

- macOS 15.0+ (Sequoia) 支持 iPhone 镜像
- iPhone iOS 18+
- Python 3.8+
- [cliclick](https://github.com/BlueM/cliclick) - 安装命令：`brew install cliclick`

### 📦 安装

```bash
# 克隆仓库
git clone https://github.com/yourusername/auto-wechat-qrcode.git
cd auto-wechat-qrcode

# 安装 Python 依赖
pip install pyobjc-framework-Vision pyobjc-framework-Quartz

# 安装 cliclick
brew install cliclick
```

### 🚀 快速开始

1. **测试 OCR 工具**
   ```bash
   # 在屏幕上查找文字（5秒倒计时）
   python screen_ocr.py "搜索"
   
   # 立即查找（无延迟）
   python screen_ocr.py --no-delay "群二维码"
   ```

2. **配置自动化**
   ```bash
   # 复制并自定义配置
   cp config.example.sh config.sh
   
   # 编辑 config.sh，填入群名称和屏幕坐标
   vim config.sh
   ```

3. **运行自动化**
   ```bash
   # 添加执行权限
   chmod +x automation_example.sh
   
   # 运行自动化脚本
   ./automation_example.sh
   ```

### ⚙️ 配置说明

编辑 `config.sh` 自定义以下设置：

| 设置项           | 说明                           |
| ---------------- | ------------------------------ |
| `GROUP_NAMES`    | 要处理的群名称数组             |
| `WINDOW_X/Y`     | iPhone 镜像窗口位置            |
| `SEARCH_BOX_X/Y` | 搜索框坐标                     |
| `QR_CODE_TEXT`   | 二维码按钮文字（如"群二维码"） |
| `STEP_DELAY`     | 操作间延迟（秒）               |

### 📍 获取坐标

使用内置 OCR 工具查找 UI 元素位置：

```bash
# 这将打印文字的 x,y 坐标
python screen_ocr.py "群二维码"
```

### ⚠️ 注意事项

1. **切换英文输入法** - 确保 iPhone 使用英文输入法
2. **保持 iPhone 解锁** - 自动化过程中 iPhone 需保持解锁状态
3. **调整坐标** - 屏幕坐标可能因分辨率和窗口位置而异

---

## 📄 License

MIT License - See [LICENSE](LICENSE) for details.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
