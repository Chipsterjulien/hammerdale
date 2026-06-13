---
title: "La récursivité"
date: 2017-09-17
draft: false
description: "La récursivité en Lua"
tags: ["lua", "tuto", "exemple", "récursivité"]
toc:
  enable: true
  auto: true
---

La **récursivité** désigne le fait pour une fonction de **s’appeler elle-même**.  
C’est une méthode souvent utilisée pour résoudre des problèmes qui peuvent être décomposés en sous-problèmes similaires.

Dans l’exemple suivant, la fonction `fact` s’appelle elle-même jusqu’à atteindre le cas de base `fact(0)` :

```lua
function fact(n)
  if n == 0 then
    return 1
  end

  return n * fact(n - 1)
end

print(fact(7))

-- output :
--  5040
```

Ici, le calcul effectué est :

```
7 * 6 * 5 * 4 * 3 * 2 * 1 = 5040
```

Il est important de toujours définir un **cas de base** (`if n == 0 then return 1 end`) pour éviter une récursion infinie.
