// Scala trait with both abstract and concrete methods
trait MyTrait {
  // Abstract methods (no implementation)
  def abstractMethod1: String
  def abstractMethod2(x: Int): Int
  
  // Concrete method (with implementation)
  def concreteMethod: String = {
    "This is a concrete method with implementation"
  }
  
  // Another concrete method that uses abstract methods
  def combinedMethod: String = {
    s"Abstract method result: ${abstractMethod1}, and processed value: ${abstractMethod2(10)}"
  }
}

// Example implementation of the trait
class MyClass extends MyTrait {
  def abstractMethod1: String = "Implementation of abstract method 1"
  
  def abstractMethod2(x: Int): Int = x * 2
}