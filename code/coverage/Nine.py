def linear_search(arr, target):
  for i in range(len(arr)):
    if arr[i] == target:
      return i
  return -1


numbers = [10, 8, 25, 67, 23, 31, 20]
target = 31

result = linear_search(numbers, target)
if result != -1:
  print("Element found at index: ", result)
else:
  print("Sorry Element not found!")