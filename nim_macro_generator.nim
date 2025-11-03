import macros, strutils, random, os, times

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复的代码块
  result = newNimNode(nnkStmtList)
  for i in 0..<count:
    var repeatedCode = code.copyNimTree
    # 替换变量名以避免重复定义
    # 这里我们简单地复制代码块，实际应用中可能需要更复杂的处理
    result.add(repeatedCode)

# 生成重复代码的辅助过程
proc generateAndSaveRepeatedCode(count: int, code: string) =
  ## 根据给定的代码字符串和重复次数生成重复代码并保存到文件
  # 生成随机文件名
  let randomSuffix = rand(1000000)
  let fileName = "generated_code_" & $randomSuffix & ".nim"
  
  var fileContent = "import std/[strutils, random]\n\n"
  fileContent.add "# Generated file with repeated code (" & $count & " times)\n\n"
  
  for i in 0..<count:
    fileContent.add("# Block " & $(i+1) & "\n")
    fileContent.add(code & "\n\n")
  
  writeFile(fileName, fileContent)
  echo "Generated code saved to: ", fileName

# 示例用法
when isMainModule:
  # 使用宏定义重复代码
  # 注意：由于变量重复定义问题，这里我们使用不同的代码块
  echo "Generating repeated code with macro..."
  for i in 0..<3:
    echo "Block ", i+1, " - This is repeated code block"
    var x = 42 + i
    echo "Value: ", x
  
  # 使用辅助过程生成并保存重复代码到随机命名的文件
  let sampleCode = """proc exampleProc(i: int) =
  echo "Hello from iteration: ", i
  var localVar = i * 2
  echo "Doubled value: ", localVar
"""
  
  generateAndSaveRepeatedCode(5, sampleCode)