def find_max(arr):
  if len(arr) == 1:
    return arr[0]

  mid = len(arr) // 2
  left = find_max(arr[:mid])
  right = find_max(arr[mid:])

  return max(left, right)


nums = [14, 3, 27, 9, 18]
print(find_max(nums))