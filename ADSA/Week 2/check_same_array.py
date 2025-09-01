num1 = [10, 5, 7, 8]
num2 = [5, 7, 8 ,12, 10]


def check_array(num1, num2):
    if len(num1) != len(num2): return False
    hashMap = {}
    for num in num1:
        hashMap[num] = hashMap.get(num, 0) + 1

    for num in num2:
        hashMap[num] =hashMap.get(num, 0) - 1

    for val in hashMap.values():
        if not val:
            return False
    
    return True