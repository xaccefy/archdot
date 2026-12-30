-- Local performance overrides: allow tearing in CS2 for lowest input latency.
hl.config({ general = { allow_tearing = true } })
hl.window_rule({ match = { class = "^(cs2)$" }, immediate = true })
