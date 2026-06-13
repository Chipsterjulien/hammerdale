---
title: "Java et le Café : Servir des Boissons avec les ArrayList"
date: 2023-08-08
draft: false
description: "Apprenez à servir des boissons en Java avec les ArrayList. Découvrez comment utiliser ces collections pour stocker, manipuler et supprimer des éléments de manière flexible."
tags: ["Java", "ArrayList", "Collections", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

Les ArrayList en Java sont comme des menus de café flexibles. Ils vous permettent de stocker, manipuler et supprimer des éléments de manière dynamique. Dans ce cours, nous allons explorer comment utiliser les ArrayList pour servir des boissons délicieuses.

## Utilisation des ArrayList

Les ArrayList sont des collections redimensionnables qui peuvent contenir des éléments de n'importe quel type, y compris des objets.

### Créer un ArrayList

```java
import java.util.ArrayList;

public class CafeMenu {
  public static void main(String[] args) {
    ArrayList<String> cafes = new ArrayList<>();
    cafes.add("Espresso");
    cafes.add("Latte");
    cafes.add("Cappuccino");

    System.out.println("Menu: " + cafes);
  }
}
```

```shell
$ java CafeMenu
Menu: [Espresso, Latte, Cappuccino]
```

### Manipuler un ArrayList

Vous pouvez ajouter, modifier et accéder aux éléments d'un ArrayList en utilisant diverses méthodes.

```java
import java.util.ArrayList;

public class CafeManipulation {
  public static void main(String[] args) {
    ArrayList<String> cafes = new ArrayList<>();
    cafes.add("Mocha");
    cafes.add("Americano");

    cafes.set(1, "Macchiato"); // Modifie l'élément à l'indice 1
    cafes.add(1, "Ristretto"); // Ajoute un élément à l'indice 1

    System.out.println("Menu modifié: " + cafes);
  }
}
```

```shell
$ java CafeManipulation
Menu modifié: [Mocha, Ristretto, Macchiato]
```

### Supprimer des Éléments d'un ArrayList

Vous pouvez supprimer des éléments d'un ArrayList en utilisant la méthode `remove`

```java
import java.util.ArrayList;

public class ArrayListCafe {
  public static void main(String[] args) {
    ArrayList<String> cafes = new ArrayList<>();
    cafes.add("Mocha");
    cafes.add("Americano");
    cafes.add("Espresso");

    System.out.println("Liste avant suppression: " + cafes);

    cafes.remove(1); // Supprime l'élément à l'indice 1 (Americano)
    cafes.remove("Espresso"); // Supprime l'élément "Espresso"

    System.out.println("Liste après suppression: " + cafes);
  }
}
```

```shell
$ java ArrayListCafe
Liste avant suppression: [Mocha, Americano, Espresso]
Liste après suppression: [Mocha]
```

## Conclusion

Les ArrayList en Java vous permettent de créer des collections flexibles et dynamiques. Comme un menu de café bien conçu, ils vous permettent de stocker, manipuler et supprimer des éléments avec facilité. Utilisez les ArrayList pour servir des boissons délicieuses et gérer votre code de manière efficace.

{{< centered-links >}}
  [← Sérialisation]({{< ref "/Java/22-La-serialisation.md" >}} "Apprenez à travailler avec les flux de données et les fichiers en Java, comme un barista sert du café en utilisant différents outils et techniques") | [List, Set et Map →]({{< ref "/Java/24-List-set-map.md" >}} "Apprenez à servir des boissons en Java avec les collections List, Set et Map")
{{< /centered-links >}}