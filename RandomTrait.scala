// Scala trait with both abstract and concrete methods
trait RandomTrait {
  // Abstract methods (no implementation)
  def abstractMethod1: String
  def abstractMethod2(x: Int): Int
  
  // Concrete method (with implementation)
  def concreteMethod: String = {
    "This is a concrete method with implementation"
  }
  
  // Another concrete method
  def anotherConcreteMethod(x: Int, y: Int): Int = {
    x + y
  }
}

// Example implementation of the trait
class ExampleClass extends RandomTrait {
  def abstractMethod1: String = "Implemented abstract method 1"
  
  def abstractMethod2(x: Int): Int = x * 2
}