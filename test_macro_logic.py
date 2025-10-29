import datetime
import os
import random
import string

def simulate_elixir_macro(module_name=None, file_path="test.ex", line_num=1):
    """
    模拟Elixir宏的行为，打印编译时信息并保存到随机命名的.ex文件中
    """
    # 模拟编译时信息获取
    file = file_path
    line = line_num
    module = module_name or "TestModule"
    time = datetime.datetime.utcnow().isoformat()
    
    # 创建随机文件名 (模拟Elixir的:crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase())
    random_bytes = bytes([random.randint(0, 255) for _ in range(10)])
    random_name = ''.join(format(b, '02x') for b in random_bytes)
    filename = f"/workspace/{random_name}.ex"
    
    # 要保存的信息
    info = {
        "module": module,
        "file": file,
        "line": line,
        "compile_time": time,
        "random_filename": filename
    }
    
    # 打印编译时信息
    print(f"Compile-time info for module: {module}")
    print(f"File: {file}")
    print(f"Line: {line}")
    print(f"Compile time: {time}")
    print(f"Random filename: {filename}")
    
    # 保存信息到随机命名的.ex文件
    content = f'''# Compile-time information
# Generated at: {time}

defmodule CompileInfo do
  def info do
    {info}
  end
end
'''
    
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Compile-time information saved to: {filename}")
    
    return info

# 测试宏逻辑
if __name__ == "__main__":
    print("Testing Elixir macro logic with Python simulation:")
    print("="*50)
    
    # 测试1: 带模块名
    info1 = simulate_elixir_macro("ExampleModule", "/workspace/example.ex", 10)
    print()
    
    # 测试2: 不带模块名
    info2 = simulate_elixir_macro()
    print()
    
    print("Random .ex files created:")
    for file in os.listdir('/workspace'):
        if file.endswith('.ex') and len(file) == 21:  # 20 hex chars + .ex
            print(f"  - {file}")