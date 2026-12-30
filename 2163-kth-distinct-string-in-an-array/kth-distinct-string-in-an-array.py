class Solution:
   def kthDistinct(self,arr,k):
     distinct= []
     for s in arr:
        if arr.count(s) ==1:
          distinct.append(s)
     if len(distinct) >= k:
       return distinct [k-1]
     return ""

        