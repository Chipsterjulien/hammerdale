---
title: "L'esp par l'exemple"
date: 2021-06-24
draft: true
description: "Présentation des cours orientés débutants pour l'esp8266"
tags: ["esp8266", "esp32", "arduino", "tuto", "exemple", "débutant"]
toc:
  enable: true
  auto: true
---

Voici un tutoriel/cours pour [l'esp8266](https://fr.wikipedia.org/wiki/ESP8266) et par extension, pour [l'esp32](https://fr.wikipedia.org/wiki/ESP32) et
[l'arduino](https://fr.wikipedia.org/wiki/Arduino). Les cartes sont diffèrentes mais les librairies ont été portées entre ces différentes plateformes ce qui permet de faire
les mêmes choses (ou presque) quelque soit les cartes.

Ce cours s'adresse principalement aux débutants. Il vous faudra quand même connaître les bases de la programmation C/C++.

En plus de l'esp8266, il vous faudra un peu de matériel. Au début de chaque cours, je préciserai ce dont vous aurez besoin.

## Où les trouve-t-on ?

À ce jour, ces cartes servent surtout dans la domotique pour les bidouilleurs mais on les voit apparaitre de plus en plus dans l'industrie. Elles sont peu chères (surtout si vous
les achetez en chine) et permettent de quasiment tout faire. \
Les 2 seules limitations sont votre imagination et la puissance de calcul *limitée*. Quand je dis limité, pour un
particulier elle couvrira au moins de 90% des exigences !

Des personnes ont réalisé les systèmes suivants avec ces puces:
- Alarme domestique (capteur de mouvements …)
- Gestion intelligente de la maison (ouverture/fermeture des volets, chauffage, lumière, calcul de consommation …)
- Station météo (capteur de température, d'humidité, pression, luminosité, anémomètre …)
- [Miroir intelligent](https://projets-ima.plil.fr/mediawiki/index.php/Miroir_intelligent) appelé aussi miroir magique ou miroir connecté
- Serre intelligente
- Tracker solaire
- Drone
- Relevé automatique de compteur (eau, électricité, gaz)
- …

## Sommaire

**Cette partie est en cours d'écriture !**

1. Installation de l'environnement de développement
2. Faire clignoter la led de l'esp
3. Faire clignoter une led externe
4. Connexion au réseau wifi de la maison
6. Ajouter un capteur de mouvements
5. Ajouter un capteur de luminosité
6. Ajouter un capteur d'humidité
7. Ajouter un capteur de température et d'humidité tout en un
8. Mise à jour de l'esp via le wifi
9. Utilisation d'une puce RFID