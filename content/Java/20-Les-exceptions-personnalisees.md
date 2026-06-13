---
title: "Java et le Café : Servir des Boissons avec des Exceptions Personnalisées"
date: 2023-08-08
draft: false
description: "Apprenez à gérer les erreurs dans la préparation du café en Java avec des exceptions personnalisées. Découvrez comment créer et utiliser vos propres classes d'exception pour une gestion d'erreur plus précise."
tags: ["Java", "Exceptions Personnalisées", "Gestion d'Erreur", "Café de Code", "POO"]
toc:
  enable: true
  auto: true
---

## Introduction

Servir du café en Java avec des exceptions personnalisées est comme avoir un guide précis pour gérer les erreurs dans la préparation des boissons. Les exceptions personnalisées vous permettent de créer des messages d'erreur spécifiques et de gérer les problèmes de manière plus contrôlée.

## Créer une Exception Personnalisée

Vous pouvez créer une exception personnalisée en étendant la classe `Exception`.

```java
public class CafeException extends Exception {
  public CafeException(String message) {
    super(message);
  }
}
```

## Lancer une Exception Personnalisée

Utilisez votre exception personnalisée dans vos méthodes pour gérer des situations spécifiques.

```java
public class Barista {
  public void servirCafe(int temperature) throws CafeException {
    if (temperature > 85) {
      throw new CafeException("Le café est trop chaud!");
    }
    System.out.println("Servir le café.");
  }

  public static void main(String[] args) {
    Barista barista = new Barista();
    try {
      barista.servirCafe(90);
    } catch (CafeException e) {
      System.out.println(e.getMessage());
    }
  }
}
```

```shell
$ java Barista
Le café est trop chaud!
```

## Conclusion

Les exceptions personnalisées en Java vous permettent de gérer les erreurs avec précision et clarté. Comme un barista expérimenté qui sait exactement comment réagir à chaque problème, utilisez ces exceptions pour créer un code robuste et résilient.

{{< centered-links >}}
  [← Interfaces et Classes Abstraites]({{< ref "/Java/19-Interfaces-et-Classes-Abstraites.md" >}} "Découvrez comment préparer du café en Java avec des interfaces et des classes abstraites") | [Flux de données et fichiers →]({{< ref "/Java/21-Flux-de-donnees-et-fichiers.md" >}} "Apprenez à travailler avec les flux de données et les fichiers en Java, comme un barista sert du café en utilisant différents outils et techniques")
{{< /centered-links >}}