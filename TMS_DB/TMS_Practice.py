
learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

search_id = 103
found = None

for learner in learners:
    if learner["id"] == search_id:
        found = learner
        break

if found:
    print("Learner Found:", found)
else:
    print("Learner Not Found")


sorted_learners = sorted(
    learners,
    key=lambda x: x["score"],
    reverse=True
)

print("\nSorted Learners:")
for learner in sorted_learners:
    print(learner)


seen = set()
duplicates = set()

for learner in learners:
    score = learner["score"]

    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate Scores:", duplicates)


total = sum(learner["score"] for learner in learners)
average = total / len(learners)

print("\nAverage Score:", average)
