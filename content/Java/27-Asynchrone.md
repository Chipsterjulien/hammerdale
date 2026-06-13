---
title: "Java et le Café : Servir des Boissons avec la Programmation Asynchrone"
date: 2023-08-08
draft: false
description: "Apprenez à servir des boissons en Java avec la programmation asynchrone. Découvrez comment exécuter des tâches sans bloquer le flux principal et améliorer la réactivité de votre application."
tags: ["Java", "Asynchronous Programming", "Concurrency", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

La programmation asynchrone en Java est comme prendre des commandes de café tout en préparant d'autres boissons. Vous n'avez pas besoin d'attendre qu'une tâche soit terminée pour en commencer une autre. Dans ce cours, nous allons explorer comment utiliser la programmation asynchrone pour améliorer la réactivité de votre application.

## Utilisation de CompletableFuture

Java fournit la classe `CompletableFuture` pour la programmation asynchrone.

```java
import java.util.concurrent.CompletableFuture;

public class Cafe {
  public static void main(String[] args) {
    CompletableFuture<Void> future = CompletableFuture.runAsync(() -> {
      System.out.println("Préparation du café...");
      // Code de préparation du café
    });

    System.out.println("Prendre une commande...");
    future.join(); // Attendre que la tâche soit terminée
    System.out.println("Café prêt!");
  }
}
```

```shell
$ java Cafe
Prendre une commande...
Préparation du café...
Café prêt!
```

## Combinaison de Tâches Asynchrones

Vous pouvez combiner plusieurs tâches asynchrones.

```java
import java.util.concurrent.CompletableFuture;

public class Cafe {
  public static void main(String[] args) {
    CompletableFuture<Integer> coffeeTask = CompletableFuture.supplyAsync(() -> {
      System.out.println("Préparation du café...");
      return 2; // Exemple de calcul
    });

    CompletableFuture<Integer> result = coffeeTask.thenApply(cups -> cups * 2);

    System.out.println("Café préparé: " + result.join() + " tasses");
  }
}
```

```shell
$ java Cafe
Préparation du café...
Café préparé: 4 tasses
```

## Conclusion

La programmation asynchrone en Java vous permet d'exécuter des tâches sans bloquer le flux principal, comme prendre des commandes tout en préparant des boissons. Utilisez la programmation asynchrone pour améliorer la réactivité de votre application.

{{< centered-links >}}
  [← Multiprocessing]({{< ref "/Java/26-Multiprocessing.md" >}} "Apprenez à servir des boissons en Java avec le multiprocessing") | →
{{< /centered-links >}}