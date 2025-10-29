// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  import java.util.UUID
  val randomFileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.scala"
  
  // 将坐标点信息写入随机命名的文件
  import java.io.PrintWriter
  val writer = new PrintWriter(randomFileName)
  try {
    writer.write(s"// 坐标点数据文件\n")
    writer.write(s"val pointData = ${point}\n")
  } finally {
    writer.close()
  }
  
  println(s"坐标点 ${point} 已保存到文件: ${randomFileName}")
}