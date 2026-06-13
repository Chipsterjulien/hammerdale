---
title: "Les variables"
date: 2017-09-17
draft: false
description: "Les variables en Lua"
tags: ["lua", "tuto", "exemple", "variable"]
toc:
  enable: true
  auto: true
---

En Lua, les variables se définissent à l’aide du signe égal (`=`) :

```lua
-- Une chaîne de caractères
a = "Hello World"
print(a)

-- output :
--  Hello World
```

### Déclaration multiple

```lua
a, b = "Hello", "World"
print(a .. b)

-- output :
--  HelloWorld
```

### Types de base

Des entiers :

```lua
a = 6
print(a)

-- output :
--  6
```

Des booléens :

```lua
a = true
print(a)

-- output :
--  true
```

Des nombres décimaux :

```lua
a = 3.1415927
print(a)

-- output :
--  3.1415927
```

### Typage dynamique

Comme dans d’autres langages à typage dynamique, Lua ne contraint pas une variable à un type particulier. Une variable peut contenir une chaîne, puis un entier juste après :

```lua
a = "Une chaîne"
a = 4
print(a)

-- output :
--  4
```

### Affectation multiple

```lua
a, b = 1, 2
print(a, b)

-- output :
--  1   2
```

### Valeur spéciale : `nil`

Il est possible d’initialiser une variable vide avec `nil`. Nous verrons plus tard, lors de l’étude de la portée des variables, à quel point cela peut être utile :

```lua
a = nil
print(a)

-- output :
--  nil
```

`nil` permet aussi de “vider” une variable, comme ici avec une table :

```lua
a = {}
print(a)
a = nil
print(a)

-- output :
--  table: 0xe0e920
--  nil
```
