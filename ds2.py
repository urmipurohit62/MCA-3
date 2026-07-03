#1. Spam Detector(linear serach)

arr = [45, 23, 67, 12, 89]
key = 67

for i in range(len(arr)):
    if arr[i] == key:
        print("Element found at index", i)
        break
else:
    print("Element not found")


#2. E-Commerce Price Filter(lower bound)

arr = [30000, 42000, 50000, 51000, 65000]
target = 50000

low = 0
high = len(arr) - 1
ans = -1

while low <= high:
    mid = (low + high) // 2

    if arr[mid] >= target:
        ans = mid
        high = mid - 1
    else:
        low = mid + 1

if ans != -1:
    print("First price >= target is", arr[ans], "at index", ans)
else:
    print("No product found")


#3. IRCTC Waitlist Merger(merge)

a = [1, 4, 7]
b = [2, 3, 8]

i = j = 0
merged = []

while i < len(a) and j < len(b):
    if a[i] < b[j]:
        merged.append(a[i])
        i += 1
    else:
        merged.append(b[j])
        j += 1

while i < len(a):
    merged.append(a[i])
    i += 1

while j < len(b):
    merged.append(b[j])
    j += 1

print("Merged List:", merged)