from collections import deque

# queue=[]
queue = deque()

queue.append(10)
queue.append(20)
queue.append(30)
queue.append(40)

print(queue.popleft())
print(queue)

queue.append(40)
print(queue)