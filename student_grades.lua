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

-- 计算并输出平均分
local average = calculateAverage(studentGrades)
print("学生平均分: " .. average)

-- 输出所有学生成绩
for i, student in ipairs(studentGrades) do
    print("学生: " .. student.name .. ", 成绩: " .. student.score)
end

-- 返回包含学生成绩和平均分的表
return {
    students = studentGrades,
    average = average
}