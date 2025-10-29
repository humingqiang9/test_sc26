import uuid
import os

# Scala样例类定义
scala_code = '''// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例坐标点实例
val point = Point(3.5, 7.2)
'''

# 生成随机文件名
random_filename = f"point_{str(uuid.uuid4())[:8]}.scala"

# 将Scala代码写入随机命名的文件
with open(random_filename, 'w') as f:
    f.write(scala_code)
    f.write(f'\n// 文件创建时间: {str(uuid.uuid4())}\n')

print(f"Scala样例类已保存到文件: {random_filename}")
print("文件内容:")
print(scala_code)