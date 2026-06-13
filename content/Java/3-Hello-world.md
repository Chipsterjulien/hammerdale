---
title: "Hello World en Java : Un Café de Code Fraîchement Servi"
date: 2023-08-08
draft: false
description: "Découvrez comment créer et exécuter un programme 'Hello World' en Java, aussi simple et savoureux qu'un expresso bien tiré !"
tags: ["Java", "Hello World", "Programmation", "Café de Code"]
toc:
  enable: true
  auto: true
---

Voici un exemple classique de "Hello World" écrit en Java, aussi simple que de dire bonjour à votre machine à café le matin !

```java
public class HelloWorld {
  public static void main(String[] args) {
    System.out.println("Hello, World!");
  }
}
```
<br>

Pour exécuter le programme, mettez le code dans le fichier HelloWorld.java et utilisez la commande __java HelloWorld.java__. C'est comme appuyer sur le bouton de votre machine à expresso !

```shell
$ java HelloWorld
Hello, World!
```
<br>

Si nous faisons ceci, le code sera exécuté puis perdu, et il faudra recommencer l'étape de compilation. Un peu comme si vous renversiez votre café... Triste, n'est-ce pas ? Mais ne vous inquiétez pas, nous pouvons obtenir un binaire et exécuter le programme comme ceci :

```shell
$ javac HelloWorld
$ java HelloWorld
Hello, World!

$ ls
HelloWorld.class    HelloWorld.java
```
<br>

Maintenant que nous pouvons exécuter et construire des programmes Java basiques, votre code est prêt à être dégusté. Bon appétit... euh, bonne programmation !

{{< centered-links >}}
  [Les commentaires →]({{< ref "/Java/4-Les-commentaires.md" >}} "Apprenez à utiliser les commentaires en Java pour communiquer avec votre code")
{{< /centered-links >}}
