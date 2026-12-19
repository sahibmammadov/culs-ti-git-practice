(import ./dfa :as dfa)
#state count and complete test
(print "even as func")
(print (dfa/state-count dfa/even-as))
(print (dfa/complete? dfa/even-as))
#evemn-as test
(print (dfa/accepts? dfa/even-as "b"))
(print (dfa/accepts? dfa/even-as "bb"))
(print (dfa/accepts? dfa/even-as "aba"))
(print (dfa/accepts? dfa/even-as "abaa"))
#exactly-ab
(print (dfa/accepts? dfa/exactly-ab "ab"))
(print (dfa/accepts? dfa/exactly-ab ""))
(print (dfa/accepts? dfa/exactly-ab "a"))
(print (dfa/accepts? dfa/exactly-ab "b"))
(print (dfa/accepts? dfa/exactly-ab "abc"))
(print "exactly ab func")
(print (dfa/complete? dfa/exactly-ab))
(print (dfa/state-count dfa/exactly-ab))
