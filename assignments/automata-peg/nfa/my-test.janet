(use ./nfa)
(def converted (nfa->dfa third-from-end-a))

(print "third-from-end-a test with nfa")
(print (nfa-accepts? third-from-end-a "aaba"))
(print (nfa-accepts? third-from-end-a "aba"))
(print (nfa-accepts? third-from-end-a "baa"))
(print (nfa-accepts? third-from-end-a "baba"))
(print (nfa-accepts? third-from-end-a ""))
