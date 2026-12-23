
from collections import deque

# 1. Graph using adjacency list
graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}

print("Adjacency List:")
for course in graph:
    print(course, ":", graph[course])


# 2. Graph using adjacency matrix
nodes = list(graph.keys())

matrix = [[0 for _ in nodes] for _ in nodes]

for i in range(len(nodes)):
    for neighbor in graph[nodes[i]]:
        j = nodes.index(neighbor)
        matrix[i][j] = 1

print("\nAdjacency Matrix:")
print("    ", nodes)

for i in range(len(nodes)):
    print(nodes[i], matrix[i])


# 3. BFS Traversal
def bfs(graph, start):
    visited = set()
    queue = deque([start])
    visited.add(start)

    while queue:
        node = queue.popleft()
        print(node, end=" ")

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append(neighbor)


# 4. DFS Traversal
def dfs(graph, start, visited=None):
    if visited is None:
        visited = set()

    visited.add(start)
    print(start, end=" ")

    for neighbor in graph[start]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited)


# 5. Find path using BFS
def find_path(graph, start, target):
    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        node, path = queue.popleft()

        if node == target:
            return path

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append((neighbor, path + [neighbor]))

    return None


print("\n\nBFS Traversal:")
bfs(graph, "Python Basics")

print("\n\nDFS Traversal:")
dfs(graph, "Python Basics")

path = find_path(
    graph,
    "Python Basics",
    "Machine Learning"
)

print("\n\nPath from Python Basics to Machine Learning:")
print(" -> ".join(path) if path else "No path found")
