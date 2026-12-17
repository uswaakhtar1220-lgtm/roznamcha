# AI log

This file is part of your submission from week 5. Add one entry for each time AI helped you in a way that mattered: it wrote code you kept, it explained something you were stuck on, or it gave you an answer that turned out to be wrong.

Your teacher grades this log for honesty and for what you noticed, not for its length. "AI wrote this and I fixed two bugs" is a good entry. If you didn't use AI for a week's work, write that under the week's heading.

Copy the five lines below for each entry, and fill them in.

## Week 5

Entry 1 is required this week. Step 8 of the handout tells you what to do.

### Entry 1: two solutions, compared

-Summary: I asked AI for Level 2 assistance to help me understand and explain all seven TODOs.

What the AI produced: It provided two solutions. Solution A copies the list using [...entries] and then uses Dart’s built-in sort() method, which has a time complexity of O(n log n). Solution B uses a manually implemented insertion sort, which has a worst-case time complexity of O(n²). I first wrote my own code for TODO 4 and then compared it with both solutions.

What was wrong or missing, and how I found it: Both solutions passed all seven tests in entry_queries_test.dart, and I did not find any bugs in either solution. Initially, my entry_queries.dart file still contained the starter code with empty TODOs, which caused the search and sorting tests to fail. I identified this by checking the test output.

What I changed: I chose Solution A because it is shorter, more efficient, and easier for me to understand and explain.

One thing I learned: The sort() method modifies the original list, so I should create a copy using [...entries] before sorting to avoid changing the original list. 