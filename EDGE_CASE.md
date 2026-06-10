# Document your edge case here
- To get marks for this section you will need to explain to your tutor:
1) The edge case you identified
If no students exist in the database, calling /stats with empty marks could fail or return misleading stats.
2) How you have accounted for this in your implementation
Just add a check, if marks list is empty, return count=0, average=0, min=0, max=0.


（also, when create a student with no mark, it could go wrong and return 500）