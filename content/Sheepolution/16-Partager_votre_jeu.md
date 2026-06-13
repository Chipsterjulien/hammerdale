---
title: "Partager votre jeu avec love2d"
date: 2019-12-12
draft: false
description: "Traduction du site sheepolution - Partager votre jeu avec love2d"
tags: ["lua", "tuto", "exemple", "löve", "love2d", "jeu", "partage"]
toc:
  enable: true
  auto: true
---

{{< admonition type=info title="info" >}}
Nous utilisons le code des chapitres précédents
{{< /admonition >}}

Vous avez fait un jeu et vous voulez le partager avec d'autres. Vous pouvez leur faire installer Löve sur leur machine mais ce n'est pas nécessaire.

Premièrement, nous avons besoin de changer le titre et l'icône. Pour cela, nous allons utiliser un fichier de configuration.

Créez un nouveau fichier appelé conf.lua et mettez-y le code suivant :

```lua
function love.conf(t)
    t.title = "Panda Shooter!"
    t.icon = "panda.png"
end
```

Sauvegardez le fichier.
Maintenant, quand vous lancez le jeu, vous voyez qu'il a un titre "Panda Shooter!" et que l'icône est un panda.

C'est à cela que sert le fichier de configuration. LÖVE charge conf.lua avant de charger le jeu et applique les configurations. Pour une liste complète des options, consultez le [wiki](https://love2d.org/wiki/Config_Files).

Maintenant que notre jeu a un titre et une icône corrects, rendons-le exécutable.

Premièrement, nous avons besoin de packager notre jeu dans un fichier zip. Allez dans le répertoire de votre jeu, sélectionnez tous les fichiers (et répertoires). Maintenant, faites un clic droit, sélectionnez "Envoyer vers" et cliquez sur "Dossier compressé". Le nom du fichier n'est pas important, mais nous avons besoin de changer l'extension en .love (au lieu de .zip par défaut) :

Remarque : cette partie vaut uniquement pour Windows. [Cliquez ici](https://www.love2d.org/wiki/Game_Distribution) pour obtenir des informations sur la création de votre jeu pour d'autres plateformes.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/compress.png" alt="Compresser avec un zip" title="Compresser avec un zip" caption="Compresser avec un zip" >}}
{{< /style >}}

## Si vous ne pouvez pas voir l'extension des fichiers

Appuyez sur les touches Windows et Pause/Attn. Dans le coin supérieur gauche de la nouvelle fenêtre, cliquez sur "Panneau de configuration". Ensuite, allez dans "Apparence et personnalisation".

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/control_panel.png" alt="Apparence et personnalisation sous Windows" title="Apparence et personnalisation sous Windows" caption="Apparence et personnalisation sous Windows" >}}
{{< /style >}}

Cliquez sur "Options de l'explorateur de fichiers" :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/personalization.png" alt="Personnalisation" title="Personnalisation" caption="Personnalisation" >}}
{{< /style >}}

Une nouvelle fenêtre s'ouvre. Cliquez sur l'onglet "Affichage". Dans les options avancées, assurez-vous que "Masquer les extensions des fichiers dont le type est connu" soit décochée.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/folder_options.png" alt="Onglet Affichage" title="Onglet Affichage" caption="Onglet Affichage" >}}
{{< /style >}}

Pour rendre votre jeu exécutable, téléchargez la version compressée (zippée) 32 ou 64 bits depuis le [site de LÖVE](https://love2d.org/). Mettez le fichier love.exe dans le même répertoire que votre jeu (.love).

Ouvrez une console et lancez la commande suivante :

```shell
copy /b love.exe+Mon_super_jeu.love Mon_super_jeu.exe
```

où Mon_super_jeu.love est le nom du jeu que vous avez compressé auparavant.
Et c'est tout !
Pour plus d'informations, je vous renvoie sur le [wiki](https://love2d.org/wiki/Game_Distribution_(Fran%C3%A7ais)#Cr.C3.A9er_un_ex.C3.A9cutable_Windows).

Maintenant, vous devez trouver un endroit pour partager votre jeu. Jetez un œil à [itch.io](https://itch.io/).

## Castle

[Castle](https://castle.games/) est un client qui vous permet de partager facilement vos jeux LÖVE. Essayez-le !

## Résumé

Avec conf.lua, vous pouvez configurer des éléments de votre jeu comme le titre et l'icône.

Sélectionnez tous les fichiers de votre jeu et mettez-les dans un fichier zip. Changez l'extension de .zip en .love. Téléchargez l'installateur de LÖVE en .zip et décompressez-le. Récupérez le fichier love.exe et placez-le dans le même répertoire que votre jeu. Lancez la commande `copy /b love.exe+Mon_super_jeu.love Mon_super_jeu.exe` pour obtenir un exécutable pour Windows. Vous pouvez également utiliser Castle, un client qui vous permet de partager facilement vos jeux LÖVE.
