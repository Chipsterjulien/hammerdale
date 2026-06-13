---
title: "Java et le Café : Choisir Votre Boisson avec switch"
date: 2023-08-08
draft: false
description: "Découvrez comment utiliser l'instruction switch en Java pour choisir votre boisson préférée dans un café de codeurs. Apprenez à l'utiliser pour des choix multiples et simplifiez votre code."
tags: ["Java", "switch", "Programmation", "Café de Code"]
toc:
  enable: true
  auto: true
---

## Introduction

Choisir votre boisson préférée dans un café peut être compliqué, surtout si vous êtes un codeur en quête de la tasse parfaite. En Java, l'instruction switch vous permet de faire ce choix facilement et élégamment. C'est comme avoir un [barista](https://fr.wikipedia.org/wiki/Barista) virtuel dans votre code !

## La Structure switch

La structure switch en Java est comme un menu de café : vous choisissez une option parmi plusieurs. Voici comment ça fonctionne :

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    int nombreDeSucres = 2;

    switch (nombreDeSucres) {
      case 0:
        System.out.println("Sans sucre, s'il vous plaît !");
        break;
      case 1:
        System.out.println("Juste un sucre pour moi !");
        break;
      case 2:
        System.out.println("Deux sucres, s'il vous plaît !");
        break;
      default:
        System.out.println("Beaucoup de sucre !");
    }

    System.out.println("Merci, barista virtuel !");
  }
}
```

```shell
$ java ChoixDuCafe.java
Deux sucres, s'il vous plaît !
Merci, barista virtuel !
```

<br>

## Utilisation de switch avec des String

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    String typeDeCafe = "Latte";

    switch (typeDeCafe) {
      case "Espresso":
        System.out.println("Un espresso fort et corsé !");
        break;
      case "Latte":
        System.out.println("Un latte doux et crémeux !");
        break;
      case "Cappuccino":
        System.out.println("Un cappuccino mousseux !");
        break;
      default:
        System.out.println("Je ne sais pas ce que c'est, mais je vais l'essayer !");
    }

    System.out.println("Bonne dégustation !");
  }
}
```

```shell
$ java ChoixDuCafe.java
Un latte doux et crémeux !
Bonne dégustation !
```

<br>

Ce code utilise une variable String appelée typeDeCafe dans l'instruction switch. Les valeurs possibles sont comparées en utilisant les valeurs String "Espresso", "Latte" et "Cappuccino".

## Conclusion

L'instruction switch en Java est comme un menu de café bien organisé : elle vous permet de choisir parmi plusieurs options de manière propre et concise. Utilisez-la lorsque vous avez plusieurs choix basés sur une seule variable, et votre code sera aussi satisfaisant qu'une tasse de votre boisson préférée.

{{< centered-links >}}
  [← Conditions (if-else)]({{< ref "/Java/9-if-else.md" >}} "Apprenez à utiliser les instructions conditionnelles if-else en Java") | [Les tableaux →]({{< ref "/Java/11-Les-tableaux.md" >}} "Apprenez à utiliser les tableaux en Java pour stocker et servir des données, comme un barista sert différentes variétés de café")
{{< /centered-links >}}