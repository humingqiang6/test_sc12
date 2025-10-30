import random
import string
import time
import os

def generate_random_nim_filename():
    """生成随机的.nim文件名"""
    timestamp = int(time.time())
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"repeated_code_{timestamp}_{random_part}.nim"

def generate_nim_code_with_repetition():
    """生成包含大量重复代码的Nim文件"""
    # 生成导入语句和注释
    nim_code = """import macros, strutils

# 用于生成重复代码的宏定义
macro repeatCode(n: static[int], code: untyped): untyped =
  result = newStmtList()
  for i in 0..<n:
    result.add(code)

# 生成大量重复的变量定义
"""
    
    # 添加大量重复的变量定义
    for i in range(1, 21):  # 生成20个重复的变量定义
        nim_code += f"var variable{i} = \"Value number {i}\"\n"
    
    nim_code += "\n# 生成大量重复的常量定义\n"
    for i in range(1, 16):  # 生成15个重复的常量定义
        nim_code += f"const CONSTANT_{i} = {i * 10}\n"
    
    nim_code += "\n# 生成大量重复的过程定义\n"
    for i in range(1, 11):  # 生成10个重复的过程定义
        nim_code += f"""proc processItem{i}(item: int): int =
  result = item * {i}
  echo "Processing item with method {i}, result: " & $result

"""
    
    nim_code += "# 使用宏生成重复的打印语句\nproc demonstrateRepetition() =\n"
    for i in range(1, 31):  # 生成30个重复的打印语句
        nim_code += f"  echo \"This is repeated line number {i}\"\n"
    
    nim_code += "\n# 更多重复代码示例\n"
    for i in range(1, 11):
        nim_code += f"""# 重复代码块 {i}
if true:
  let tempVar{i} = "Temporary value {i}"
  echo "Working with " & tempVar{i}

"""
    
    nim_code += """# 主程序
proc main() =
  echo "演示大量重复代码"
  demonstrateRepetition()
  
  # 调用重复生成的过程
  for i in 1..5:
    discard processItem1(i)
    discard processItem2(i)
    discard processItem3(i)

when isMainModule:
  main()
"""

    return nim_code

def main():
    # 生成随机文件名
    filename = generate_random_nim_filename()
    filepath = os.path.join("/workspace", filename)
    
    # 生成包含大量重复代码的Nim代码
    nim_code = generate_nim_code_with_repetition()
    
    # 将代码写入文件
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(nim_code)
    
    print(f"已创建包含大量重复代码的随机命名Nim文件: {filepath}")
    print(f"文件大小: {len(nim_code)} 字符")

if __name__ == "__main__":
    main()