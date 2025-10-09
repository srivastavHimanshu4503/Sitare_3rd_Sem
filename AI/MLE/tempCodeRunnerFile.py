import random

table = {}

for i in range(10):
    n = 1000
    A = []
    B = []
    while n:
        random_number_A = random.random()
        random_number_B = random.random()
        if random_number_A <= 0.5:
            A.append(1)
        else:
            A.append(0)
        if random_number_B <= 0.4:
            B.append(1)
        else:
            B.append(0)
        n -= 1
    intersection = [1 for i in range(1000) if A[i] == B[i] == 1]
    avg = sum(intersection)/1000
    table[i+1] = avg

for key, value in table.items():
    print(f"{key}: {value}")
        