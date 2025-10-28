// Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
object PointDemo extends App {
  val point1 = Point(3.0, 4.0)
  val point2 = Point(-1.5, 2.7)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
  
  // 计算两点间距离的示例方法
  def distance(p1: Point, p2: Point): Double = {
    math.sqrt(math.pow(p2.x - p1.x, 2) + math.pow(p2.y - p1.y, 2))
  }
  
  println(s"Distance between points: ${distance(point1, point2)}")
}