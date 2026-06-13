---
title: "Les fermetures (closures)"
date: 2017-09-17
draft: false
description: "Les fermetures (closures) en Lua"
tags: ["lua", "tuto", "exemple", "closures"]
toc:
  enable: true
  auto: true
---

Lua prend en charge les [fonctions anonymes](https://fr.wikipedia.org/wiki/Fonction_anonyme), qui permettent notamment de créer des [fermetures (closures)](https://fr.wikipedia.org/wiki/Fermeture_(informatique)). Une fonction anonyme est utile lorsqu’on souhaite définir une fonction sans lui donner de nom.

Voici un exemple :

```lua
function intSeq()
  i = 0
  -- Début de la fonction anonyme
  return function()
    i = i + 1
    return i
  end
end

nextInt = intSeq()
print(nextInt())
print(nextInt())
print(nextInt())

-- output :
--  1
--  2
--  3
```

La fonction `intSeq` retourne une **fonction anonyme** définie à l’intérieur de son corps. Cette fonction retournée **capture** la variable `i` et forme ainsi une **fermeture**.  
Chaque appel à `nextInt()` met à jour et utilise sa propre version de `i`, stockée dans la fermeture.

### État indépendant pour chaque fermeture

Pour démontrer que chaque fermeture maintient son propre état, examinons cet exemple :

```lua
function intSeq()
  i = 0
  return function()
    i = i + 1
    return i
  end
end

nextInt = intSeq()
print(nextInt())
print(nextInt())
print(nextInt())
print()

newInts = intSeq()
print(newInts())

-- output :
--  1
--  2
--  3
--
--  1
```

Comme vous pouvez le voir, `newInts` redémarre à 1, car il s’agit d’une **nouvelle fermeture** indépendante. Cela permet de créer des générateurs ou des objets avec état très facilement en Lua.
