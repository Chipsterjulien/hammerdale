---
title: "Les valeurs"
date: 2017-09-17
draft: false
description: "Les valeurs en Lua"
tags: ["lua", "tuto", "exemple", "valeur"]
toc:
  enable: true
  auto: true
---

Lua dispose d’une variété de types de valeurs comme les chaînes de caractères, les nombres décimaux, les booléens, etc. Voici quelques exemples de base.

### Chaînes de caractères

Les chaînes peuvent être concaténées avec l’opérateur `..` :

```lua
print("Lu" .. "a")

-- output :
--  Lua
```

### Nombres

Addition avec des entiers :

```lua
print("1+1=" .. 1+1)

-- output :
--  1+1=2
```

Division avec des nombres décimaux :

```lua
print("7.0/3.0=" .. 7.0/3.0)

-- output :
--  7.0/3.0=2.3333333333333
```

Division entière (division avec arrondi à l’entier inférieur) :

```lua
print("7.0//3.0=" .. 7.0//3.0)

-- output :
--  2
```

### Booléens

Exemples avec les opérateurs logiques :

```lua
print(true and false)
print(true or false)
print(not true)

-- output :
--  false
--  true
--  false
```

Même si les sorties sont déjà indiquées sous chaque exemple, vous pouvez copier l’ensemble du code dans un fichier `values.lua` et l’exécuter ainsi :

```shell
$ lua values.lua
Lua
1+1=2
7.0/3.0=2.3333333333333
2
false
true
false
```
