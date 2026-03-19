#!/usr/bin/env python3
"""
本地预览网站工具
在浏览器中预览AI Token专家网站
"""

import http.server
import socketserver
import webbrowser
import os
import sys

def main():
    # 获取当前目录
    current_dir = os.path.dirname(os.path.abspath(__file__))
    
    print("=" * 50)
    print("AI Token专家网站 - 本地预览工具")
    print("=" * 50)
    
    # 检查index.html是否存在
    index_path = os.path.join(current_dir, "index.html")
    if not os.path.exists(index_path):
        print("❌ 错误: 找不到index.html文件")
        print(f"   路径: {index_path}")
        return 1
    
    print(f"✅ 找到网站文件: {index_path}")
    print(f"   文件大小: {os.path.getsize(index_path)} 字节")
    
    # 设置HTTP服务器
    port = 8000
    handler = http.server.SimpleHTTPRequestHandler
    
    # 切换到网站目录
    os.chdir(current_dir)
    
    print(f"\n🌐 启动本地服务器...")
    print(f"   端口: {port}")
    print(f"   目录: {current_dir}")
    
    try:
        # 启动服务器
        with socketserver.TCPServer(("", port), handler) as httpd:
            print(f"✅ 服务器已启动: http://localhost:{port}")
            print(f"   按 Ctrl+C 停止服务器")
            
            # 自动打开浏览器
            print(f"\n🔗 正在打开浏览器...")
            webbrowser.open(f"http://localhost:{port}")
            
            print(f"\n📋 网站文件列表:")
            for file in os.listdir(current_dir):
                if file.endswith(('.html', '.md', '.txt', '.xml', '.py', '.sh')):
                    size = os.path.getsize(file)
                    print(f"   📄 {file} ({size} 字节)")
            
            print(f"\n🚀 开始服务...")
            httpd.serve_forever()
            
    except KeyboardInterrupt:
        print(f"\n\n🛑 服务器已停止")
        return 0
    except OSError as e:
        if "Address already in use" in str(e):
            print(f"❌ 端口 {port} 已被占用")
            print(f"   请关闭其他使用端口{port}的程序")
            print(f"   或使用其他端口: python3 {sys.argv[0]} --port 8080")
        else:
            print(f"❌ 服务器启动失败: {e}")
        return 1

if __name__ == "__main__":
    # 处理命令行参数
    import argparse
    parser = argparse.ArgumentParser(description='本地预览AI Token专家网站')
    parser.add_argument('--port', type=int, default=8000, help='服务器端口 (默认: 8000)')
    parser.add_argument('--no-browser', action='store_true', help='不自动打开浏览器')
    
    args = parser.parse_args()
    
    # 如果需要，可以在这里处理端口参数
    # 当前简化版本固定使用8000端口
    
    sys.exit(main())