
learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]

# 1. Identify duplicate IDs using a set
seen = set()
duplicates = set()

for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)

print("Duplicate Learner IDs:", sorted(duplicates))


# 2. Create dictionary
learners = {
    101: "Arun",
    102: "Bala",
    103: "Charan",
    104: "David",
    105: "Ezhil",
    106: "Fathima"
}

print("\nLearner Records:", learners)


# 3. Search learner using ID
search_id = 103

if search_id in learners:
    print("Learner Found:", learners[search_id])
else:
    print("Learner Not Found")


# 4. Update learner name
learners[102] = "Bharath"

print("\nUpdated Learner Records:", learners)


# 5. Compare dictionary and list searching

# Dictionary lookup
print("\nDictionary Search:")
print(learners.get(104, "Learner Not Found"))

# List searching
learner_list = [
    (101, "Arun"),
    (102, "Bharath"),
    (103, "Charan"),
    (104, "David"),
    (105, "Ezhil"),
    (106, "Fathima")
]

print("List Search:")
for learner_id, name in learner_list:
    if learner_id == 104:
        print(name)
        break
