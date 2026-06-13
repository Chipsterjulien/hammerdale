---
title: "ArchLinux abandonne le ARMv6 et antérieur"
date: 2022-01-15
draft: false
description: "ArchLinux abandonne l'architecture ARMv6 et antérieur"
tags: ["archlinux", "raspberry"]
toc:
  enable: false
  auto: true
---

En décembre 2021, les personnes qui s'occupent de l'architecture ARM ont décidé d'abandonner la v6 et antérieur à partir de février 2022.  
De part cette action, tous les possesseurs de raspberry pi 1, 2, 0, 0W et 0WH qui utilisaient cette distribution sont obligés de migrer !  
D'après le site officiel d'ArchLinux, il semblerait que le nombre d'utilisateurs soit inférieur à 5%. Pour tout dire, j'ai beaucoup de mal à y croire et la pilule à du mal à passer.
Le RPi 0 version W ou non cumule des avantages non négligeables :
- Tarif très agressif (< 10€ sans carte SD et sans alimentation mais c'est aussi vrai pour le RPi 3 et 4)
- Très basse consommation (~2W)
- 500 Mo de RAM (~380 Mo si on utilise la caméra de la Fondation RPi)
- CPU à 1 GHz
- 40 bornes GPIO
- Possibilité de lui mettre une caméra
- Petite taille
- Wifi et Bluetooth pour la version W et WH
- Possibilité de lui adjoindre une prise réseau RJ45
- …

Je sais bien que le RPi 0 2W vient de sortir et qu'il est l'équivalent d'un RPi 3 sauf qu'il y a un problème de taille !  
À cause de la crise sanitaire, ces derniers sont en rupture de stock pour au moins … 1 an en espérant que la production revienne à la normale ce qui est loin d'être gagné.  
Pour les RPi 4, c'est à dire les plus puissants à ce jour, le mal est certainement pire.

On ne va pas se mentir, pour commencer un projet, le RPi 0 est la machine idéale. Pourquoi donc abandonner l'ARMv6 ? Il aurait fallu que les gens fassent des mises à jour
au moins toutes les semaines pour que les statistiques soient différentes ???

C'est donc un véritable coup dur pour moi qui ai monté, avec des amis, la partie francophone de ArchLinux. Être obligé de migrer vers autre chose ne m'enchante pas.  
Quelle stupidité et quel gachi car dans les divers endroits où je travaille, je ne vois que des RPi 0 à tour de bras !

Quand je fais les comptes de tout ce que j'ai pu voir passer sous ArchLinux, cela fait beaucoup de bourdes :
- Refus des dev principaux de reconnaître la nouvelle communauté francophone dans les années 2006
- Critiques nombreuses et refus de reconnaître le wrapper **yaourt** comme une surcouche très intéressante à pacman. Comble de l'ironie, 10 ans après, certaines choses ne sont toujours pas implémentées dans pacman
- Migration du SysVinit qui a fait la réputation d'ArchLinux vers le pathétique systemd
- Suppression de l'archi ARMv5 et ARMv6