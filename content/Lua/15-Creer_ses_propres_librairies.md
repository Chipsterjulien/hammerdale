---
title: "Créer ses propres librairies"
date: 2017-09-17
draft: false
description: "Créer ses propres librairies en Lua"
tags: ["lua", "tuto", "exemple", "librairies"]
toc:
  enable: true
  auto: true
---

## Première version

Créez un fichier nommé **mymodule.lua**, puis ajoutez le code suivant :

```lua
local mymodule = {}

function mymodule.foo()
  print("Hello world!")
end

return mymodule
```

Pour utiliser cette bibliothèque dans un autre fichier, il suffit de l’importer avec `require` :

```lua
monModule = require "mymodule"
monModule.foo()

-- output :
--  Hello world!
```

Si votre module est situé dans un ou plusieurs sous-répertoires, utilisez la notation par points :

```lua
monModule = require "monRep.unAutreRep.mymodule"
monModule.foo()

-- output :
--  Hello world!
```

> 🔹 En Lua, le séparateur pour `require` est un **`.`** et non `/` ou `\`.

### Exemple complet

**Fichier :** `fmt/printf.lua`

```lua
local fmt = {}

function fmt.printf(str, ...)
  io.write(string.format(str, ...))
end

return fmt
```

**Fichier utilisateur :**

```lua
local fmt = require "fmt.printf"

local name = "Julien"
fmt.printf("Bonjour %s", name)

-- output :
--  Bonjour Julien
```

## Deuxième version (fonction directe)

C’est une forme plus directe, que certains préfèrent, car elle évite de préfixer les appels avec un nom de module. Elle est souvent plus concise.

### Exemple complet

**Fichier :** `fileExists.lua`

```lua
local function fileExists(filename)
  local f = io.open(filename, 'r')
  if f ~= nil then
    io.close(f)
    return true
  else
    return false
  end
end

return fileExists
```

**Fichier utilisateur :** `test.lua`

```lua
local fileExists = require("fileExists")

local response = fileExists("fileExists.lua")
print(response)

response = fileExists("fichier_qui_nexiste_pas.lua")
print(response)

-- output :
--  true
--  false
```

Les deux méthodes sont valables : utilisez celle qui vous semble la plus adaptée à votre projet.
