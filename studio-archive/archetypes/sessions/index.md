---
title: '{{ replace (replaceRE "^[0-9]{4}-[0-9]{2}-[0-9]{2}-" "" .Name) "-" " " | title }}'
date: {{ .Date }}          # the day you recorded, not the day you publish
draft: true                # drafts are hidden until you set this to false
artists: []                # e.g. ["Band Name"]; one browse page is built per name
tags: []
ia: ""                     # Internet Archive identifier (the part after /details/)
format: ""                 # e.g. "24-bit / 48 kHz WAV"
gear: ""                   # mics, room, anything worth noting
coverAlt: ""               # describe cover.jpg for screen readers
tracks:
  - title: ""
    length: ""
---

Write about the session here.
