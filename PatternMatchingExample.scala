object PatternMatchingExample extends App {
  def describeValue(x: Any): String = x match {
    case i: Int if i < 0 => "Negative integer"
    case i: Int => "Positive or zero integer"
    case s: String if s.isEmpty => "Empty string"
    case s: String => s"Non-empty string: $s"
    case _: List[_] => "A list of something"
    case _ => "Unknown value"
  }

  // Ejemplos de uso
  println(describeValue(-5))        // Negative integer
  println(describeValue(10))        // Positive or zero integer
  println(describeValue(""))        // Empty string
  println(describeValue("Hello"))   // Non-empty string: Hello
  println(describeValue(List(1,2,3))) // A list of something
  println(describeValue(3.14))      // Unknown value
}