// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

import scala.util.Random
import java.io.PrintWriter
import java.io.File

object SavePointToFile {
  def main(args: Array[String]): Unit = {
    // 创建一个坐标点实例
    val point = Point(3.5, 7.2)
    
    // 生成随机文件名
    val randomFileName = s"point_${Random.nextInt(10000)}.txt"
    val filePath = s"/workspace/$randomFileName"
    
    // 将坐标点信息保存到文件中
    val writer = new PrintWriter(new File(filePath))
    writer.write(point.toString)
    writer.close()
    
    println(s"坐标点已保存到文件: $filePath")
    println(s"坐标点内容: ${point.toString}")
  }
}