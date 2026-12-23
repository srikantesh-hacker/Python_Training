arr = [12, 4, 29, 7, 19]

smallest = arr[0]
largest = arr[0]

for num in arr[1:]:
  if num < smallest:
    smallest = num
  if num > largest:
    largest = num

print("Smallest:", smallest, "Largest:", largest)