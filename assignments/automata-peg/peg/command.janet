# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      # TODO: the other rules from the spec.
      :word-end (if (+ " " -1) 0)
      :digit (range "09")

      :id (number (* (range "19") (any :digit)))

      :year (number (repeat 4 :digit))
      :month (number
               (+ (* "0" (range "19"))
                  (* "1" (range "02"))))
      :day (number
             (+ (* "0" (range "19"))
                (* (range "12") :digit)
                (* "3" (range "01"))))

      :date
      (/ (* :year "-" :month "-" :day :word-end)
         ,(fn [year month day]
            {:year year :month month :day day}))

      :hour (number
              (+ (* "0" :digit)
                 (* "1" :digit)
                 (* "2" (range "03"))))
      :minute (number
                (* (range "05") :digit))

      :time
      (/ (* :hour ":" :minute :word-end)
         ,(fn [hour minute]
            {:hour hour :minute minute}))

      :duration
      (+ (/ (* (number (some :digit)) "h"
               (number (some :digit)) "m")
            ,(fn [hours minutes]
               (+ (* hours 60) minutes)))
         (/ (* (number (some :digit)) "h")
            ,(fn [hours]
               (* hours 60)))
         (/ (* (number (some :digit)) "m")
            ,(fn [minutes]
               minutes)))

      :tag
      (* "#" (<- (some (+ (range "az" "09") "-")))
         :word-end)

      :tags (group (any (* :S :tag)))

      :quoted-title
      (* "\""
         (% (some
              (+ (/ "\\\"" "\"")
                 (/ "\\\\" "\\")
                 (<- (if-not (+ "\"" "\\") 1)))))
         "\"" :word-end)

      :title-stop
      (+ (* :S "#")
         (* :S "due" :word-end)
         (* :S "at" :word-end)
         (* :S "for" :word-end)
         (* :S -1)
         "\""
         -1)

      :bare-title
      (* (not (+ "#" "\""
                 (* "due" :word-end)
                 (* "at" :word-end)
                 (* "for" :word-end)))
         (<- (to :title-stop)))

      :title (+ :quoted-title :bare-title)

      :time-part
      (/ (* :S "at" :S :time)
         ,(fn [time]
            {:time time}))

      :due-part
      (/ (* :S "due" :S :date
            (group (? :time-part)))
         ,(fn [date times]
            (var result @{:date date})
            (each item times
              (eachp [key value] item
                (put result key value)))
            result))

      :duration-part
      (/ (* :S "for" :S :duration :word-end)
         ,(fn [duration]
            {:duration duration}))

      :range
      (+ (* "today" :word-end (constant :today))
         (* "week" :word-end (constant :week))
         (* "all" :word-end (constant :all)))

      :add
      (/ (* "add" :S :title :tags
            (group (* (? :due-part)
                      (? :duration-part))))
         ,(fn [title tags extras]
            (var result
              @{:command :add
                :title title
                :tags tags})
            (each extra extras
              (eachp [key value] extra
                (put result key value)))
            result))

      :start
      (/ (* "start" :S :title :tags
            (group (? :time-part)))
         ,(fn [title tags extras]
            (var result
              @{:command :start
                :title title
                :tags tags})
            (each extra extras
              (eachp [key value] extra
                (put result key value)))
            result))

      :stop
      (/ (* "stop" (group (? :time-part)))
         ,(fn [extras]
            (var result @{:command :stop})
            (each extra extras
              (eachp [key value] extra
                (put result key value)))
            result))

      :done
      (/ (* "done" :S :id :word-end)
         ,(fn [id]
            {:command :done :id id}))

      :list
      (/ (* "list"
            (group (? (* :S :range)))
            :tags)
         ,(fn [ranges tags]
            (var result
              @{:command :list
                :tags tags})
            (when (> (length ranges) 0)
              (put result :range (first ranges)))
            result))

      :main
      (* :_ (+ :add :start :stop :done :list) :_ -1)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
