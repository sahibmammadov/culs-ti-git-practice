(use ./command)

# add
(pp (parse "add Read Sipser"))
(pp (parse "add \"Read Sipser\""))
(pp (parse "add \"Read \\\"Sipser\\\"\""))
(pp (parse "add Write lab report #ti"))
(pp (parse "add Lab due 2026-12-03"))
(pp (parse "add Lab due 2026-12-03 at 14:30"))
(pp (parse "add Lab for 45m"))
(pp (parse "add Lab for 1h30m"))
(pp (parse "add Lab #ti due 2026-12-03 at 14:30 for 2h"))

# start
(pp (parse "start Lab"))
(pp (parse "start \"TI seminar\" #ti #exam"))
(pp (parse "start Lab at 09:15"))
(pp (parse "start Lab #work at 23:59"))

# stop
(pp (parse "stop"))
(pp (parse "stop at 00:00"))
(pp (parse "stop at 23:59"))

# done
(pp (parse "done 1"))
(pp (parse "done 7"))
(pp (parse "done 120"))

# list
(pp (parse "list"))
(pp (parse "list today"))
(pp (parse "list week #ti"))
(pp (parse "list all #ti #exam"))
(pp (parse "list #week"))

# nil
(pp (parse "Add Lab"))
(pp (parse "add"))
(pp (parse "add \"\""))
(pp (parse "add #ti"))
(pp (parse "add Lab #TI"))
(pp (parse "add Lab at 25:00"))
(pp (parse "add Lab due 2026-13-03"))
(pp (parse "stop now"))
(pp (parse "done 0"))
(pp (parse "done 07"))
(pp (parse "list weekly"))