import random
import string
import os

# 模拟Scala样例类的行为
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

# 创建一个坐标点实例
point = Point(3.5, 4.2)
print(f"创建的坐标点: {point}")

# 生成随机文件名
def generate_random_filename(extension=".txt"):
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"point_{random_string}{extension}"

# 生成随机文件名并保存坐标点
random_filename = generate_random_filename(".txt")
file_path = os.path.join("/workspace", random_filename)

with open(file_path, 'w') as file:
    file.write(str(point))

print(f"坐标点已保存到文件: {file_path}")

# 验证文件内容
with open(file_path, 'r') as file:
    content = file.read()
    print(f"文件内容: {content}")