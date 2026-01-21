# Auto-WeChat-QRCode

[English](#english) | [中文](#中文)

---

<a name="english"></a>
## English

### 💡 What is this?

> **One sentence**: Use command-line instructions to control Mac's mouse and keyboard, clicking on the iPhone screen (via iPhone Mirroring) to automatically capture WeChat group QR codes.

**The key value of this project**: It provides an **approach/idea** for automatically capturing group QR codes, making it easy to update QR codes periodically.

### 🔧 Core Idea

```
Command Line → Control Mouse/Keyboard → Click iPhone Screen → Get QR Codes
     ↓                   ↓                      ↓                  ↓
  cliclick          Simulate clicks      iPhone Mirroring        Save
  screen_ocr.py     Find UI elements     on Mac screen        QR images
```

### 🎯 How to Implement Your Own Automation

To create your own automation script, you need to determine:

1. **Click Coordinates** - Where to click on screen (x, y)
2. **Keyboard Input** - What text to type
3. **Operation Sequence** - The order of actions

**Get coordinates using:**
```bash
# Method 1: Use our OCR tool
python screen_ocr.py "Button Text"

# Method 2: Use cliclick's position printing
cliclick p:.   # Click anywhere, it prints the position
```

**Example operation sequence:**
```
1. Click search box      → coordinates: (758, 160)
2. Type group name       → keyboard input: "GroupName"
3. Click search result   → coordinates: (794, 270)
4. Click menu button     → coordinates: (949, 145)
5. Click QR code button  → use OCR to find "QR Code" text
6. Click save button     → coordinates: (780, 848)
7. Click back button     → coordinates: (607, 143)
```

### 📁 Files

| File                    | Purpose                                 |
| ----------------------- | --------------------------------------- |
| `screen_ocr.py`         | Find text on screen, return coordinates |
| `automation_example.sh` | Example script for batch processing     |
| `config.example.sh`     | Configuration template                  |

### 🚀 Quick Start

```bash
# 1. Install dependencies
brew install cliclick

# Option A: using pip
pip install -r requirements.txt

# Option B: using uv
uv pip install -r requirements.txt

# Option C: using conda
conda create -n auto-wechat python=3.10 -y
conda activate auto-wechat
pip install -r requirements.txt
# (Or use pip: pip install -r requirements.txt)

# 2. Configure
cp config.example.sh config.sh
# Edit config.sh with your group names and coordinates

# 3. Run
chmod +x automation_example.sh
./automation_example.sh
```

### ⚙️ Requirements

- macOS 15.0+ (with iPhone Mirroring)
- iPhone iOS 18+
- Python 3.8+
- cliclick (`brew install cliclick`)

---

<a name="中文"></a>
## 自动获取微信群二维码

### 💡 这是什么？

> **一句话总结**：利用输入指令的方式控制电脑的鼠标和键盘，点击 iPhone 的屏幕（通过 iPhone 镜像），完成自动获取群二维码的操作。

**项目核心价值**：提供一种自动获取群二维码的**思路和方法**，方便对群二维码进行定期更新。

### 🔧 核心思路

```
命令行指令 → 控制鼠标键盘 → 点击 iPhone 屏幕 → 获取二维码
     ↓            ↓              ↓              ↓
  cliclick     模拟点击      iPhone 镜像        保存
  screen_ocr   查找元素      到 Mac 屏幕      二维码图片
```

### 🎯 如何实现你自己的自动化

要创建自己的自动化脚本，你需要确定：

1. **点击坐标** - 屏幕上的点击位置 (x, y)
2. **键盘输入** - 要输入的文字内容
3. **操作顺序** - 动作的执行顺序

**获取坐标的方法：**
```bash
# 方法1：使用 OCR 工具
python screen_ocr.py "按钮文字"

# 方法2：使用 cliclick 打印位置
cliclick p:.   # 点击任意位置，会打印坐标
```

**操作序列示例：**
```
1. 点击搜索框      → 坐标: (758, 160)
2. 输入群名称      → 键盘输入: "群名称"
3. 点击搜索结果    → 坐标: (794, 270)
4. 点击菜单按钮    → 坐标: (949, 145)
5. 点击二维码按钮  → 使用 OCR 查找 "群二维码" 文字
6. 点击保存按钮    → 坐标: (780, 848)
7. 点击返回按钮    → 坐标: (607, 143)
```

### 📁 文件说明

| 文件                    | 用途                     |
| ----------------------- | ------------------------ |
| `screen_ocr.py`         | 在屏幕上找文字，返回坐标 |
| `automation_example.sh` | 批量处理的示例脚本       |
| `config.example.sh`     | 配置模板                 |

### 🚀 快速开始

```bash
# 1. 安装依赖
brew install cliclick

# 选项 A: 使用 pip
pip install -r requirements.txt

# 选项 B: 使用 uv
uv pip install -r requirements.txt

# 选项 C: 使用 conda
conda create -n auto-wechat python=3.10 -y
conda activate auto-wechat
pip install -r requirements.txt

# 2. 配置
cp config.example.sh config.sh
# 编辑 config.sh 填入你的群名称和坐标

# 3. 运行
chmod +x automation_example.sh
./automation_example.sh
```

### ⚙️ 系统要求

- macOS 15.0+（支持 iPhone 镜像）
- iPhone iOS 18+
- Python 3.8+
- cliclick（`brew install cliclick`）

---

## 📄 License

GNU General Public License v3.0
