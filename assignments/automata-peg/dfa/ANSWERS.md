# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: :states for Q, :alphabet for Σ, :transitions for δ, :start for q₀ and :accepting for F. I chose this representation because it is simple and makes it easy to look up transitions

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word is accepted by both automata because they start in q0, which is an accepting state. In even-as zero as is even, and in div-by-3 zero is divisible by 3

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: I would add a dead state called q_dead, and all missing transitions would lead to it

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: div-by-3 needs three states because it must remember three possible remainders: 0, 1 and 2

Sources and help used (if any): I used ChatGPT to learn Janet because I had never worked with this programming language before, and I used the course and lab materials to understand the assignment
