---
title: "L'instruction break"
date: 2017-09-17
draft: false
description: "L'instruction break en Lua"
tags: ["lua", "tuto", "exemple", "break"]
toc:
  enable: true
  auto: true
---

Dans les boucles (`for`, `until`, `while`), il est possible d’arrêter l’exécution avant qu’elle n’aille jusqu’au bout, grâce à l’instruction `break` :

```lua
for i = 0, 5 do
  if i == 2 then
    print("On arrête la boucle ici")
    break
  end

  print(i)
end

-- output :
--  0
--  1
--  On arrête la boucle ici
```
