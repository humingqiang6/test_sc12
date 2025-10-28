// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  import java.io.PrintWriter
  import scala.util.Random

  // 创建一个Point实例
  val point = Point(3.5, 7.2)
  println(s"创建的点: $point")

  // 生成随机文件名
  val randomFileName = s"point_${System.currentTimeMillis()}_${Random.nextInt(10000)}.scala"
  val filePath = s"/workspace/$randomFileName"

  // 将Point样例类保存到随机命名的文件中
  val writer = new PrintWriter(filePath)
  writer.write(
    s"""// 随机生成的坐标点文件
       |case class Point(x: Double, y: Double) {
       |  override def toString: String = s"Point($$x, $$y)"
       |}
       |
       |// 示例点实例
       |val examplePoint = Point(${point.x}, ${point.y})
       |println(s"示例点: $$examplePoint")
       |""".stripMargin
  )
  writer.close()

  println(s"坐标点样例类已保存到文件: $filePath")
}