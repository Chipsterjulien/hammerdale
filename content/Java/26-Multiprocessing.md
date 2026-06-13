---
title: "Java et le Café : Servir des Boissons avec le Multiprocessing"
date: 2023-08-08
draft: false
description: "Apprenez à servir des boissons en Java avec le multiprocessing. Découvrez comment utiliser plusieurs processeurs pour exécuter des tâches en parallèle et améliorer les performances."
tags: ["Java", "Multiprocessing", "Parallel Processing", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

Le multiprocessing en Java est comme avoir plusieurs machines à café dans un café, travaillant simultanément pour servir des boissons plus rapidement. Dans ce cours, nous allons explorer comment utiliser le multiprocessing pour exécuter des tâches en parallèle et améliorer les performances.

## Utilisation de l'API Fork/Join

Java fournit l'API Fork/Join pour tirer parti du multiprocessing.

```java
import java.util.concurrent.RecursiveTask;

class CoffeeBrewingTask extends RecursiveTask<Integer> {
  int cups;

  CoffeeBrewingTask(int cups) {
    this.cups = cups;
  }

  @Override
  protected Integer compute() {
    // Code de préparation du café
    return cups * 2; // Exemple de calcul
  }
}

public class Cafe {
  public static void main(String[] args) {
    CoffeeBrewingTask task = new CoffeeBrewingTask(10);
    int result = task.fork().join();
    System.out.println("Café préparé: " + result + " tasses");
  }
}
```

```shell
$ java Cafe
Café préparé: 20 tasses
```

## Utilisation de Streams Parallèles

Java permet également d'utiliser des streams parallèles pour le multiprocessing.

```java
import java.util.stream.IntStream;

public class Cafe {
  public static void main(String[] args) {
    int sum = IntStream.range(0, 10)
      .parallel()
      .sum();

    System.out.println("Somme: " + sum);
  }
}
```

```shell
$ java Cafe
Somme: 45
```

## Conclusion

Le multiprocessing en Java vous permet d'exécuter des tâches en parallèle sur plusieurs processeurs, comme plusieurs machines à café travaillant ensemble dans un café. Utilisez le multiprocessing pour améliorer les performances et servir des boissons plus rapidement.

{{< centered-links >}}
  [← Multithreading]({{< ref "/Java/25-Multithreading.md" >}} "Apprenez à servir des boissons en Java avec le multithreading") | [Asynchrone →]({{< ref "/Java/27-Asynchrone.md" >}} "Apprenez à servir des boissons en Java avec la programmation asynchrone")
{{< /centered-links >}}