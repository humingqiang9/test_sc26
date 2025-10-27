"""
模拟Elixir宏概念：在编译/运行时收集信息并保存到随机命名的文件中
这模拟了Elixir宏在编译时执行代码并生成文件的功能
"""

import time
import random
import os
from datetime import datetime


class MacroSimulator:
    """模拟Elixir宏行为的类"""
    
    @staticmethod
    def print_compile_time_info(module_name=None):
        """
        模拟Elixir宏：收集编译时信息并保存到随机命名的.ex文件中
        """
        # 获取当前时间戳
        timestamp = int(time.time())
        # 生成随机数
        random_num = random.randint(100000, 999999)
        
        # 创建随机文件名
        if module_name is None:
            filename = f"compile_info_{timestamp}_{random_num}.ex"
        else:
            filename = f"{module_name}_{timestamp}_{random_num}.ex"

        # 收集模拟的编译时信息
        compile_info = {
            "module": "__CALLER__.module",  # 模拟Elixir宏中的__CALLER__信息
            "file": "__CALLER__.file",
            "line": "__CALLER__.line", 
            "timestamp": timestamp,
            "random_num": random_num,
            "current_time": datetime.fromtimestamp(timestamp).isoformat(),
            "node": "nonode@nohost",  # 模拟Elixir节点
            "language": "Python Simulation of Elixir",
            "simulated_elixir_version": "1.15.0",
            "simulated_otp_version": "26.0"
        }

        # 打印编译时信息（模拟Elixir宏在编译时的输出）
        print("编译时信息:")
        for key, value in compile_info.items():
            print(f"  {key}: {value}")

        # 创建.ex文件内容（模拟Elixir模块）
        file_content = f'''# 编译时信息
# 生成时间: {datetime.fromtimestamp(timestamp).isoformat()}
# 模块: {compile_info["module"]}
# 文件: {compile_info["file"]}
# 行号: {compile_info["line"]}
# 随机编号: {compile_info["random_num"]}
# 节点: {compile_info["node"]}
# 语言: {compile_info["language"]}
# 模拟Elixir版本: {compile_info["simulated_elixir_version"]}
# 模拟OTP版本: {compile_info["simulated_otp_version"]}

defmodule CompileInfo do
  def get_info do
    %{{ 
      module: {compile_info["module"]},
      file: "{compile_info["file"]}",
      line: {compile_info["line"]},
      timestamp: {compile_info["timestamp"]},
      random_num: {compile_info["random_num"]},
      current_time: "{compile_info["current_time"]}",
      node: :"nonode@nohost",
      language: "{compile_info["language"]}",
      elixir_version: "{compile_info["simulated_elixir_version"]}",
      otp_version: "{compile_info["simulated_otp_version"]}"
    }}
  end
end
'''

        # 将信息保存到随机命名的.ex文件中
        with open(filename, 'w', encoding='utf-8') as f:
            f.write(file_content)
        
        print(f"编译时信息已保存到文件: {filename}")
        
        # 返回文件名，模拟宏的返回值
        return filename


def simulate_elixir_module():
    """
    模拟使用宏的Elixir模块
    """
    print("模拟Elixir模块编译过程...")
    
    # 调用宏来生成编译时信息（模拟在模块定义中使用宏）
    result_file = MacroSimulator.print_compile_time_info("ExampleModule")
    
    print(f"模块编译完成，宏返回: {result_file}")
    
    # 模拟模块函数
    def hello():
        return "Hello from ExampleModule"
    
    print(f"函数调用结果: {hello()}")


if __name__ == "__main__":
    print("开始模拟Elixir宏行为...")
    print("="*50)
    
    # 执行模拟
    simulate_elixir_module()
    
    print("="*50)
    print("查找生成的随机命名文件:")
    
    # 查找当前目录下生成的.ex文件
    generated_files = [f for f in os.listdir('.') if f.startswith('compile_info_') and f.endswith('.ex')]
    
    if generated_files:
        for f in generated_files:
            print(f"  - {f}")
            # 显示文件内容预览
            print(f"    文件内容预览:")
            with open(f, 'r', encoding='utf-8') as file:
                lines = file.readlines()
                for i, line in enumerate(lines[:10]):  # 显示前10行
                    print(f"      {i+1:2d}: {line.rstrip()}")
                if len(lines) > 10:
                    print(f"          ... (还有 {len(lines)-10} 行)")
            print()
    else:
        print("  未找到生成的随机命名.ex文件")