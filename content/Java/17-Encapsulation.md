---
title: "Java et le Café : Protéger les Recettes avec l'Encapsulation"
date: 2023-08-08
draft: false
description: "Apprenez à protéger les recettes de café en Java avec l'encapsulation. Découvrez comment les modificateurs d'accès comme private, public et protected permettent de contrôler l'accès aux ingrédients de vos classes."
tags: ["Java", "Encapsulation", "Modificateurs d'accès", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

L'encapsulation en Java est comme garder les recettes de café secrètes et protégées. Elle permet de contrôler l'accès aux ingrédients (variables) et aux méthodes de préparation (méthodes) de vos classes, garantissant que le café est toujours préparé correctement.

## Les Modificateurs d'Accès

Les modificateurs d'accès en Java sont comme les règles pour accéder aux ingrédients d'une recette de café. Ils déterminent qui peut voir et modifier les variables et les méthodes de votre classe.

## Private

Le modificateur private est comme un ingrédient secret. Seuls les membres de la classe peuvent y accéder.

```java
public class Cafe {
  private String type; // Accessible seulement dans cette classe

  public Cafe(String type) {
    this.type = type;
  }

  public String getType() { // Méthode publique pour accéder à la variable privée
    return type;
  }
}

public class Barista {
  public static void main(String[] args) {
    Cafe cafe = new Cafe("Espresso");
    System.out.println("Servir un " + cafe.getType()); // Utilisation de la méthode get
  }
}
```

```shell
$ java Barista
Servir un Espresso.
```

### Public et Protected

Les modificateurs public et protected permettent un accès plus large aux membres de la classe, avec des différences subtiles dans leur portée. Utilisez-les judicieusement pour contrôler l'accès à vos recettes.

## Encapsulation et Constructeurs

L'encapsulation permet également de contrôler la manière dont les objets sont créés, en utilisant des constructeurs et des méthodes get et set.

```java
public class Cafe {
  private String type;
  private int sucre;

  public Cafe(String type, int sucre) {
    setType(type);
    setSucre(sucre);
  }

  public String getType() { // Méthode get pour accéder à la variable privée
    return type;
  }

  public int getSucre() { // Méthode get pour accéder à la variable privée
    return sucre;
  }

  public void setType(String type) {
    if (type != null) {
      this.type = type;
    }
  }

  public void setSucre(int sucre) {
    if (sucre >= 0) {
      this.sucre = sucre;
    }
  }
}

public class Barista {
  public static void main(String[] args) {
    Cafe cafe = new Cafe("Latte", 2);
    System.out.println("Servir un " + cafe.getType() + " avec " + cafe.getSucre() + " sucres."); // Utilisation des méthodes get
  }
}
```

```shell
$ java Barista
Servir un Latte avec 2 sucres.
```

## Conclusion

L'encapsulation en Java vous permet de protéger et de contrôler l'accès aux ingrédients et aux méthodes de préparation de vos classes. Comme un barista protège ses recettes de café secrètes, utilisez l'encapsulation pour garder votre code propre, sûr et délicieux.

{{< centered-links >}}
  [← Servir des Variétés avec l'Héritage]({{< ref "/Java/16-L'heritage.md" >}} "Apprenez à servir des variétés de café en Java avec l'héritage, comme un barista utilise des recettes de base pour créer des boissons uniques") | [Le polymorphisme →]({{< ref "/Java/18-Le-polymorphisme.md" >}} "Apprenez à créer des variétés de café en Java avec le polymorphisme")
{{< /centered-links >}}