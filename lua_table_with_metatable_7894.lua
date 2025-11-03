-- Lua table with methods using metatables

-- Create a base class/table
Person = {}
Person.__index = Person

-- Constructor method
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get person's name
function Person:get_name()
    return self.name
end

-- Method to get person's age
function Person:get_age()
    return self.age
end

-- Method to set person's age
function Person:set_age(age)
    self.age = age
end

-- Method to get a description
function Person:description()
    return "Person: " .. self.name .. ", Age: " .. self.age
end

-- Define metamethods
function Person:__tostring()
    return self:description()
end

function Person:__add(other)
    -- Adding two Person objects creates a new one with combined age
    return Person:new(self.name .. " & " .. other.name, self.age + other.age)
end

function Person:__eq(other)
    -- Two persons are equal if name and age are the same
    return self.name == other.name and self.age == other.age
end

-- Create another class to demonstrate inheritance
Student = {}
Student.__index = Student

-- Inherit from Person
setmetatable(Student, {
    __index = Person, -- Look up in Person if not found in Student
    __call = function(cls, ...)
        return cls:new(...)
    end
})

function Student:new(name, age, grade)
    local obj = Person:new(name, age)  -- Call parent constructor
    setmetatable(obj, self)
    obj.grade = grade
    return obj
end

-- Override parent method
function Student:description()
    return "Student: " .. self.name .. ", Age: " .. self.age .. ", Grade: " .. self.grade
end

-- Method specific to Student
function Student:get_grade()
    return self.grade
end

-- Create instances and demonstrate usage
local person1 = Person:new("Alice", 25)
local person2 = Person:new("Bob", 30)

print("Person 1:", person1)
print("Person 2:", person2)

-- Test the __add metamethod
local combined = person1 + person2
print("Combined person:", combined)

-- Test the __eq metamethod
local person3 = Person:new("Alice", 25)
print("person1 == person3:", person1 == person3)

-- Create a student
local student = Student:new("Charlie", 20, "A")
print("Student:", student)
print("Student grade:", student:get_grade())

-- Demonstrate method inheritance
print("Student age:", student:get_age())

-- Example of using __index metamethod for dynamic property access
local person4 = Person:new("Diana", 28)
print("Name:", person4:get_name())
print("Age:", person4:get_age())