(import ./dfa :as dfa)
#state count and complete test
(print (dfa/state-count dfa/even-as))
(print (dfa/complete? dfa/even-as))
#evemn-as test
(print (dfa/accepts? dfa/even-as "b"))
(print (dfa/accepts? dfa/even-as "bb"))
(print (dfa/accepts? dfa/even-as "aba"))
(print (dfa/accepts? dfa/even-as "abaa"))
