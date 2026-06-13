---
title: "Hello world"
date: 2017-09-17
draft: false
description: "Premier programme en Lua : le Hello World"
tags: ["lua", "tuto", "exemple", "hello world"]
toc:
  enable: true
  auto: true
---

Notre premier programme affichera le message classique “Hello World”. Voici le code source complet :

```lua
print("Hello World")
```

Oui, oui, c’est tout !  
Pour exécuter le programme, enregistrez ce code dans un fichier nommé `hello-world.lua`, puis, dans un terminal, lancez la commande suivante :

```shell
$ lua hello-world.lua

Hello World
```

Nous pouvons également rendre ce programme exécutable directement, sans devoir taper `lua` à chaque fois. Pour cela, il suffit de modifier les permissions du fichier :

```shell
$ chmod +x hello-world.lua
```

Ensuite, vous pouvez le lancer directement ainsi :

```shell
$ ./hello-world.lua

Hello World
```

Maintenant que nous savons créer et exécuter un programme simple en Lua, explorons ensemble les bases du langage.
