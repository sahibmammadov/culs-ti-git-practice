# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (get dfa :start))
  (var valid true)

  (each byte input
    (unless (get dfa :alphabet byte)
      (set valid false))

    (when valid
      (var next-state
        (get (get (get dfa :transitions) state) byte))

      (unless next-state
        (set valid false))

      (when next-state
        (set state next-state))))

  (if (and valid (get (get dfa :accepting) state))
    true
    false))

(defn complete?
  "True when every state has a transition for every symbol."
  [dfa]
  (var result true)
  (each state (get dfa :states)
    (eachk symbol (get dfa :alphabet)
      (unless (get (get (get dfa :transitions) state) symbol)
        (set result false))))
  result)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:q0 :q1]
   :alphabet {97 true
              98 true}
   :start :q0
   :accepting {:q0 true}
   :transitions
   {:q0 {97 :q1
         98 :q0}
    :q1 {97 :q0
         98 :q1}}}) # TODO

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:q0 :q1 :q2]
   :alphabet {48 true
              49 true}
   :start :q0
   :accepting {:q0 true}
   :transitions
   {:q0 {48 :q0
         49 :q1}
    :q1 {48 :q2
         49 :q0}
    :q2 {48 :q1
         49 :q2}}}) # TODO

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:q0 :q1 :q2]
   :alphabet {97 true
              98 true}
   :start :q0
   :accepting {:q2 true}
   :transitions
   {:q0 {97 :q1
         98 :q0}
    :q1 {97 :q1
         98 :q2}
    :q2 {97 :q1
         98 :q0}}}) # TODO

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet {97 true
              98 true}
   :start :q0
   :accepting {:q2 true}
   :transitions
   {:q0 {97 :q1}
    :q1 {98 :q2}
    :q2 {}}}) # TODO
