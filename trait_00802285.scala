/**
 * A Scala trait with both abstract and concrete methods
 */
trait ExampleTrait {
  // Abstract methods (no implementation)
  def abstractMethod(): String
  def anotherAbstractMethod(x: Int): Int
  
  // Concrete method (with implementation)
  def concreteMethod(): String = {
    "This is a concrete method with implementation"
  }
  
  // Another concrete method that uses abstract methods
  def combinedMethod(): String = {
    s"Result: ${abstractMethod()} and ${anotherAbstractMethod(10)}"
  }
}

// Example implementation of the trait
class ExampleImpl extends ExampleTrait {
  def abstractMethod(): String = "Implemented abstract method"
  
  def anotherAbstractMethod(x: Int): Int = x * 2
}