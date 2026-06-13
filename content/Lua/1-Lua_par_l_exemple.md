---
title: "Lua par l'exemple"
date: 2017-09-17
draft: false
description: "Apprendre Lua par l'exemple"
tags: ["lua", "tuto", "exemple", "cours"]
toc:
  enable: true
  auto: true
---

## Présentation

Lua n’est pas un langage très répandu, mais il est extrêmement léger. Comprenez par là qu’il occupe très peu d’espace (~185 Ko selon le compilateur et la version). C’est sans doute l’un des langages ayant la courbe d’apprentissage la plus courte. Il est donc idéal pour les débutants, notamment ceux qui n’ont aucune connaissance en informatique mais qui en ont besoin pour un projet spécifique.

De plus, Lua s’interface très facilement avec le C/C++. On le retrouve dans de nombreux domaines et projets :

* [Löve](https://love2d.org/), un framework pour jeux 2D
* [LOVR](https://lovr.org/), un framework pour jeux VR en 3D
* [Defold](https://defold.com/), un autre moteur de jeux 2D
* [AwesomeWM](https://awesomewm.org/), un gestionnaire de fenêtres pour Linux
* [Des kits Wi-Fi programmables](https://robokits.co.in/iot-internet-of-things/nodemcu-lua-based-15-in-1-iot-wifi-starter-kit)
* [Les radiocommandes Taranis](https://www.frsky-rc.com/product-category/transmitters/) (FrSky), utilisées en modélisme
* [OpenResty](http://openresty.org/en/), un framework web basé sur Nginx
* …

## Sommaire

Je vous propose une petite série d’articles, orientée vers les débutants ayant quelques bases en programmation. L'approche est volontairement minimaliste :

1. [Hello World]({{< ref "/lua/2-Hello_world.md" >}} "Premier programme")
1. [Les commentaires]({{< ref "/lua/3-Les_commentaires" >}} "Les commentaires en Lua")
1. [Les valeurs]({{< ref "/lua/4-Les_valeurs" >}} "Les valeurs en Lua")
1. [Les variables]({{< ref "/lua/5-Les_variables" >}} "Les variables en Lua")
1. [Les boucles]({{< ref "/lua/6-Les_boucles" >}} "Les boucles en Lua")
1. [Les conditions If/Else]({{< ref "/lua/7-Les_condition_if_else" >}} "Les conditions if/else en Lua")
1. [Break]({{< ref "/lua/8-L_instuction_break" >}} "L'instruction break en Lua")
1. [Les tables]({{< ref "/lua/9-Les_tables" >}} "Les tables en Lua")
1. [Les fonctions]({{< ref "/lua/10-Les_fonctions" >}} "Les fonctions en Lua")
1. [La portée des variables]({{< ref "/lua/11-La_porte_des_variables" >}} "La portée des variables en Lua")
1. [Fonction à nombre d’arguments variables]({{< ref "/lua/12-Fonction_a_nombre_arguments_variables" >}} "Fonctions à nombre d'arguments variables en Lua")
1. [Récupérer les arguments de la ligne de commande]({{< ref "/lua/13-Recuperer_argument_ligne_de_commandes" >}} "Récupérer les arguments de la ligne de commande en Lua")
1. [Les imports]({{< ref "/lua/14-Les_imports" >}} "Les imports en Lua")
1. [Créer ses propres bibliothèques]({{< ref "15-Creer_ses_propres_librairies" >}} "Créer ses propres bibliothèques en Lua")
1. [Les fermetures (closures)]({{< ref "/lua/16-Les_fermetures" >}} "Les fermetures en Lua")
1. [La récursivité]({{< ref "/lua/17-La_recursivite" >}} "La récursivité en Lua")
1. [Lire et écrire un fichier]({{< ref "/lua/18-Lire_et_ecrire_un_fichier" >}} "Lire et écrire un fichier en Lua")
1. [Les coroutines]({{< ref "/lua/19-Les_coroutines" >}} "Les coroutines en Lua")
1. [Remerciements]({{< ref "/lua/20-Remerciements" >}} "Remerciements")
