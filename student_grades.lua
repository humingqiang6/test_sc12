-- 创建一个Lua表来存储学生成绩
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
end

local average = total / count

-- 打印结果
print("学生成绩:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("平均分: " .. string.format("%.2f", average))

-- 生成随机文件名
math.randomseed(os.time()) -- 设置随机种子
local random_name = "grades_" .. math.random(10000, 99999) .. ".lua"

-- 将数据保存到随机命名的文件
local file = io.open(random_name, "w")
if file then
    file:write("-- 学生成绩数据\n")
    file:write("local student_grades = {\n")
    for name, grade in pairs(student_grades) do
        file:write('    ["' .. name .. '"] = ' .. grade .. ',\n')
    end
    file:write("}\n\n")
    file:write("-- 平均分\n")
    file:write('local average = ' .. string.format("%.2f", average) .. '\n\n')
    file:write("return {grades = student_grades, average = average}\n")
    file:close()
    print("数据已保存到 " .. random_name)
else
    print("无法创建文件")
end