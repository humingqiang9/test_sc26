-- Create a table with methods and metatable functionality
local MyTable = {}
MyTable.__index = MyTable  -- This allows the table to access its own methods

-- Constructor function to create new instances
function MyTable:new(value)
    local obj = {
        value = value or 0,
        items = {}
    }
    setmetatable(obj, self)
    return obj
end

-- Method to add an item to the table
function MyTable:add_item(item)
    table.insert(self.items, item)
    print("Added item: " .. tostring(item))
end

-- Method to get the count of items
function MyTable:get_count()
    return #self.items
end

-- Method to display all items
function MyTable:display_items()
    print("Items in the table:")
    for i, item in ipairs(self.items) do
        print(i .. ": " .. tostring(item))
    end
end

-- Method to get the current value
function MyTable:get_value()
    return self.value
end

-- Method to set the value
function MyTable:set_value(new_value)
    self.value = new_value
end

-- Metamethod to handle addition operator
function MyTable.__add(a, b)
    local result = MyTable:new()
    result.value = a.value + b.value
    for i, item in ipairs(a.items) do
        table.insert(result.items, item)
    end
    for i, item in ipairs(b.items) do
        table.insert(result.items, item)
    end
    return result
end

-- Metamethod to handle string representation
function MyTable.__tostring(obj)
    return "MyTable object with value: " .. obj.value .. " and " .. obj:get_count() .. " items"
end

-- Metamethod to handle equality comparison
function MyTable.__eq(a, b)
    return a.value == b.value and #a.items == #b.items
end

-- Example usage:
print("Creating two table objects...")
obj1 = MyTable:new(10)
obj2 = MyTable:new(20)

obj1:add_item("apple")
obj1:add_item("banana")

obj2:add_item("orange")

print("Object 1: " .. tostring(obj1))
print("Object 2: " .. tostring(obj2))

print("\nAdding objects together...")
obj3 = obj1 + obj2
print("Result of addition: " .. tostring(obj3))

print("\nComparing objects...")
print("obj1 == obj2: " .. tostring(obj1 == obj2))

return MyTable