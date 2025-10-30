import random
import string
import time
import os

def generate_random_nim_filename():
    """生成随机的.nim文件名"""
    timestamp = int(time.time())
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"generated_code_{timestamp}_{random_part}.nim"

def generate_repeated_code_macros():
    """生成包含重复代码宏定义的Nim代码"""
    nim_code = """import macros, strutils

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复的代码块
  result = newStmtList()
  for i in 0..<count:
    let newCode = code.copy()
    # 在代码中替换占位符 $i 为当前循环索引
    var transformer = object of Nimm:
      i: int
    proc transform(n: NimNode): NimNode {.gensym.} =
      case n.kind
      of nnkIdent:
        if n.strVal == "$i":
          return newLit(i)
        else:
          return n
      else:
        result = n.copy()
        for j in 0..<n.len:
          result[j] = transform(n[j])
        return result
    result.add(transform(newCode))

# 另一个宏，用于生成重复函数
macro generateRepeatedFunctions(funcNamePrefix: static[string], count: static[int]): untyped =
  result = newStmtList()
  for i in 0..<count:
    let funcName = ident(funcNamePrefix & $i)
    let funcBody = quote do:
      proc `funcName`() =
        echo "This is function " & `funcNamePrefix` & `i`
    result.add(funcBody)

# 使用宏生成重复代码的示例
proc main() =
  echo "使用generateRepeatedCode宏生成重复代码："
  
  # 生成5个打印语句
  generateRepeatedCode(5):
    echo("重复代码块 #" & $`$i`)
  
  echo "\\n使用generateRepeatedFunctions宏生成重复函数："
  
  # 生成3个函数
  generateRepeatedFunctions("myFunc", 3)
  
  # 调用生成的函数
  myFunc0()
  myFunc1()
  myFunc2()

when isMainModule:
  main()
"""
    return nim_code

def main():
    # 生成随机文件名
    filename = generate_random_nim_filename()
    filepath = os.path.join("/workspace", filename)
    
    # 生成包含宏的Nim代码
    nim_code = generate_repeated_code_macros()
    
    # 将代码写入文件
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(nim_code)
    
    print(f"已创建随机命名的Nim文件: {filepath}")
    print("文件内容:")
    print(nim_code)

if __name__ == "__main__":
    main()