learners = {
    101: "Amit",
    102: "Bhagya",
    103: "Chetna"
}

print(learners.get(102))

learners[103] = "Chetna Sharma"
print(learners)

ids = [101, 102, 103, 102, 101]
seen = set()

for i in ids:
    if i in seen:
        print("Duplicate:", i)
    seen.add(i)



# 2nd WAY


records = [
    (101, "Amit"),
    (102, "Bhagya"),
    (103, "Chetna"),
    (102, "Bhagya"),
    (101, "Amit"),
]

# 4) First: use a set to identify duplicate learner IDs from the original list
seen_ids = set()
duplicates = set()

for learner_id, _ in records:
    if learner_id in seen_ids:
        duplicates.add(learner_id)
    else:
        seen_ids.add(learner_id)

print("Duplicate IDs:", duplicates)

# 1) Create a dictionary for learners (using unique IDs)
learners = {}
for learner_id, name in records:
    if learner_id not in learners:
        learners[learner_id] = name

# 2) Search by learner ID
print(learners.get(102))

# 3) Update a learner's name
learners[103] = "Chetna Sharma"
print(learners)