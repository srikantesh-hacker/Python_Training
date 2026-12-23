graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print("\n Connected courses for Python Basics:",
      graph["Python Basics"])

vertices = list(graph.keys())
print("\n All vertices:", vertices)

graph_matrix = [
    [0, 1, 0, 0, 0],
    [0, 0, 1, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 0, 0]
]

print("\n Adjacency Matrix:")
for row in graph_matrix:
    print(row)
