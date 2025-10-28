-- Script to generate a random-named Lua file containing student grades table and average calculation

-- Function to generate a random string
function randomString(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (a-z, A-Z, 0-9)
        local charType = math.random(1, 3)
        if charType == 1 then
            -- lowercase letter
            result[i] = string.char(math.random(97, 122))
        elseif charType == 2 then
            -- uppercase letter
            result[i] = string.char(math.random(65, 90))
        else
            -- digit
            result[i] = string.char(math.random(48, 57))
        end
    end
    return table.concat(result)
end

-- Create a table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average grade
local averageGrade = calculateAverage(studentGrades)

-- Generate a random filename
local randomName = randomString(10)
local fileName = randomName .. ".lua"

-- Create and write to the random-named file
local file = io.open(fileName, "w")
if file then
    file:write("-- Randomly generated Lua file containing student grades and average calculation\n\n")
    file:write("-- Student grades table\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    
    file:write("-- Function to calculate average grade\n")
    file:write("function calculateAverage(grades)\n")
    file:write("    local total = 0\n")
    file:write("    local count = 0\n")
    file:write("    \n")
    file:write("    for i, student in ipairs(grades) do\n")
    file:write("        total = total + student.grade\n")
    file:write("        count = count + 1\n")
    file:write("    end\n")
    file:write("    \n")
    file:write("    if count > 0 then\n")
    file:write("        return total / count\n")
    file:write("    else\n")
    file:write("        return 0\n")
    file:write("    end\n")
    file:write("end\n\n")
    
    file:write("-- Calculate the average grade\n")
    file:write("local averageGrade = calculateAverage(studentGrades)\n\n")
    
    file:write("-- Print the results\n")
    file:write("print(\"Student Grades:\")\n")
    file:write("for i, student in ipairs(studentGrades) do\n")
    file:write("    print(i .. \". \" .. student.name .. \": \" .. student.grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"\\nAverage Grade: \" .. string.format(\"%.2f\", averageGrade))\n\n")
    
    file:write("-- Return the table and average for use in other scripts\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = averageGrade\n")
    file:write("}\n")
    
    file:close()
    print("Random Lua file created: " .. fileName)
else
    print("Error: Could not create file " .. fileName)
end