---
title: "Les commentaires"
date: 2017-09-17
draft: false
description: "Les commentaires en Lua"
tags: ["lua", "tuto", "exemple", "commentaires"]
toc:
  enable: true
  auto: true
---

## Le plus simple

Les commentaires permettent de documenter son code. Ils facilitent :

* Une relecture plus aisée de son propre code
* Une meilleure compréhension après une période sans avoir consulté le code
* Une clarté accrue lorsqu'on partage son code en ligne
* …

Il est recommandé d’écrire les commentaires en anglais, surtout si vous publiez votre code sur une plateforme accessible à l'international.

Ne pas commenter son code est une erreur fréquente qui se paie sur le long terme.

Voici un exemple de commentaire :

```lua
-- Je suis un commentaire
```

Un autre exemple :

```lua
-- print(5) Cette ligne ne sera jamais exécutée
print(10)
```

Si vous exécutez ce code, les commentaires ne s’affichent pas. Ils ne sont pas lus par l’interpréteur Lua.

```shell
$ lua commentaire.lua

10
```

## Les autres formes

Maintenant que nous avons vu la forme la plus courante, explorons les autres.

### Les commentaires de bloc

```lua
--[[
  Ceci est un commentaire de bloc, car il s'étale sur une ou plusieurs lignes.
  Nous pouvons aller à la ligne…
  Une autre ligne…
  Et encore une autre…
]]
```

### Version avec délimiteurs personnalisés

Moins intuitif mais possible :

```lua
--[=[
  Commentaire de bloc.
  Lui aussi est multilignes
--]=]

print('Je ne suis pas un commentaire')

--[==[
  Un autre commentaire de bloc
  et multilignes
--]==]

print('Je ne suis pas non plus un commentaire')
```

Vous pouvez mettre autant de `=` que vous le souhaitez entre les `[[` et `]]`.

Une autre forme similaire :

```lua
--[[
  Je suis un commentaire de bloc
  donc je suis multilignes
--]]
```

### Cas particuliers

Voici deux formes un peu plus spéciales :

```lua
---[[
  print("Lua c'est la vie")
--[=[]]
  print("Lua c'est la vie")
--]=]
```

```lua
--[[
  print('Lua c'est la vie')
--[=[]]
  print("Lua c'est la vie")
--]=]
```
