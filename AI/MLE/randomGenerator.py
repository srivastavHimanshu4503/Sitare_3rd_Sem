import random

table = {}

for i in range(10):
    cnt = 0
    for _ in range(1000):
        A = random.random() <= 0.5
        B = random.random() <= 0.4
        cnt += A*B
    avg = cnt/1000
    table[i+1] = avg

for key, value in table.items():
    print(f"{key}: {value}")
        
avg = sum(list(table.values()))/10
print(f"The absolute average is {avg}")

# Make a story to explain this simulation