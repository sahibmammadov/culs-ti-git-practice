(use ./nfa)

(print "third-from-end-a test with nfa")
(print "aaba - expected true: " (nfa-accepts? third-from-end-a "aaba"))
(print "aba  - expected true: " (nfa-accepts? third-from-end-a "aba"))
(print "baa  - expected false:" (nfa-accepts? third-from-end-a "baa"))
(print "baba - expected true: " (nfa-accepts? third-from-end-a "baba"))
(print "empty - expected false:" (nfa-accepts? third-from-end-a ""))