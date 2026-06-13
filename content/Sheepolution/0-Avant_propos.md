---
title: "Löve par l'exemple"
date: 2019-12-12
draft: false
description: "Traduction du site Sheepolution"
tags: ["lua", "tuto", "exemple", "traduction", "löve", "love2d", "jeu", "jeux"]
toc:
  enable: true
  auto: true
---

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/logo-banner.png" alt="Bannière how to löve" title="How to löve" >}}
{{< /style >}}

## Traduction du site Sheepolution

Je me lance dans la traduction des nouveaux tutoriels de [Sheepolution](https://sheepolution.com/learn/book/contents).  
Pourquoi traduire du Lua et non du Go ? La réponse est simple : il existe de nombreuses bibliothèques 2D en Go, mais aucune n’est finalisée ni réellement exploitable à l’heure où j’écris ces lignes. Cela s’explique par la jeunesse de l’écosystème. Autant se faire la main sur une base solide, bien documentée.

### Pourquoi "nouveaux" tutoriels ?

Je les avais déjà traduits auparavant, mais lors de ma dernière visite, j’ai constaté qu’ils avaient tous été refaits.

Ensuite, je cherchais :

- une bibliothèque libre — exit [Unity3D](https://unity.com/fr), [Unreal Engine](https://www.unrealengine.com/), etc.
- une bibliothèque portable (Linux, Windows, et pourquoi pas Android ou davantage)
- et surtout, hors de question de tout coder en C/C++/Java : je n’ai plus le temps ni l’envie

Après plusieurs jours de recherches, mon choix s’est réduit à Python ([pygame](https://www.pygame.org/news)) et Lua ([Löve](https://love2d.org/) entre autres).  
Ne connaissant que très peu Lua, et désireux d’élargir mes compétences, je me lance donc dans l’aventure avec Lua et Löve (aussi appelé love2d).

Ce qui m’a également freiné avec pygame, c’est son aspect très bas niveau, nécessitant beaucoup de lignes de code pour peu de résultats. Attention, Löve n’est pas non plus magique : il faudra aussi écrire du code, mais le gain en expressivité et en structure vaut l’effort.

Les quatre premiers articles sont des tutoriels sur le langage Lua, orientés conception de jeux. J’ai déjà abordé le sujet avec [Lua par l’exemple]({{< ref "/lua/1-Lua_par_l_exemple" >}} "lua par l'exemple").

À noter que sur le site de Sheepolution, ces tutoriels existent également au format vidéo.

Avant d’entrer dans le vif du sujet, je précise que j’ajouterai, au besoin, des remarques personnelles pour améliorer la compréhension des articles.

C’est parti !

## Sommaire

1. [Introduction]({{< ref "/Sheepolution/1-Introduction" >}} "Introduction à love2d")  
2. [Installation]({{< ref "/Sheepolution/2-Installation" >}} "Installation de love2d")  
3. [Variables]({{< ref "/Sheepolution/3-Variables" >}} "Les variables en love2d")  
4. [Fonctions]({{< ref "/Sheepolution/4-Fonctions" >}} "Les fonctions en love2d")  
5. [LÖVE]({{< ref "/Sheepolution/5-Love" >}} "Les débuts avec love2d")  
6. [Déplacer un rectangle]({{< ref "/Sheepolution/6-Deplacer_rectangle" >}} "Déplacer un rectangle avec love2d")  
7. [La condition if]({{< ref "/Sheepolution/7-La_condition_if" >}} "La condition if avec love2d")  
8. [Les tables et les boucles for]({{< ref "/Sheepolution/8-Les_tables_el_les_boucles_for" >}} "Les tables et les boucles for avec love2d")  
9. [Les objets]({{< ref "/Sheepolution/9-Les_objets" >}} "Les objets avec love2d")  
10. [Fichiers multiples et portée des variables]({{< ref "/Sheepolution/10-Fichiers_multiples_portee_variables" >}} "Fichiers multiples et portée des variables avec love2d")  
11. [Les bibliothèques]({{< ref "/Sheepolution/11-Les_librairies" >}} "Les bibliothèques avec love2d")  
12. [Les classes]({{< ref "/Sheepolution/12-Les_classes" >}} "Les classes avec love2d")  
13. [Les images]({{< ref "/Sheepolution/13-Les_images" >}} "Les images avec love2d")  
14. [Les collisions]({{< ref "/Sheepolution/14-Les_collisions" >}} "Les collisions avec love2d")  
15. [Jeu : tirer sur un ennemi]({{< ref "/Sheepolution/15-Jeux-Tirer_sur_enemis" >}} "Jeu - tirer sur les ennemis avec love2d")  
16. [Partager votre jeu]({{< ref "/Sheepolution/16-Partager_votre_jeu" >}} "Partager votre jeu avec love2d")  
17. [Angles et distances]({{< ref "/Sheepolution/17-Angles_et_distances" >}} "Les angles et les distances avec love2d")  
18. [Animation]({{< ref "/Sheepolution/18-Animation" >}} "Animation avec love2d")  
19. [Les tuiles]({{< ref "/Sheepolution/19-Les_tuiles" >}} "Les tuiles avec love2d")  
20. [L’audio]({{< ref "/Sheepolution/20-Audio" >}} "L’audio avec love2d")  
21. [Le debugging]({{< ref "/Sheepolution/21-Debugging" >}} "Le debugging avec love2d")  
22. [Sauvegarde et chargement]({{< ref "/Sheepolution/22-Sauvegarde_et_chargement" >}} "Sauvegarde et chargement avec love2d")  
23. [Les caméras et les cadres]({{< ref "/Sheepolution/23-Cameras_et_cadres" >}} "Les caméras et les cadres avec love2d")  
24. [Résolution des collisions]({{< ref "/Sheepolution/24-Resolution_des_collisions" >}} "Résolution des collisions avec love2d")  
25. [Jeu de plateforme]({{< ref "/Sheepolution/25-Jeu_de_plateforme" >}} "Jeu de plateforme avec love2d")
