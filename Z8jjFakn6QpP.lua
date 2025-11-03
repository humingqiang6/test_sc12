-- Lua table with methods using metatables
local Person = {}
Person.__index = Person

-- Constructor function
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get name
function Person:get_name()
    return self.name
end

-- Method to get age
function Person:get_age()
    return self.age
end

-- Method to set name
function Person:set_name(name)
    self.name = name
end

-- Method to set age
function Person:set_age(age)
    self.age = age
end

-- Method to get a description
function Person:description()
    return "Person: " .. self.name .. ", Age: " .. self.age
end

-- Metamethod for string conversion
function Person.__tostring(self)
    return self:description()
end

-- Metamethod for addition (combining two persons' ages)
function Person.__add(self, other)
    return self.age + other.age
end

-- Metamethod for comparison
function Person.__eq(self, other)
    return self.name == other.name and self.age == other.age
end

-- Example usage:
print("Creating two persons...")
local person1 = Person:new("Alice", 30)
local person2 = Person:new("Bob", 25)

print(person1:description())
print(person2:description())

print("Using metamethods...")
print("Person1 as string: " .. tostring(person1))
print("Combined age: " .. (person1 + person2))

if person1 == person2 then
    print("Persons are equal")
else
    print("Persons are not equal")
end

return Person