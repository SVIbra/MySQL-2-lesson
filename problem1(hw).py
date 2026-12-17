import os
os.system("cls")

def majority_element(nums: list) -> int:
    if len(nums) == 0:
        return -1
    return max(nums, key=nums.count)


print(majority_element([7]))
