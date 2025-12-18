-- basic function

function displayAge(age)
    age = age or 5
    print("You are: "..age.." years old")
    print("You will be: ".. age + 2 .." years old in 2 years")
    print("You were: ".. age - 1 .. " years old last year")
    print()
end

displayAge()

--summing up numbers using function

local z = 10 

local function sum(num1, num2)
    local y = num1 + z
    return y

end

--local x = sum(2, 3)
print(sum(2, 3))

--even more cooler summing up



local add10 = function (number)
    local outcome = 10 + number
    return number, outcome
end

local stored, output = add10(20)

print(stored.." had 10 added to it: "..output)





--counter

local function counter(number, end_num)
    local count = number + 1
    if(count < end_num) then
        print(count)
        return counter(count, end_num)
    end

    return count
end

print(counter(10, 15))




--anonymus function (manual counter)

local function counter1(number1, end_num1)
    local count1 = 0

    return function ()
        count1 = count1 + 1
        return count1
    end

end

local x1 = counter1()

print(x1())
print(x1())
print(x1())
print(x1())
print(x1())
print(x1())
print(x1())

local function sum1(...)
    local sum2 = 0
    
    for key, value in pairs({...}) do
        sum2 = sum2 + value
    end

    return sum2
end

print(sum1(10, 5, 10))