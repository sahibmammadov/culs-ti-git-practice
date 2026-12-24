# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer:My NFA uses the same structure as my DFA, with states, alphabet, start state, accepting states and transitions. The main difference is that an NFA transition can lead to multiple states instead of just one

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer:

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer:The DFA needs to keep track of all possible combinations of NFA states because an NFA can be in several states at once.And in mathematics with n states, there can be up to 2^n different combinations

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer:There are 8 subsets that are never reached, because only 8 of the 16 possible subsets can be reached from the starting state. All reached subsets contain q0 because q0 has a transition back to itself on both a and b, so it is always included.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer:

Sources and help used (if any): Used the course lab materials and Janet documentation for reference. ChatGPT was used for help understanding NFA concepts, subset construction, and debugging the implementation.
