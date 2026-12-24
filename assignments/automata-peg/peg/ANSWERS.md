# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer:Yes, it is a regular language because all commands follow fixed patterns and rules

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer:It is a semantic problem, not a syntax problem, because the date has the correct format but doesn't actually exist. I would check it after parsing, not in the grammar

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer:It first matches 1h and leaves 30m behind, so the full-line match fails. That's why NhMm should be before Nh

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: PEG uses ordered choice, so it takes the first matching result and doesn't give two different results. The downside is that the order of the rules matters

Sources and help used (if any): Course materials, assignment instructions, Janet PEG documentation, and ChatGPT for explanations and debugging
