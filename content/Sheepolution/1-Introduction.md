---
title: "Introduction de love2d"
date: 2019-12-12
draft: false
description: "Traduction du site Sheepolution - Introduction"
tags: ["lua", "tuto", "exemple", "löve", "love2d", "Introduction"]
toc:
  enable: true
  auto: true
---

{{< admonition type=info title="Info" >}}
Êtes-vous tellement excité à l'idée d'apprendre à créer des jeux que vous souhaitez  
sauter mon introduction ennuyeuse ?  
Je comprends, allez-y, faites-le si vous le voulez. Bonne chance !
{{< /admonition >}}

Bienvenue sur **« Comment utiliser LÖVE »**, le tutoriel qui va vous apprendre à programmer des jeux avec LÖVE (alias love2d).  
C’est un tutoriel rédigé par mes soins. C’est exactement ce que j’aurais aimé avoir lorsque j’ai commencé la programmation.

Dans ce tutoriel, nous allons utiliser **LÖVE**. Pourquoi ? Parce que cette bibliothèque est idéale pour débuter, tout en étant suffisamment puissante pour réaliser des projets complexes. Cela en fait un excellent outil aussi bien pour les débutants que pour les utilisateurs avancés.  
Il existe même une [liste des jeux sur Steam créés avec LÖVE](https://store.steampowered.com/curator/32659238-L%C3%96VE-Games/).

Contrairement à [Game Maker](https://www.yoyogames.com/gamemaker) ou [Unity](https://unity.com/fr), [LÖVE](https://love2d.org/) est un **framework**, et non un moteur de jeu. Vous ferez tout avec du code. Il n’y a pas d’éditeur de niveau intégré ni d’interface graphique.  
L’avantage ? Vous comprendrez exactement ce que vous faites et comment cela fonctionne, car vous l’aurez codé vous-même. Ce savoir est ensuite **facilement transférable** à d’autres moteurs ou frameworks. Pourquoi ? Parce que, bien que chaque moteur fonctionne différemment, la logique du code reste universelle.

Ce tutoriel s’adresse à des personnes **sans aucune expérience en programmation**.  
Si vous avez déjà des notions, je vous recommande tout de même de lire le résumé de chaque chapitre. Si quelque chose vous semble obscur, alors plongez dans le chapitre complet.

Si vous débutez totalement, j’espère que ce tutoriel répondra à vos attentes.  
Vous aurez probablement envie de créer un jeu immédiatement, mais je vous demande un peu de patience. La programmation implique de nombreux concepts qu’il faut assimiler avant de se lancer. Il se peut que certaines notions vous échappent au début. C’est normal ! Si vous ne comprenez pas tout, posez des questions (voir ci-dessous), continuez à lire, même si vous avez l’impression de faire semblant. Peut-être qu’au **chapitre 12**, vous comprendrez enfin ce que signifiait un passage du **chapitre 8**.

**Ne vous découragez pas** si tout n’est pas clair dès le départ. Prenez votre temps.

Je vous encourage également à **« sauter en avant »** quand vous en avez envie.  
C’est-à-dire à essayer des choses que ce tutoriel ne vous a pas encore enseignées.  
Jouez avec ce que vous avez appris, explorez ce que vous souhaitez découvrir.  
Lire des tonnes de choses sur la peinture ne suffit pas : il faut peindre. Il en va de même pour la programmation.

Certains chapitres s’appuieront sur du code vu précédemment. Ce sera indiqué en début de chapitre.

Si vous avez des **questions**, des **suggestions d’amélioration** ou autre chose à dire, n’hésitez pas à laisser un commentaire : je ferai de mon mieux pour vous répondre rapidement.  
Vous pouvez aussi demander de l’aide sur le serveur [LÖVE Discord](https://discord.com/invite/MHtXaxQ).

# Sommaire

Il s’agit d’un tutoriel de programmation qui utilise **LÖVE**, car il est particulièrement adapté aux débutants.

## Qu’apprendras-tu ?

Voici quelques gifs pour vous donner un aperçu de ce que vous apprendrez tout au long de ce tutoriel :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/demo.gif" alt="démo de jeu" title="Un gif animé présentant ce que l'on peut faire avec love2d" caption="Petit jeu de tir" >}}
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/following_circle_distance.gif" alt="démo de jeu" title="Un gif animé présentant ce que l'on peut faire avec love2d" caption="Suivi de la souris" >}}
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump_help.png" alt="préparation animation saut" title="Préparation de l'animation de saut" >}}
{{< image src="/images/sheepolution/jump.gif" alt="animation saut" title="Animation de saut" >}}

*Animation créée à partir des images précédentes*
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/tile-move-2.gif" alt="déplacement sur tuiles" title="Déplacement sur tuiles" >}}
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/splitscreen.gif" alt="écran partagé" title="Écran partagé" caption="Écran partagé" >}}
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/box_wall_good.gif" alt="collision boîte et mur" title="Collision entre boîte et mur" >}}
{{< /style >}}

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jumping.gif" alt="saut simple" title="Saut simple" >}}
{{< /style >}}
