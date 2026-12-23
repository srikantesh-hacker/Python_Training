
# Training Management System

# 1. Learner Dictionary
learners = {
    101: "Arun",
    102: "Bala",
    103: "Charan"
}

# Search learner
search_id = 102

print("Learner Search:")
print(learners.get(search_id, "Learner Not Found"))


# 2. Course Categories using BST
class Node:
    def __init__(self, data):
        self.data = data
        self.left = None
        self.right = None


def insert(root, data):
    if root is None:
        return Node(data)

    if data < root.data:
        root.left = insert(root.left, data)
    elif data > root.data:
        root.right = insert(root.right, data)

    return root


def display(root):
    if root:
        display(root.left)
        print(root.data, end=" ")
        display(root.right)


root = None

categories = [
    "Python",
    "Java",
    "Data Science",
    "Cloud Computing"
]

for category in categories:
    root = insert(root, category)

print("\n\nCourse Categories:")
display(root)


# 3. Course Prerequisites using Graph
courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": []
}

print("\n\nCourse Prerequisites:")
for course, prerequisites in courses.items():
    print(course, "->", prerequisites)


# 4. Duplicate Enrollment Detection
enrollments = [101, 102, 103, 101, 104, 102]

seen = set()
duplicates = set()

for learner in enrollments:
    if learner in seen:
        duplicates.add(learner)
    else:
        seen.add(learner)

print("\nDuplicate Enrollments:", sorted(duplicates))


# 5. Rolling Attendance Average
attendance = [80, 90, 70, 85, 95, 75, 100]

k = 3
window = sum(attendance[:k])

print("\nRolling Attendance Average:")

print(f"{window / k:.2f}")

for i in range(k, len(attendance)):
    window = window - attendance[i-k] + attendance[i]
    print(f"{window / k:.2f}")


# 6. Find a Pair of Assessment Scores
scores = [10, 20, 30, 40, 50, 60, 70]
target = 90

left = 0
right = len(scores) - 1

while left < right:
    total = scores[left] + scores[right]

    if total == target:
        print("\nAssessment Score Pair:")
        print(scores[left], scores[right])
        break

    elif total < target:
        left += 1

    else:
        right -= 1
else:
    print("\nNo matching score pair found")
