---
title: "Boucles en Java : Brasser Votre Code Comme un Bon Café"
date: 2023-08-08
draft: false
description: "Apprenez à utiliser les boucles en Java pour répéter des actions, tout comme la manière dont vous brassez votre café préféré à plusieurs reprises pour obtenir la saveur parfaite."
tags: ["Java", "Boucles", "Programmation", "Café de Code"]
toc:
  enable: true
  auto: true
---

## Introduction

Les boucles en Java sont comme la méthode de brassage de votre café : elles vous permettent de répéter une action jusqu'à ce que vous obteniez le résultat souhaité. Que vous préfériez un expresso rapide ou un café lentement infusé, les boucles sont là pour vous aider à coder à votre goût.

## Boucle `for`

La boucle `for` est comme un expresso : rapide, efficace et parfaite pour un nombre connu de répétitions.

```java
public class BoucleFor {
  public static void main(String[] args) {
    for (int i = 0; i < 5; i++) {
      System.out.println("Tasse de café numéro " + (i + 1));
    }
  }
}
```

```shell
$ java BoucleFor.java
Tasse de café numéro 1
Tasse de café numéro 2
Tasse de café numéro 3
Tasse de café numéro 4
Tasse de café numéro 5
```

<br>

## Boucle `while`

La boucle while est comme un café infusé lentement : elle continue tant que la condition est vraie.

```java
public class BoucleWhile {
  public static void main(String[] args) {
    int tasses = 0;
    while (tasses < 5) {
      System.out.println("Tasse de café numéro " + (tasses + 1));
      tasses++; // Incrémentation de la valeur de tasses
    }
  }
}
```

```shell
$ java BoucleFor.java
Tasse de café numéro 1
Tasse de café numéro 2
Tasse de café numéro 3
Tasse de café numéro 4
Tasse de café numéro 5
```

<br>


## Boucle `do-while`

La boucle `do-while` est comme un [barista](https://fr.wikipedia.org/wiki/Barista) ajustant la température de la machine à café : il vérifie au moins une fois avant de décider si des ajustements supplémentaires sont nécessaires.

```java
public class BoucleDoWhile {
  public static void main(String[] args) {
    int ajustements = 0;
    do {
      ajustements++;
      System.out.println("Ajustement " + ajustements + " : Ajout d'un peu plus de chaleur.");
    } while (ajustements < 3);

    System.out.println("La machine à café est à la bonne température !");

    int temperature = 100;
    do {
      System.out.println("La température est déjà parfaite, pas besoin d'ajustement supplémentaire !"); // est affiché alors que la condition n'est pas vrai
    } while(temperature < 90);
  }
}
```

```shell
$ java BoucleDoWhile.java
Ajustement 1 : Ajout d'un peu plus de chaleur.
Ajustement 2 : Ajout d'un peu plus de chaleur.
Ajustement 3 : Ajout d'un peu plus de chaleur.
La machine à café est à la bonne température !
La température est déjà parfaite, pas besoin d'ajustement supplémentaire !

```

Les boucles en Java vous permettent de répéter des actions, tout comme la manière dont vous brassez votre café préféré. Que vous utilisiez for, while, ou do-while, vous pouvez contrôler le flux de votre code comme vous contrôlez la force de votre café. Alors, continuez à coder et à savourer votre café de code !

{{< centered-links >}}
  [← Les opérateurs]({{< ref "/Java/7-Les-operateurs.md" >}} "Apprenez à mélanger les ingrédients en Java avec les opérateurs. Découvrez comment les opérateurs arithmétiques, relationnels et logiques vous permettent de manipuler les valeurs comme un barista mélange les ingrédients du café") | [Les conditions (if, else) →]({{< ref "/Java/9-if-else.md" >}} "Apprenez à utiliser les instructions conditionnelles `if-else` en Java pour prendre des décisions dans votre code, comme choisir votre café préféré.")
{{< /centered-links >}}