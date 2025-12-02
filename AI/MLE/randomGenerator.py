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
"""
Perfect — that’s actually a **beautiful analogy** to explain what’s happening in your simulation. Let’s connect your **university story** directly to the **Python code** and the **probability concept** behind it.

---

### 🎓 The Story Explained (Linked to Simulation)

Imagine there are **two students** in a university:

* **A** attends college **50% of the time** (500 out of 1000 days).
* **B** attends college **40% of the time** (400 out of 1000 days).

Now, you’re trying to find **how often both A and B are present on the same day** — that’s their **interaction count**.

* On any given day, A can either **come (True)** or **stay home (False)**.
* Similarly, B can either **come (True)** or **stay home (False)**.

So, in your simulation:

```python
A = random.random() <= 0.5  # A comes to college
B = random.random() <= 0.4  # B comes to college
```

And `A * B` represents whether **both** came that day (1 for yes, 0 for no).

---

### 🎯 Connecting to the Numbers

* A comes 500 days out of 1000 → Probability = 0.5
* B comes 400 days out of 1000 → Probability = 0.4

Now, the only days they meet are when **both come**:
[
P(\text{A and B meet}) = P(A) \times P(B) = 0.5 \times 0.4 = 0.2
]

That means, **on 20% of the days**, both A and B are at college together.

So if we simulate 1000 days:
[
1000 \times 0.2 = 200
]
They meet roughly **200 times**.

---

### 💡 Why 200 Is Neither Minimum nor Maximum

* The **minimum interaction** (0) happens if their schedules never overlap.
* The **maximum interaction** (400) happens if B only attends on days when A also comes.

But in *random*, *independent* attendance, the overlap happens purely by chance — and statistically, it settles around **the expected value of 200**.
That 200 comes from the **product of their independent probabilities (0.5 × 0.4)** — the natural balance between both students’ individual attendance patterns.

---

### 🧠 How It Relates to the Simulation

Your code is doing exactly this but in a random, automated way:

* It simulates 1000 “college days.”
* Randomly decides if A and B come on each day.
* Counts how often both are present.
* Repeats the experiment 10 times and averages the result.

Every run gives slightly different results (like 0.195, 0.203, etc.), but when averaged, it converges toward **0.2** — the expected 20% overlap, or **200 shared days**.

---

### 🏁 In Simple Terms

> Even though A comes 500 days and B comes 400 days, they don’t always overlap perfectly.
> On average, they’ll meet 200 times — not because of luck, but because **probability predicts that only 20% of the time both will coincide.**

That “200” isn’t random — it’s the **mathematical middle ground** determined by their independent attendance chances, just like the **0.2** average in your simulation.

"""