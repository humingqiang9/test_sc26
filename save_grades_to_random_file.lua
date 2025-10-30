-- 学生成绩表
local studentGrades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分的函数
function calculateAverage(grades)
    local total = 0
    for i, student in ipairs(grades) do
        total = total + student.score
    end
    return total / #grades
end

-- 计算平均分
local average = calculateAverage(studentGrades)

-- 生成随机文件名
local randomName = "student_data_" .. math.random(100000, 999999) .. ".lua"

-- 创建文件并写入数据
local file = io.open(randomName, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local studentData = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("        {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. average .. "\n")
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. randomName)
    print("学生平均分: " .. average)
else
    print("无法创建文件: " .. randomName)
end