---
title: "Java et le Café : Prendre des Décisions avec `if-else`"
date: 2023-08-08
draft: false
description: "Apprenez à utiliser les instructions conditionnelles `if-else` en Java pour prendre des décisions dans votre code, comme choisir votre café préféré."
tags: ["Java", "Conditionnelles", "if-else", "Café de Code"]
toc:
  enable: true
  auto: true
---

## Introduction

Prendre des décisions est une partie essentielle de la programmation, tout comme choisir votre café préféré le matin. En Java, vous pouvez utiliser les instructions conditionnelles `if-else` pour prendre ces décisions.

## La Structure `if`

La structure `if` est comme choisir un café noir si vous avez besoin d'un coup de fouet. Voici comment ça fonctionne :

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    int niveauDeFatigue = 7;

    if (niveauDeFatigue > 5) {
      System.out.println("Je prends un café noir !");
    }

    System.out.println("Continuons à coder !");
  }
}
```

```shell
$ java ChoixDuCafe.java
Je prends un café noir !
Continuons à coder !
```

Si le niveau de fatigue est supérieur à 5, vous choisissez un café noir. Sinon, vous continuez simplement à coder.

## La Structure `if-else`

La structure if-else est comme choisir entre un café noir et un [latte](https://fr.wikipedia.org/wiki/Latte_(caf%C3%A9)). Voici comment vous pouvez l'utiliser :

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    int niveauDeFatigue = 3;

    if (niveauDeFatigue > 5) {
      System.out.println("Je prends un café noir !");
    } else {
      System.out.println("Je prends un latte !");
    }

    System.out.println("Continuons à coder !");
  }
}
```

```shell
$ java ChoixDuCafe.java
Je prends un latte !
Continuons à coder !
```

Avec la structure if-else, vous pouvez choisir entre deux options, comme choisir entre un café noir et un [latte](https://fr.wikipedia.org/wiki/Latte_(caf%C3%A9)) en fonction de votre niveau de fatigue.

## La Structure `if-else-if-else`

Pour des choix plus complexes, vous pouvez utiliser la structure if-else-if-else, comme choisir entre un café noir, un [latte](https://fr.wikipedia.org/wiki/Latte_(caf%C3%A9)), ou un thé :

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    int niveauDeFatigue = 3;
    boolean veutDuThe = true;

    if (niveauDeFatigue > 5) {
      System.out.println("Je prends un café noir !");
    } else if (veutDuThe) {
      System.out.println("Je prends un thé !");
    } else {
      System.out.println("Je prends un latte !");
    }

    System.out.println("Continuons à coder !");
  }
}
```

```shell
$ java ChoixDuCafe.java
Je prends un thé !
Continuons à coder !
```

<br>

Avec cette structure, vous pouvez faire des choix plus nuancés, comme choisir entre différents types de boissons en fonction de plusieurs facteurs.

## Imbrication de Structures `if-else`

L'imbrication de structures `if-else` est comme choisir votre café en fonction de l'heure de la journée et de votre niveau de fatigue. Voici un exemple :

```java
public class ChoixDuCafe {
  public static void main(String[] args) {
    int heureDuJour = 10; // 10h du matin
    int niveauDeFatigue = 6;

    if (heureDuJour < 12) {
      System.out.println("C'est le matin !");
      if (niveauDeFatigue > 5) {
        System.out.println("Je prends un café noir !");
      } else {
        System.out.println("Je prends un latte !");
      }
    } else {
      System.out.println("C'est l'après-midi !");
      if (niveauDeFatigue > 5) {
        System.out.println("Je prends un expresso !");
      } else {
        System.out.println("Je prends un thé vert !");
      }
    }

    System.out.println("Continuons à coder !");
  }
}
```

## Conclusion

Les instructions conditionnelles if-else en Java sont comme choisir votre boisson préférée dans un café de codeurs : elles vous permettent de prendre des décisions basées sur des conditions. Utilisez-les judicieusement, et votre code sera aussi satisfaisant qu'une tasse de votre boisson préférée.

{{< centered-links >}}
  [← Les boucles]({{< ref "/Java/8-Les-boucles.md" >}} "Apprenez à utiliser les boucles en Java pour répéter des actions") | [Switch →]({{< ref "/Java/10-Switch.md" >}} "Découvrez comment utiliser l'instruction switch en Java pour choisir votre boisson préférée dans un café de codeurs. Apprenez à l'utiliser pour des choix multiples et simplifiez votre code")
{{< /centered-links >}}