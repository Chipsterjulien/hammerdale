---
title: "Java et le Café : Créer des Variétés avec le Polymorphisme"
date: 2023-08-08
draft: false
description: "Apprenez à créer des variétés de café en Java avec le polymorphisme. Découvrez comment le polymorphisme permet de traiter des objets de différentes classes de manière uniforme, comme un barista crée différentes boissons à partir d'une base commune."
tags: ["Java", "Polymorphisme", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

Le polymorphisme en Java est comme créer différentes variétés de café à partir d'une base commune. Il permet de traiter des objets de différentes classes de manière uniforme, offrant une flexibilité et une extensibilité dans la conception de votre code.

## Le Polymorphisme en Action

Le polymorphisme permet à une classe de fournir différentes implémentations d'une méthode qui sont appelées en fonction de l'objet réel référencé à l'exécution.

### Classe de Base et Méthode Polymorphique

```java
public class Cafe {
  public void servir() {
    System.out.println("Servir un café.");
  }
}

public class Latte extends Cafe {
  public void servir() {
    System.out.println("Servir un Latte.");
  }
}

public class Espresso extends Cafe {
  public void servir() {
    System.out.println("Servir un Espresso.");
  }
}

public class Barista {
  public static void main(String[] args) {
    Cafe cafe = new Cafe();
    Cafe latte = new Latte();
    Cafe espresso = new Espresso();

    cafe.servir();
    latte.servir();
    espresso.servir();
  }
}
```

```shell
$ java Barista
Servir un café.
Servir un Latte.
Servir un Espresso.
```

## Conclusion

Le polymorphisme en Java vous permet de créer des classes qui peuvent être utilisées de manière interchangeable, tout comme un barista utilise une base de café commune pour créer différentes variétés de boissons. Utilisez le polymorphisme pour rendre votre code plus flexible et extensible, et vous pourrez créer une gamme de boissons délicieuses avec moins d'effort.

{{< centered-links >}}
  [← Protéger les Recettes avec l'Encapsulation]({{< ref "/Java/17-Encapsulation.md" >}} "Apprenez à protéger les recettes de café en Java avec l'encapsulation. Découvrez comment les modificateurs d'accès comme private, public et protected permettent de contrôler l'accès aux ingrédients de vos classes.") | [Interfaces et classes abstraites →]({{< ref "/Java/19-Interfaces-et-classes-abstraites.md" >}} "Découvrez comment préparer du café en Java avec des interfaces et des classes abstraites")
{{< /centered-links >}}