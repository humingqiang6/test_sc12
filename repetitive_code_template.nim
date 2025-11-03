# Template for generating repetitive code in Nim
# This template demonstrates how to create macros that generate repetitive code patterns

import macros

# Example 1: A macro to generate multiple similar procedures
macro generateProcs(procNames: varargs[untyped]): untyped =
  result = newStmtList()
  for procName in procNames:
    let procDef = quote do:
      proc `procName`() =
        echo "Hello from " & astToStr(`procName`)
    result.add(procDef)

# Example 2: A template to create getter and setter methods for a type
template createAccessors(T: type, fieldName: untyped, fieldType: type): untyped =
  proc `fieldName`(self: T): fieldType =
    return self.`fieldName`
  
  proc `fieldName=`(self: var T, value: fieldType) =
    self.`fieldName` = value

# Example 3: A macro to generate boilerplate for a data structure
macro makeDataStruct(name: untyped, fields: varargs[untyped]): untyped =
  result = newStmtList()
  
  # Create the object type
  var objType = newNimNode(nnkTypeDef)
  objType.add(newIdentNode(astToStr(name)))
  objType.add(newEmptyNode())
  var obj = newNimNode(nnkObjectTy)
  obj.add(newEmptyNode())
  obj.add(newEmptyNode())
  let recList = newNimNode(nnkRecList)
  
  # Add fields to the object
  for field in fields:
    if field.kind == nnkIdentDefs:
      let fieldName = field[0]
      let fieldType = field[1]
      recList.add(newIdentDefs(fieldName, fieldType))
  
  obj[1] = recList
  objType[2] = obj
  
  result.add(objType)

# Example 4: Template for implementing common operators
template implementEqOperator(T: type, field: untyped): untyped =
  proc `==`(a, b: T): bool =
    return a.`field` == b.`field`

# Example 5: Template for try-catch wrappers
template withErrorHandling(body: untyped): untyped =
  try:
    body
  except:
    echo "Error occurred: " & getCurrentExceptionMsg()

# Example usage of the templates:
makeDataStruct(Person, [name: string, age: int])
generateProcs(helloWorld, greetUser, sayGoodbye)

# Example of using the accessor template
type
  User = object
    username: string
    email: string

createAccessors(User, username, string)
createAccessors(User, email, string)

# Example of using the equality operator template
implementEqOperator(Person, name)

# Example of using error handling template
proc riskyOperation() =
  withErrorHandling:
    raise newException(ValueError, "Something went wrong")

# Export commonly used templates
export generateProcs, createAccessors, makeDataStruct, implementEqOperator, withErrorHandling