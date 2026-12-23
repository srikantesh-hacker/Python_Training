"""
Challenge 1: Course Prerequisite Path Finder
courses = {    "Python Basics": ["Advanced Python"],    "Advanced Python": ["Machine Learning"],    "SQL": ["Data Analytics"],    "Machine Learning": []}
 
 
Task--:
- Implement BFS.
- Find a path from Python Basics to Machine Learning.
- Return the path or None.
Challenge 2: Duplicate Learner Detection
learner_ids = [101, 102, 103, 101, 104, 102, 105]
 
 
Task:
- Use a Set.
- Identify duplicate learner IDs.
- Do not use nested loops.
Expected output:
[101, 102]
"""


from collections import deque

courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL": ["Data Analytics"],
    "Machine Learning": [],
}


def find_prerequisite_path(graph, start, goal):
    if start not in graph:
        return None
    if start == goal:
        return [start]

    visited = {start}
    queue = deque([(start, [start])])

    while queue:
        current, path = queue.popleft()
        for next_course in graph.get(current, []):
            if next_course not in visited:
                new_path = path + [next_course]
                if next_course == goal:
                    return new_path
                visited.add(next_course)
                queue.append((next_course, new_path))

    return None


path = find_prerequisite_path(courses, "Python Basics", "Machine Learning")
print(path)


learner_ids = [101, 102, 103, 101, 104, 102, 105]

def find_duplicates(ids):
    seen = set()
    duplicates_seen = set()
    duplicates = []

    for lid in ids:
        if lid in seen:
            if lid not in duplicates_seen:
                duplicates_seen.add(lid)
                duplicates.append(lid)
        else:
            seen.add(lid)

    return duplicates


print("\n" + str(find_duplicates(learner_ids)))
