---
title: "Décortiquer Pong"
date: 2021-06-24
draft: true
description: "Je décortique le jeu pong"
tags: ["love2d", "löve", "tuto", "débutant", "décortiquer", "jeu", "Pong"]
toc:
  enable: true
  auto: true
---

## Pong

Je ne vais pas vous faire tout un discours sur ce qu'est le jeu [pong](https://fr.wikipedia.org/wiki/Pong). Je vous laisse cliquer sur le lien si vous
ne connaissez pas.

Nous allons plutôt le construire pas à pas question que vous compreniez ma démarche
de construction. Attention, je vous présente **MA** solution. Il y en a d'autres et surtout, je ne prétends pas que ça soit la meilleure.

Je pars du principe que vous avez un environnement de travail fonctionnel. Si ce n'est pas le cas, je vous renvoie au [tuto de démarrage de love2d]({{< ref "/Sheepolution/2-Installation.md" >}})

### Pong 0, le démarrage

La première chose à faire est d'initialiser love2d. Il faut créer un fichier **main.lua** et nous allons y mettre le code suivant:
```lua
-- Initialisation des variables pour définir la taille de la fenêtre
WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

function love.load()
  -- On définit le titre de la fenêtre
  love.window.setTitle( 'Pong' )
  -- On définit la taille de la fenêtre
  love.window.setMode( WINDOW_WIDTH, WINDOW_HEIGHT )
end

function love.update( dt )
end

function love.draw()
end

function love.keypressed( key )
  -- Si on appuie sur la touche "échappe" / "escape"
  if key == 'escape' then
    -- On quitte love2d
    love.event.quit()
  end
end
```

\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong0.webp" alt="Image représentant ce que l'on doit obtenir pour un premier pong0" title="Image représentant ce que l'on doit obtenir pour un premier pong0" caption="Image représentant ce que l'on doit obtenir pour un premier pong0" >}}
{{< /style >}}

### Pong 1, Gérer la fenêtre

Dans le code précédent, nous avons défini une fenêtre fixe qui n'est pas forcément adaptée à notre écran. Vous allez sans doute vouloir la redimensionner et c'est là que les ennuis
peuvent commencer. Pourquoi me direz-vous ? Tout simplement parce que les dimensions vont changer et elles ne seront peut-être plus adaptée à ce que vous avez créé.
Pour finir d'enfoncer le clou, vous souhaiterez certainement que votre jeu tourne chez d'autres personnes qui auront une configuration différente. Que faire ?

Si nous nous lançons-nous dans l'écriture d'une fonction qui gère tout ça, notre code sera obèse avant d'être utile ! \
À notre niveau:
- Soit on laisse tomber
- Soit on cherche quelqu'un qui a déjà fait le boulot

On va partir sur la 2<sup>ème</sup> option et prendre la lib [push.lua](https://raw.githubusercontent.com/Ulydev/push/master/push.lua). Pour savoir comment l'utiliser,
la documentation se trouve [ici](https://github.com/Ulydev/push).
Je vais vous mâcher le travail et l'insérer dans le code:

```lua
local push = require( 'push' )

-- Dimensions de la fenêtre
WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

-- Dimensions du jeu
VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

function love.load()
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )
end

function love.update( dt )
end

function love.draw()
  push:start()

  -- Le code qui dessinera les objets

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

L'ajout de cette librairie vous permet que quelque soit la taille de la fenêtre de jeu, ce que vous aurez conçu sera automatiquement redimensionné en 432x243.

Voilà le résultat:
\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong0.webp" alt="Image représentant ce que l'on doit obtenir pour pong1" title="Image représentant ce que l'on doit obtenir pour pong1" caption="Image représentant ce que l'on doit obtenir pour pong1" >}}
{{< /style >}}

Il n'y a, en théorie, aucune différence avec la version d'avant. Passons à la suite pour dessiner des éléments

### Pong 2, dessiner les éléments

Nous allons dessiner uniquement du texte ce qui nous permettra de nous poser des questions auxquelles il faudra répondre pour avancer dans notre jeu

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

function love.load()
  love.window.setTitle( 'Pong' )
  push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT)
end

function love.update( dt )
end

function love.draw()
  push:start()

  -- On affiche le texte "Pong" à 0 pixel du bord gauche et à 50 pixel du haut
  -- printf prend la longueur max qu'il peut utiliser pour écrire la chaine avant de
  -- faire un retour à la ligne et on lui indique de centrer notre texte
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong2.webp" alt="Image représentant ce que l'on doit obtenir pour pong2" title="Image représentant ce que l'on doit obtenir pour pong2" caption="Image représentant ce que l'on doit obtenir pour pong2" >}}
{{< /style >}}

Mais, c'est affreux !!! \
Pourquoi le texte est-il aussi moche ???

La raison est simple. Par défaut, love2d fait automatiquement un traitement [bilinéaire](https://fr.wikipedia.org/wiki/Filtrage_anisotrope) alors que nous voulons un jeu type
pixelart. On est loin des jolis pixelart mais nous souhaitons travailler avec le mode "point". Il faut indiquer à love2d de ne surtout pas appliquer le filtrage bilinéaire. \
Si nous n'allons pas plus loin, la différence ne sera pas flagrante car la taille du texte par défaut est de 1 pixel. Pour ce faire il faut appliquer une
[font](/fonts/jeux/pong_font.ttf) comme ceci:

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

function love.load()
  -- Désactivation du mode bilinéaire au profit du mode point
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  -- Déclaration de la font avec une taille
  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  -- On définit cette police par défaut
  love.graphics.setFont( smallFont )
end

function love.update( dt )
end

function love.draw()
  push:start()
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong2bis.webp" alt="Image de ce que l'on est sensé obtenir en ajoutant la suppression du mode bilinéaire et en mettant une police par défaut" title="Image de ce que l'on est sensé obtenir en ajoutant la suppression du mode bilinéaire et en mettant une police par défaut" caption="Image de ce que l'on est sensé obtenir en ajoutant la suppression du mode bilinéaire et en mettant une police par défaut" >}}
{{< /style >}}

Enfin !

### Pong 3

Dans cette partie, nous allons dessiner une raquette et comme la fois précédente, ceci
va amener son lot de question

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

function love.load()
  -- Désactivation du mode bilinéaire au profit du mode point
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  -- Déclaration de la font avec une taille
  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  -- On définit cette police par défaut
  love.graphics.setFont( smallFont )
end

function love.update( dt )
end

function love.draw()
  push:start()
  -- On dessine un rectangle à la position 10 et 30. Ensuite, notre rectangle aura
  -- les dimensions 5x20
  love.graphics.rectangle( 'fill', 10, 30, 5, 20 )
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong3.webp" alt="Image représentant une première raquette" title="Image représentant une première raquette" caption="Image représentant une première raquette" >}}
{{< /style >}}

C'est super … mais notre raquette est incapable de bouger !\
On pourrait définir des variables de positionnement pour chaque raquette. Pour un jeu aussi
petit, ça ne poserait aucun problème sauf qu'il faut penser à plus long terme.\
Nous allons utiliser la POO (programmation orientée objet) … sauf que lua ne gère pas ce type
programmation. Grâce à la grande souplesse de ce langage, il va être possible de l'utiliser.

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  -- Création du joueur 1
  player1 = {}
  player1.x = 10
  player1.y = 30
  player1.width = 5
  player1.height = 20
end

function love.update( dt )
end

function love.draw()
  push:start()
  -- Modification des informations pour dessiner la raquette
  love.graphics.rectangle( 'fill', player1.x, player1.y, player1.width, player1.height )
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

Si vous exécutez le code précédent, vous ne verrez aucune différence. Dites-vous simplement que nous améliorons notre code petit à petit pour la prochaine étape à savoir déplacer la
raquette.

### Pong 4

Dans cette partie nous allons donner du mouvement à notre raquette et comme les parties précédentes, cela amènera son lot de problèmes

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

-- Définition de la vitesse des raquettes
PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = {}
  player1.x = 10
  player1.y = 30
  player1.width = 5
  player1.height = 20
end

function love.update( dt )
  -- Si la touche a est enfoncée
  if love.keyboard.isDown( 'a' ) then
    -- On se déplace vers le haut de l'écran
    player1.y = player1.y - PADDLE_SPEED * dt
  end
  -- Si la touche q est enfoncée
  if love.keyboard.isDown( 'q' ) then
    -- On se déplace vers le bas de l'écran
    player1.y = player1.y + PADDLE_SPEED * dt
  end
end

function love.draw()
  push:start()
  love.graphics.rectangle( 'fill' , player1.x, player1.y, player1.width, player1.height )
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong4.webp" alt="Image représentant la raquette en mouvement" title="Image représentant la raquette en mouvement" caption="Image représentant la raquette en mouvement" >}}
{{< /style >}}

Notre raquette bouge ! \
Les problèmes maintenant :
- Si nous maintenons la touche *a* tout le temps enfoncée, nous sortons de l'écran par le haut
- Si nous maintenons la touche *q* tout le temps enfoncée, nous sortons de l'écran par le bas

Pour solutionner ces 2 problèmes, il va falloir détecter quand la raquette sort de l'écran. Vous allez voir, c'est facile

#### Version basique
Il faut que nous détections quand la raquette sort de l'écran par le haut. Rien de plus simple, il suffit de regarder quand player1.y est inférieur à 0. Quand cela arrive, on
repositionne la raquette à 0.

Pour la partie basse maintenant. Il suffit de faire la même chose à 1 détail prêt : il faut prendre en compte la hauteur notre raquette.

{{< style "text-align:center;" >}}
{{< image src="/images/jeux/lovecoordsystem.webp" alt="Image représantant la référence quand love2d dessine un objet" title="Image représantant la référence quand love2d dessine un objet" caption="Image représantant la référence quand love2d dessine un objet" >}}
{{< /style >}}

Comme vous pouvez le voir sur le schéma ci-dessus, que ça soit une image, un rectangle, un cercle … love2d commence toujours par dessiner notre objet  par le point en haut à gauche.
C'est la référence. \
En prenant en compte ces 2 éléments, voici le code que l'on doit obtenir :

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = {}
  player1.x = 10
  player1.y = 30
  player1.width = 5
  player1.height = 20
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.y = player1.y - PADDLE_SPEED * dt
  end
  if love.keyboard.isDown( 'q' ) then
    player1.y = player1.y + PADDLE_SPEED * dt
  end

  -- Si la position de la raquette est inférieur à 0
  if player1.y < 0 then
    -- On replace la raquette à 0
    player1.y = 0
  -- Sinon si la position de la raquette est supérieur à la hauteur de la fenêtre - la
  -- taille de la raquette
  elseif player1.y > VIRTUAL_HEIGHT - player1.height then
    -- On replace la raquette à la hauteur de la fenêtre - la taille de la raquette
    player1.y = VIRTUAL_HEIGHT - player1.height
  end
end

function love.draw()
  push:start()
  love.graphics.rectangle( 'fill', player1.x, player1.y, player1.width, player1.height )
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

Ça fonctionne comme prévu !

#### Version améliorée

Il est possible d'améliorer le code précédent. Attention, quand je dis "améliorer", c'est simplement une amélioration de syntaxe du code, rien de plus.
Cette étape n'est pas obligatoire mais elle est bonne à connaître.

Pourquoi n'est-elle pas obligatoire ? \
La raison est simple. Tant que le jeu n'est pas terminé, il est préférable de ne pas chercher à l'optimiser. L'optimisation a de fortes chances de rendre votre code difficile à lire
pour un gain de performance souvent discutable. \
Avec l'expérience, vous saurez quand il est nécessaire de les faire.

Ici, au lieu de faire de la détection avec un "*if elseif end*", nous allons utiliser *math.min* et *math.max*. Je vous donne le code et je vous explique ensuite

```lua
local push = require( 'push' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = {}
  player1.x = 10
  player1.y = 30
  player1.width = 5
  player1.height = 20
end

function love.update(dt)
  if love.keyboard.isDown( 'a' ) then
    -- affectation de la nouvelle position de la plus grande des 2 valeurs entre 0 et un
    -- calcul
    player1.y = math.max( 0, player1.y - PADDLE_SPEED * dt)
  end
  if love.keyboard.isDown( 'q' ) then
    -- affectation de la nouvelle position de la plus petite des 2 valeurs entre un calcul
    -- et la taille max de l'écran - la hauteur de la raquette
    player1.y = math.min( player1.y + PADDLE_SPEED * dt, VIRTUAL_HEIGHT - player1.height )
  end
end

function love.draw()
  push:start()
  love.graphics.rectangle( 'fill', player1.x, player1.y, player1.width, player1.height )
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

Si vous exécutez le code, vous verrez qu'il fonctionne de la même manière tout en étant légèrement plus court. \
Dans l'ancien code ne faisions 2 choses :

1. Modification de la variable lorsque nous appuyions sur une touche
2. Détection pour éviter que la raquette ne sorte de l'écran

Maintenant, nous faisons ces 2 étapes 1 seule fois. Comment ? \
Nous passons 2 paramètres à la méthode math.max :

- 0 qui est la valeur de player1.y à ne pas dépasser
- le résultat du calcul de la nouvelle position de la raquette

math.max prend la plus grande des 2 ce qui nous permet de ne plus avoir la raquette qui sort de l'écran par le haut. \
Nous appliquons la même technique pour que la raquette ne sorte plus de l'écran par le bas avec la fonction math.min
et **c'est tout !**

### Pong 5

Dans cette partie, nous allons créer un 2<sup>ème</sup> joueur. \
Pour ce faire, nous avons 2 solutions :

- Faire un copier coller du joueur 1 en modifiant toutes les variables sans se tromper et sans en oublier autrement on va avoir des bogues
- Remanier notre code en utilisant la POO ce qui nous permettra d'éviter le souci su-cité

Nous allons logiquement utiliser la POO. \
Mais … ???!!! \
Vous allez logiquement me dire qu'on l'utilise déjà et vous aurez totalement raison. En fait, nous allons utiliser une
[librairie](https://raw.githubusercontent.com/vrld/hump/master/class.lua) qui permet d'aller encore plus loin. Pour info, j'ai déjà fait quelque chose à ce sujet et
si vous tenez à en savoir plus concernant la POO, rendez-vous [ici]({{< ref "/sheepolution/9-Les_objets" >}}) et [ici]({{< ref "/sheepolution/12-les_classes" >}}).
Attention, dans notre jeu, j'utilise une librairie beaucoup plus simple et adapté à nos besoins ;)

Nous allons créer un fichier **paddle.lua** pour y mettre le code suivant :

```lua
-- Création de l'objet Paddle
Paddle = Class{}

-- Fonction qui permet d'initialiser notre objet Paddle
-- x, y, width et height sont les paramètres qui doivent-être passés à la fonction
function Paddle:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height
end

-- Fonction qui permet de mettre à jour notre objet Paddle quand une touche est appuyée
function Paddle:update( dt, PADDLE_SPEED )
  if love.keyboard.isDown( 'a' ) then
    self.y = math.max( 0, self.y - PADDLE_SPEED * dt )
  end
  if love.keyboard.isDown( 'q' ) then
    self.y = math.min( VIRTUAL_HEIGHT - self.height, self.y + PADDLE_SPEED * dt )
  end
end

-- Fonction qui permet de dessiner notre objet Paddle à chaque boucle
function Paddle:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

Comme on peut le constater, on a fait que recopier du code existant dans le fichier **Paddle.lua**.
Attaquons-nous au fichier **main.lua** !

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf',  )
  love.graphics.setFont( smallFont )

  -- Création de la raquette du joueur 1
  player1 = Paddle( 10, 30, 5, 20 )
end

function love.update(dt)
  -- On met à jour les valeurs de la raquette
  player1:update( dt, PADDLE_SPEED )
end

function love.draw()
  push:start()
  -- On dessine la raquette
  player1:draw()
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

Comme vous pouvez le constatez, il est plus petit. En apparence, il n'y a pas de problème, tout à l'air de fonctionner parfaitement et c'est le cas. \
Le problème se trouve dans la fonction *update* de l'objet *Paddle*. En effet nous faisons une détection d'appuie de touches dans cette partie. Pour
le moment il n'y a qu'un objet Paddle mais si nous le clonons 15 fois, nous allons faire, à chaque cycle, 15 détections ce qui est totalement stupide.

Nous allons donc ramener cette partie de code dans le fichier **main** pour ne faire la détection de touche, qu'une seule fois.
Voilà à quoi ressemble le fichier **Paddle** :

```lua
Paddle = Class{}

function Paddle:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height

  -- Cette variable va nous permettre de savoir dans quel sens on se déplace et à
  -- quelle vitesse
  self.dy = 0
end

function Paddle:update( dt )
  -- Détection de collision avec les bords en fonction du déplacement
  if self.dy < 0 then
    self.y = math.max( 0, self.y + self.dy * dt )
  else
    self.y = math.min( VIRTUAL_HEIGHT - self.height, self.y + self.dy * dt )
  end
end

function Paddle:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

Pour finir, le fichier **main**

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
end

function love.update( dt )
  -- Quand une touche est enfoncée, on modifie la variable player1.dy pour indiquer dans
  -- quel sens on se déplace et à quelle vitesse
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  player1:update( dt )
end

function love.draw()
  push:start()
  player1:draw()
  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )
  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

Normalement, les commentaires parlent d'eux mêmes. \
Dans le fichier **Paddle** on rajoute une variable *dy* pour savoir dans quel sens on se déplace et ensuite on fera de la détection de collision à l'intérieur de l'objet dans la fonction *update*. \
Dans le fichier **main** on remet notre fonction de détection de touche et dans cette partie, on ne modifie que le sens de déplacement :
- Soit -PADDLE_SPEED
- Soit +PADDLE_SPEED
- Soit 0 si aucune touche n'est enfoncée

Maintenant que nous en avons fini avec la réorganisation du code, nous allons pouvoir passer à la création d'un autre joueur. C'est parti !
Fichier **main** :

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  -- Création de la 2e raquette
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  -- Affectation de touches pour la 2e raquette
  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  player1:update( dt )
  player2:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```
\
{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong5.webp" alt="Image représantant 2 raquettes" title="Image représantant 2 raquettes" caption="Image représantant 2 raquettes" >}}
{{< /style >}}

Nous y voilà, 2 raquettes en limitant au maximum le code redondant. \
Il ne manque plus que la balle !

### Pong 6

C'est parti pour l'ajout de la balle. Pour cela, nous allons créer un fichier **Ball.lua** et procéder de la même manière que pour *Paddle.lua*

```lua
Ball = Class{}

function Ball:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height

  self.dx = 0
  self.dy = 0
end

function Ball:update( dt )
  self.x = self.x + self.dx * dt
  self.y = self.y + self.dy * dt
end

function Ball:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

Rien de particulier. \
Le fichier **main** maintenant :

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  -- Création de la 2e raquette
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  -- Création de la balle
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  -- Affectation de touches pour la 2e raquette
  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  player1:update( dt )
  player2:update( dt )
  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

{{< style "text-align:center;" >}}
{{< image src="/images/jeux/pong6.webp" alt="Image représantant 2 raquettes et une balle" title="Image représantant 2 raquettes et une balle" caption="Image représantant 2 raquettes et une balle" >}}
{{< /style >}}

Magnifique !!! \
Notre balle est immobile, changeons ça dans le fichier **Ball**

```lua
Ball = Class{}

function Ball:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height

  self.dx = -100
  self.dy = -70
end

function Ball:update( dt )
  self.x = self.x + self.dx * dt
  self.y = self.y + self.dy * dt
end

function Ball:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

Ça y est, notre balle bouge … mais elle sort par les bords alors qu'il faudrait qu'elle y rebondisse dessus. Modifions notre fichier **main** en conséquence :

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  -- Détection si la balle sort de l'écran par le haut ou par le bas
  if ball.y < 0 then
    ball.y = 0
    ball.dy = - ball.dy
  elseif ball.y > VIRTUAL_HEIGHT - ball.height then
    ball.y = VIRTUAL_HEIGHT - ball.height
    ball.dy = - ball.dy
  end

  player1:update( dt )
  player2:update( dt )
  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
Cette fois-ci c'est bon, elle rebondit. \
Maintenant, on aimerait qu'elle rebondisse sur la raquette car pour l'instant, elle passe au travers. \
Nous allons écrire une fonction de collision dans le fichier **Ball**:

```lua
Ball = Class{}

function Ball:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height

  self.dx = -100
  self.dy = -70
end

-- Fonction qui gère la collision de la balle avec une raquette
function Ball:collides(paddle)
  if self.x > paddle.x + paddle.width or paddle.x > self.x + self.width then
    return false
  end

  if self.y > paddle.y + paddle.height or paddle.y > self.y + self.height then
    return false
  end

  return true
end

function Ball:update( dt )
  self.x = self.x + self.dx * dt
  self.y = self.y + self.dy * dt
end

function Ball:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

\
Si vous avez du mal avec les collisions, j'ai déjà écrit quelque chose à ce sujet [ici]({{< ref "/Sheepolution/14-Les_collisions" >}}) \
Il nous reste à modifier le fichier **main** :

```lua
local push = require( 'push' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  -- Détection si la balle sort de l'écran par le haut ou par le bas
  if ball.y < 0 then
    ball.y = 0
    ball.dy = - ball.dy
  elseif ball.y > VIRTUAL_HEIGHT - ball.height then
    ball.y = VIRTUAL_HEIGHT - ball.height
    ball.dy = - ball.dy
  end

  -- Si la balle touche la raquette 1 ou la raquette 2, on change de direction
  if ball:collides(player1) or ball:collides(player2) then
    ball.dx = -ball.dx
  end

  player1:update( dt )
  player2:update( dt )
  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
Ça marche ! \
Maintenant, il va falloir gérer les scores quand la balle sort de l'écran d'un coté comme de l'autre.

### Pong 7

Nous allons commencer par afficher le score au centre de l'écran. Afin de ne pas surcharger le fichier **main.lua**, nous allons créer une fonction dans le fichier
**drawScore.lua**:

```lua
local function drawScore()
  -- Affichage des scores
  love.graphics.print(tostring(player1.score), scoreFont, VIRTUAL_WIDTH / 2 - 50, VIRTUAL_HEIGHT / 3)
  love.graphics.print(tostring(player2.score), scoreFont, VIRTUAL_WIDTH / 2 + 30, VIRTUAL_HEIGHT / 3)
end

return drawScore
```

\
La fonction n'est pas grosse comme vous pouvez le voir. \
Les puristes pourraient hurler à la mort en voyant que j'utilise la fonction sans passage de paramètre mais ici, *player1*, *player2*, *scoreFont*, *VIRTUAL_WIDTH* et *VIRTUAL_HEIGHT*
sont déclarées en variables globales. Pas besoin de se tracasser dans notre cas.

N'oubliez pas que **lua** est un langage pensé pour être facile. Bien évidemment que ça emmène aussi son lots d'inconvénients mais encore une fois, nous ne faisons qu'un **pong**.

Attaquons-nous au fichier **main.lua**:

```lua
local push = require( 'push' )
-- Chargement de la fonction drawScore
local drawScore = require( 'drawScore' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  -- Déclaration d'une nouvelle font pour afficher les scores en plus gros
  scoreFont = love.graphics.newFont( 'pong_font.ttf', 32 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )

  -- Définition des scores des joueurs
  player1.score = 0
  player2.score = 0
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  if ball.y < 0 then
    ball.y = 0
    ball.dy = - ball.dy
  elseif ball.y > VIRTUAL_HEIGHT - ball.height then
    ball.y = VIRTUAL_HEIGHT - ball.height
    ball.dy = - ball.dy
  end

  if ball:collides(player1) or ball:collides(player2) then
    ball.dx = -ball.dx
  end

  player1:update( dt )
  player2:update( dt )

  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  -- Affichage des scores
  drawScore()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
Il est temps de détecter quand la balle sort d'un coté ou de l'autre pour augmenter les scores:

```lua
local push = require( 'push' )
local drawScore = require( 'drawScore' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  scoreFont = love.graphics.newFont( 'pong_font.ttf', 32 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )

  player1.score = 0
  player2.score = 0
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  if ball.y < 0 then
    ball.y = 0
    ball.dy = - ball.dy
  elseif ball.y > VIRTUAL_HEIGHT - ball.height then
    ball.y = VIRTUAL_HEIGHT - ball.height
    ball.dy = - ball.dy
  end

  -- Si la balle sort par la gauche
  if ball.x < 0 then
    player2.score = player2.score + 1
  end
  -- Si la balle sort par la droite
  if ball.x > VIRTUAL_WIDTH - ball.width then
    player1.score = player1.score + 1
  end

  if ball:collides(player1) or ball:collides(player2) then
    ball.dx = -ball.dx
  end

  player1:update( dt )
  player2:update( dt )

  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  drawScore()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
Nous voilà devant un bug. En effet, dès que la balle franchit un des 2 bords, le score s'incrémente à l'infini. Il faudrait réinitialiser la balle dès que le score est incrémenté
pour corriger le problème. \
Nous allons donc écrire une fonction *reset* dans notre fichier **ball.lua** qui aura pour but de remettre la balle au centre de l'écran:

```lua
Ball = Class{}

function Ball:init( x, y, width, height )
  self.x = x
  self.y = y
  self.width = width
  self.height = height

  self.dx = -100
  self.dy = -70
end

-- Fonction qui gère la collision de la balle avec une raquette
function Ball:collides(paddle)
  if self.x > paddle.x + paddle.width or paddle.x > self.x + self.width then
    return false
  end

  if self.y > paddle.y + paddle.height or paddle.y > self.y + self.height then
    return false
  end

  return true
end

function Ball:reset()
  self.x = VIRTUAL_WIDTH / 2 - self.width / 2
  self.y = VIRTUAL_HEIGHT / 2 - self.height / 2
end

function Ball:update( dt )
  self.x = self.x + self.dx * dt
  self.y = self.y + self.dy * dt
end

function Ball:draw()
  love.graphics.rectangle( 'fill', self.x, self.y, self.width, self.height )
end
```

\
Le fichier **main.lua** maintenant:

```lua
local push = require( 'push' )
local drawScore = require( 'drawScore' )
Class = require( 'class' )

require( 'Paddle' )
require( 'Ball' )

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

PADDLE_SPEED = 200

function love.load()
  love.graphics.setDefaultFilter( 'nearest', 'nearest' )
  love.window.setTitle( 'Pong' )
  push:setupScreen( VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT )

  smallFont = love.graphics.newFont( 'pong_font.ttf', 8 )
  scoreFont = love.graphics.newFont( 'pong_font.ttf', 32 )
  love.graphics.setFont( smallFont )

  player1 = Paddle( 10, 30, 5, 20 )
  player2 = Paddle( VIRTUAL_WIDTH - 10, VIRTUAL_HEIGHT - 30, 5, 20 )
  ball = Ball( VIRTUAL_WIDTH / 2 - 2, VIRTUAL_HEIGHT / 2 - 2, 4, 4 )

  player1.score = 0
  player2.score = 0
end

function love.update( dt )
  if love.keyboard.isDown( 'a' ) then
    player1.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'q' ) then
    player1.dy = PADDLE_SPEED
  else
    player1.dy = 0
  end

  if love.keyboard.isDown( 'up' ) then
    player2.dy = -PADDLE_SPEED
  elseif love.keyboard.isDown( 'down' ) then
    player2.dy = PADDLE_SPEED
  else
    player2.dy = 0
  end

  if ball.y < 0 then
    ball.y = 0
    ball.dy = - ball.dy
  elseif ball.y > VIRTUAL_HEIGHT - ball.height then
    ball.y = VIRTUAL_HEIGHT - ball.height
    ball.dy = - ball.dy
  end

  -- Si la balle sort par la gauche
  if ball.x < 0 then
    player2.score = player2.score + 1
    -- On réinitialise la balle au centre
    ball:reset()
  end
  -- Si la balle sort par la droite
  if ball.x > VIRTUAL_WIDTH - ball.width then
    player1.score = player1.score + 1
    -- On réinitialise la balle au centre
    ball:reset()
  end

  if ball:collides(player1) or ball:collides(player2) then
    ball.dx = -ball.dx
  end

  player1:update( dt )
  player2:update( dt )

  ball:update( dt )
end

function love.draw()
  push:start()

  player1:draw()
  player2:draw()
  ball:draw()

  drawScore()

  love.graphics.printf( 'Pong', 0, 50, VIRTUAL_WIDTH, 'center' )

  push:finish()
end

function love.keypressed( key )
  if key == 'escape' then
    love.event.quit()
  end
end

function love.resize( w, h )
  push:resize( w, h )
end
```

\
Nous pourrions nous en arrêter là car le jeu est jouable. Cependant, il manque quelques petites améliorations:

- Mettre le jeu en pause quand un des joueurs marque un point
- Envoyer la balle vers le joueur ayant marqué le point
- Mettre le jeu en pause au lancement
- Arrêter le jeu quand un des 2 joueurs à marqué 10 points
- Mettre un angle de rebond aléatoire
- Augmenter la vitesse de la balle au fur et à mesure des rebonds
- Mettre du son quand la balle rebondit sur les mûrs ou une raquette

Tout ça ???!!!

Hé oui, il faut que notre jeu donne envie d'y jouer, et encore, je n'ai mis que le strict minimum