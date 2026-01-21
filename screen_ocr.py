#!/usr/bin/env python3
"""
Screen OCR Tool - 屏幕文字识别工具
Use macOS Vision framework for OCR to find text position on screen.
使用 macOS Vision 框架进行 OCR，找到指定文字的屏幕坐标。

Author: Your Name
License: GNU General Public License v3.0 (GPLv3)
"""

import subprocess
import sys
import tempfile
import os
import time
import argparse


def get_screen_scale():
    """
    Get screen scale factor (Retina displays are typically 2.0).
    获取屏幕缩放比例（Retina 屏幕通常是 2.0）。
    
    Returns:
        float: Screen scale factor / 屏幕缩放比例
    """
    import Quartz
    main_display = Quartz.CGMainDisplayID()
    mode = Quartz.CGDisplayCopyDisplayMode(main_display)
    pixel_width = Quartz.CGDisplayModeGetPixelWidth(mode)
    point_width = Quartz.CGDisplayModeGetWidth(mode)
    return pixel_width / point_width


def capture_screen(output_path):
    """
    Capture the entire screen.
    截取整个屏幕。
    
    Args:
        output_path: Path to save the screenshot / 截图保存路径
    """
    subprocess.run(['screencapture', '-x', output_path], check=True)


def find_text_position(image_path, target_text, scale=1.0):
    """
    Use macOS Vision framework to recognize text and return center coordinates.
    使用 macOS Vision 框架识别图片中的文字，返回目标文字的中心坐标。
    
    Args:
        image_path: Path to the screenshot image / 截图路径
        target_text: Text to find on screen / 要查找的文字
        scale: Screen scale factor for coordinate conversion / 屏幕缩放比例
    
    Returns:
        tuple: (x, y) center coordinates, or None if not found
               (x, y) 中心坐标，如果未找到返回 None
    """
    import Quartz
    from Foundation import NSURL
    import Vision
    
    # Load image / 加载图片
    image_url = NSURL.fileURLWithPath_(image_path)
    image_source = Quartz.CGImageSourceCreateWithURL(image_url, None)
    cg_image = Quartz.CGImageSourceCreateImageAtIndex(image_source, 0, None)
    
    # Get image dimensions / 获取图片尺寸
    image_width = Quartz.CGImageGetWidth(cg_image)
    image_height = Quartz.CGImageGetHeight(cg_image)
    
    # Create Vision OCR request / 创建 Vision OCR 请求
    request = Vision.VNRecognizeTextRequest.alloc().init()
    # Support Chinese Simplified, Traditional, and English
    # 支持中文简体、繁体、英文
    request.setRecognitionLanguages_(['zh-Hans', 'zh-Hant', 'en'])
    request.setRecognitionLevel_(Vision.VNRequestTextRecognitionLevelAccurate)
    
    # Create request handler / 创建请求处理器
    handler = Vision.VNImageRequestHandler.alloc().initWithCGImage_options_(cg_image, None)
    
    # Execute request / 执行请求
    success = handler.performRequests_error_([request], None)
    
    if not success:
        return None
    
    # Find target text / 查找目标文字
    for observation in request.results():
        text = observation.topCandidates_(1)[0].string()
        if target_text in text:
            # Get bounding box (normalized coordinates, origin at bottom-left)
            # 获取边界框（归一化坐标，原点在左下角）
            bounding_box = observation.boundingBox()
            
            # Convert to screen coordinates (origin at top-left)
            # 转换为屏幕坐标（原点在左上角）
            x = bounding_box.origin.x * image_width
            y = (1 - bounding_box.origin.y - bounding_box.size.height) * image_height
            width = bounding_box.size.width * image_width
            height = bounding_box.size.height * image_height
            
            # Return center point (divided by scale for screen point coordinates)
            # 返回中心点坐标（除以缩放比例转换为屏幕点坐标）
            center_x = int((x + width / 2) / scale)
            center_y = int((y + height / 2) / scale)
            
            return (center_x, center_y)
    
    return None


def main():
    """
    Main function - Parse arguments and execute OCR search.
    主函数 - 解析参数并执行 OCR 查找。
    """
    # Setup argument parser / 设置参数解析器
    parser = argparse.ArgumentParser(
        description='Screen OCR Tool - Find text position on screen\n'
                    '屏幕 OCR 工具 - 在屏幕上查找文字位置',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog='''
Examples / 使用示例:
  python screen_ocr.py "Search"              # Find "Search" on screen / 查找 "Search"
  python screen_ocr.py --no-delay "Submit"   # Find without countdown / 无倒计时查找
  python screen_ocr.py "群二维码"              # Find Chinese text / 查找中文

Output / 输出:
  Success: Prints "x,y" coordinates to stdout / 成功时输出 "x,y" 坐标
  Failure: Exits with code 1 / 失败时退出码为 1
'''
    )
    parser.add_argument('text', help='Text to find on screen / 要在屏幕上查找的文字')
    parser.add_argument('--no-delay', action='store_true',
                        help='Skip 5-second countdown / 跳过5秒倒计时')
    
    args = parser.parse_args()
    target_text = args.text
    
    # Create temporary file for screenshot / 创建临时文件保存截图
    with tempfile.NamedTemporaryFile(suffix='.png', delete=False) as tmp:
        screenshot_path = tmp.name
    
    try:
        if not args.no_delay:
            # 5-second countdown to allow window switching
            # 5秒倒计时，让用户切换窗口
            print(f"Will capture screen in 5 seconds to find: {target_text}", file=sys.stderr)
            print(f"将在5秒后截屏查找: {target_text}", file=sys.stderr)
            for i in range(5, 0, -1):
                print(f"  {i}...", file=sys.stderr)
                time.sleep(1)
        
        print("Capturing screen... / 截屏中...", file=sys.stderr)
        
        # Capture screen / 截图
        capture_screen(screenshot_path)
        
        # Get screen scale / 获取屏幕缩放比例
        scale = get_screen_scale()
        
        # Find text position / 查找文字位置
        position = find_text_position(screenshot_path, target_text, scale)
        
        if position:
            # Output coordinates in format: x,y
            # 输出坐标，格式: x,y
            print(f"{position[0]},{position[1]}")
        else:
            print(f"Text not found / 未找到文字: {target_text}", file=sys.stderr)
            sys.exit(1)
    finally:
        # Cleanup temporary file / 清理临时文件
        if os.path.exists(screenshot_path):
            os.remove(screenshot_path)


if __name__ == "__main__":
    main()
