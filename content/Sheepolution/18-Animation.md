---
title: "Animation avec love2d"
date: 2019-12-12
draft: false
description: "Traduction du site sheepolution - Animation avec love2d"
tags: ["lua", "tuto", "exemple", "löve", "love2d", "animation"]
toc:
  enable: true
  auto: true
---

## Images

Fabriquons une image animée.
Premièrement, vous aurez besoin de ces images :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump1.png" alt="" title="" caption="" >}}
{{< image src="/images/sheepolution/jump2.png" alt="" title="" caption="" >}}
{{< image src="/images/sheepolution/jump3.png" alt="" title="" caption="" >}}
{{< image src="/images/sheepolution/jump4.png" alt="" title="" caption="" >}}
{{< image src="/images/sheepolution/jump5.png" alt="" title="" caption="" >}}
{{< /style >}}

Chargez ces images et mettez-les dans une table.

```lua
function love.load()
  frames = {}
  table.insert(frames, love.graphics.newImage("jump1.png"))
  table.insert(frames, love.graphics.newImage("jump2.png"))
  table.insert(frames, love.graphics.newImage("jump3.png"))
  table.insert(frames, love.graphics.newImage("jump4.png"))
  table.insert(frames, love.graphics.newImage("jump5.png"))
end
```

Attendez, nous pouvons faire cela beaucoup plus efficacement.

```lua
function love.load()
  frames = {}

  for i=1,5 do
    table.insert(frames, love.graphics.newImage("jump" .. i .. ".png"))
  end
end
```

C'est mieux ! Nous devons maintenant créer une animation. Comment allons-nous faire cela ?

Une boucle for ?

Non. Une boucle for nous permettrait de dessiner toutes les images en même temps, mais nous voulons dessiner une image différente chaque seconde. Nous avons besoin d'une variable qui augmente de 1 chaque seconde. Et bien c'est facile !

```lua
function love.load()
  frames = {}

  for i=1,5 do
    table.insert(frames, love.graphics.newImage("jump" .. i .. ".png"))
  end

  --J'utilise un nom long pour éviter la confusion avec la variable nommée frames
  currentFrame = 1
end

function love.update(dt)
  currentFrame = currentFrame + dt
end
```

Maintenant, nous avons la variable currentFrame qui augmente de 1 chaque seconde. Utilisons cette variable pour dessiner les images.

```lua
function love.draw()
  love.graphics.draw(frames[currentFrame])
end
```

Si vous lancez le jeu, vous obtiendrez une erreur : bad argument #1 to 'draw' (Drawable expected, got nil)

C'est parce que notre variable currentFrame a des décimales. Après la première mise à jour, currentFrame est quelque chose comme 1.016, et bien que notre table ait quelque chose aux positions 1 et 2, il n'y a rien à la position 1.016.

Pour résoudre ce problème, nous arrondissons le nombre avec math.floor. Ainsi, 1.016 deviendra 1.

Exécutez le jeu et vous verrez que notre animation fonctionne, mais vous obtiendrez finalement une erreur. C'est parce que currentFrame est devenu supérieur (ou égal à) 6. Et nous n'avons que 5 images. Pour résoudre ce problème, nous réinitialisons currentFrame s'il est supérieur (ou égal à) 6. Et pendant que nous y sommes, accélérons notre animation.

```lua
function love.update(dt)
  currentFrame = currentFrame + 10 * dt
  if currentFrame >= 6 then
    currentFrame = 1
  end
end
```

Regardez-le sauter !

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump-1.gif" alt="Résultat des images du bonhomme qui saute" title="Résultat des images du bonhomme qui saute" caption="Résultat des images du bonhomme qui saute" >}}
{{< /style >}}

## Quads

Cela fonctionne donc, mais ce n'est pas très efficace. Avec de grandes animations, nous aurons besoin de beaucoup de fichiers images. Et si nous mettions toutes ces images dans une seule, puis dessinions une partie de l'image ? Nous pouvons le faire grâce aux quads.

Tout d'abord, téléchargez cette image :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump.png" alt="Image unique pour faire une animation via un quad" title="Image unique pour faire une animation via un quad" caption="Image unique pour faire une animation via un quad" >}}
{{< /style >}}

Nous allons refaire la fonction love.load (vous pouvez garder love.update et love.draw tels quels) :

```lua
function love.load()
  image = love.graphics.newImage("jump.png")
end
```

Imaginez les quads comme un rectangle que nous découpons de notre image. Nous disons au jeu « Nous voulons cette partie de l'image ». Nous allons faire un quad de la première image. Vous pouvez créer un quad avec love.graphics.newQuad (wiki).

Les premiers arguments sont la position x et y de notre quad. Puisque nous voulons la première image, nous prenons le coin supérieur gauche de notre image, donc 0,0.

```lua
function love.load()
  image = love.graphics.newImage("jump.png")
  frames = {}
  table.insert(frames, love.graphics.newQuad(0, 0))
end
```

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/quad_position.png" alt="Explication d'un quad" title="Explication d'un quad" caption="Explication d'un quad" >}}
{{< /style >}}

Les 2 arguments suivants sont la largeur et la hauteur de notre quad. La largeur d'un cadre dans notre image est 117 et la hauteur est 233. Les 2 derniers arguments sont la largeur et la hauteur de l'image complète. Nous pouvons les obtenir avec image:getWidth() et image:getHeight().

```lua
function love.load()
  image = love.graphics.newImage("jump.png")
  frames = {}
  local frame_width = 117
  local frame_height = 233
  table.insert(frames, love.graphics.newQuad(0, 0, frame_width, frame_height, image:getWidth(), image:getHeight()))

  currentFrame = 1
end
```

Maintenant, testons notre quad en le dessinant. Vous dessinez un quad en le passant comme deuxième argument dans love.graphics.draw :

```lua
function love.draw()
  love.graphics.draw(image, frames[1], 100, 100)
end
```

Comme vous pouvez le voir, il dessine notre première image. Génial, faisons maintenant le deuxième quad.

Pour dessiner la deuxième image, il suffit de déplacer le rectangle vers la droite. Puisque chaque image a une largeur de 117, tout ce que nous devons faire est de déplacer notre x vers la droite de 117.

```lua
function love.load()
  image = love.graphics.newImage("jump.png")
  frames = {}
  local frame_width = 117
  local frame_height = 233
  table.insert(frames, love.graphics.newQuad(0, 0, frame_width, frame_height, image:getWidth(), image:getHeight()))
  table.insert(frames, love.graphics.newQuad(frame_width, 0, frame_width, frame_height, image:getWidth(), image:getHeight()))
end
```

Nous pouvons faire de même pour le 3e quad.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump_help-1.png" alt="Représentation du découpage pour être utilisé via un quad" title="Représentation du découpage pour être utilisé via un quad" caption="Représentation du découpage pour être utilisé via un quad" >}}
{{< /style >}}

Attendez, répétons-nous la même action ? N'avons-nous pas quelque chose pour ça ?
Les boucles for !  
De plus, nous pouvons éviter d'appeler :getWidth et :getHeight plusieurs fois en stockant les valeurs dans des variables.

```lua
function love.load()
  image = love.graphics.newImage("jump.png")
  local width = image:getWidth()
  local height = image:getHeight() 

  frames = {}

  local frame_width = 117
  local frame_height = 233

  for i=0,4 do
    table.insert(frames, love.graphics.newQuad(i * frame_width, 0, frame_width, frame_height, width, height))
  end

  currentFrame = 1
end
```

Remarquez comment nous commençons notre boucle for à 0 et la terminons à 4, au lieu de 1 à 5. En effet, notre premier quad est en position 0 et $0\times 117=0$.

Il ne reste plus qu'à utiliser currentFrame pour le quad que nous voulons dessiner.

```lua
function love.draw()
  love.graphics.draw(image, frames[math.floor(currentFrame)], 100, 100)
end
```

## Images sur plusieurs rangées

Nous pouvons donc maintenant transformer une rangée d'images en animation, mais que faire si elle s'étale sur plusieurs rangées ?

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump_2.png" alt="Images sur plusieurs rangées" title="Images sur plusieurs rangées" caption="Images sur plusieurs rangées" >}}
{{< /style >}}

Facile, il suffit de répéter la même chose avec une valeur y différente.

```lua
function love.load()
  image = love.graphics.newImage("jump_2.png")
  local width = image:getWidth()
  local height = image:getHeight() 

  frames = {}

  local frame_width = 117
  local frame_height = 233

  for i=0,2 do
    table.insert(frames, love.graphics.newQuad(i * frame_width, 0, frame_width, frame_height, width, height))
  end

  for i=0,1 do
    table.insert(frames, love.graphics.newQuad(i * frame_width, frame_height, frame_width, frame_height, width, height))
  end

  currentFrame = 1
end
```

Mais attendez, on se répète !  
Et que faisons-nous quand nous voyons de la répétition ?  
Nous utilisons une boucle for.

Exactement !  
Nous allons cependant devoir faire quelques changements.

```lua
function love.load()
  image = love.graphics.newImage("jump_2.png")
  local width = image:getWidth()
  local height = image:getHeight() 

  frames = {}

  local frame_width = 117
  local frame_height = 233

  for i=0,1 do
    --J'ai changé i en j dans la boucle for interne
    for j=0,2 do
      --Ce qui signifie que vous devez également le changer ici
      table.insert(frames, love.graphics.newQuad(j * frame_width, i * frame_height, frame_width, frame_height, width, height))
    end
  end

  currentFrame = 1
end
```

Ainsi, dans la première itération de la boucle for externe, i est égal à 0, et j est égal à 0, puis 1, puis 2. Dans la deuxième itération, i est égal à 1, et j est à nouveau égal à 0, puis 1, puis 2.

Vous remarquerez peut-être que nous avons un quad vide supplémentaire. Ce n'est pas vraiment un gros problème puisque nous ne dessinons que les 5 premiers quads, mais nous pouvons faire quelque chose comme ceci pour l'éviter :

```lua
maxFrames = 5
for i=0,1 do
  for j=0,2 do
    table.insert(frames, love.graphics.newQuad(j * frame_width, i * frame_height, frame_width, frame_height, width, height))
    if #frames == maxFrames then
      break
    end 
  end
  print("I don't break!")
end
```

Avec break, nous pouvons mettre fin à une boucle for. Cela empêchera d'ajouter ce dernier quad.

Notez comment « Je ne casse pas ! » est imprimé. En effet, break ne termine que la boucle dans laquelle vous l'utilisez ; la boucle externe continue toujours. Cela pourrait être corrigé en ajoutant la même instruction if dans notre boucle externe, mais dans notre cas, cela n'a pas d'importance car la boucle à ce stade est déjà à sa dernière itération.

## Bleeding

Lors de la rotation et/ou de la mise à l'échelle d'une image lors de l'utilisation de quads, un effet peut apparaître appelé bleeding (saignement). Ce qui se passe, c'est qu'une partie de l'image à l'extérieur du quad est dessinée.

Donc, si c'était notre feuille de sprites :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/rectangles1-1.png" alt="Images permettant d'expliquer ce qu'est le bleeding" title="Images permettant d'expliquer ce qu'est le bleeding" caption="Images permettant d'expliquer ce qu'est le bleeding" >}}
{{< /style >}}

Notre première image pourrait être dessinée comme ceci :

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/bleeding.png" alt="Images représentant ce qu'est le bleeding" title="Images représentant ce qu'est le bleeding" caption="Images représentant ce qu'est le bleeding" >}}
{{< /style >}}

C'est un peu technique de comprendre pourquoi cela se produit, mais le fait est que cela arrive. Heureusement, nous pouvons résoudre ce problème en ajoutant une bordure de 1 pixel autour de notre image, soit de la même couleur que la bordure actuelle, soit avec transparence.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/bleeding_fix.png" alt="Image avec une bordure pour supprimer le bleeding" title="Image avec une bordure pour supprimer le bleeding" caption="Image avec une bordure pour supprimer le bleeding" >}}
{{< /style >}}

Du coup, nous n'incluons pas cette bordure à l'intérieur du quad.

J'ai ajouté une bordure à notre personnage de saut. Au lieu de la rendre transparente, je l'ai colorée en violet pour que nous puissions voir si nous dessinons accidentellement une partie de la bordure.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/jump_3.png" alt="Image de notre bonhomme qui saute avec une bordure" title="Image de notre bonhomme qui saute avec une bordure" caption="Image de notre bonhomme qui saute avec une bordure" >}}
{{< /style >}}

Faisons cela étape par étape.

Tout d'abord, nous ne voulons pas que le premier pixel soit dessiné, donc notre quad commence à 1 (au lieu de 0).

```lua
newQuad(1, 1, frame_width, frame_height, width, height)
```

D'accord, cela fonctionne pour la première image, mais quelle partie de l'image suivante voulons-nous dessiner ? Ajoutons simplement la largeur/hauteur du cadre ?

```lua
newQuad(1 + j * frame_width, 1 + i * frame_height, frame_width, frame_height, width, height)
```

Presque. Il nous manque quelque chose.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/almost.png" alt="Image représentant le petit problème qu'on a avec le code ci-dessus" title="Image représentant le petit problème qu'on a avec le code ci-dessus" caption="Image représentant le petit problème qu'on a avec le code ci-dessus" >}}
{{< /style >}}

La ligne bleue est notre quad. Comme vous pouvez le voir, le quad est à 2 pixels à gauche de l'endroit où il est censé se trouver. Ajoutons donc 2 à chaque déplacement pour chaque itération.

```lua
newQuad(1 + j * (frame_width + 2), 1 + i * (frame_height + 2), frame_width, frame_height, width, height)
```

Et maintenant, nos quads sont dans la bonne position. Voici une image montrant comment nous positionnons le quad. Nous ajoutons 1, puis ajoutons frame_width + 2, multiplié par i. De cette façon, nous positionnons correctement le quad pour chaque image.

{{< style "text-align:center;" >}}
{{< image src="/images/sheepolution/whatisgoingon.png" alt="Image pour représenter ce que l'on a exactement" title="Image pour représenter ce que l'on a exactement" caption="Image pour représenter ce que l'on a exactement" >}}
{{< /style >}}

## Résumé

Avec les quads, nous pouvons dessiner une partie d'une image. Nous pouvons les utiliser pour transformer une feuille de sprites en une animation. En cas de plusieurs lignes, nous pouvons utiliser une boucle for à l'intérieur d'une boucle for pour couvrir la feuille entière. Nous pouvons utiliser break pour terminer une boucle. Nous ajoutons une bordure de 1 pixel à nos sprites pour éviter l'effet de bleeding (saignement).
