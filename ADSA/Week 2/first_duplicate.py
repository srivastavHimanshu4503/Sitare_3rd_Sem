def find_first_duplicate(s):
    hash_map = {}
    for char in s:
        hash_map[char] = hash_map.get(char, 0)  + 1
        if hash_map[char] > 1:
            return char
    return -1

print(find_first_duplicate(s := input("Enter the string: ")))