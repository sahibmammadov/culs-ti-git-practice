# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]

  (var current-states @{})
  (put current-states (get nfa :start) true)

  (each byte input

    (var next-states @{})

    (eachk state current-states

      (var destinations
        (get (get (get nfa :transitions) state) byte []))

      (each destination destinations
        (put next-states destination true)))

    (set current-states next-states))

  (var accepted false)

  (eachk state current-states
    (when (get (get nfa :accepting) state)
      (set accepted true)))

  accepted)

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (error "TODO: nfa->dfa"))

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet {97 true
              98 true}
   :start :q0
   :accepting {:q3 true}
   :transitions
   {:q0 {97 [:q0 :q1]
         98 [:q0]}
    :q1 {97 [:q2]
         98 [:q2]}
    :q2 {97 [:q3]
         98 [:q3]}
    :q3 {}}}) # TODO

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa nil) # TODO

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star nil) # TODO (bonus)
(def a-plus-or-b-plus nil) # TODO (bonus)
