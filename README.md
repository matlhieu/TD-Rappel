# Gestion d'une promotion en C

Programme en ligne de commande qui charge les étudiants, matières et notes d'une promotion, puis les trie, les analyse et les sauvegarde en binaire.

*Command-line student records manager in C: manual memory management, bitmasks and a binary file format.*

**Travail personnel, CY Tech, 2025-2026** · C99 · Make

## Ce que le projet met en pratique

- **Mémoire** : tableaux dynamiques imbriqués (promotion, étudiants, matières, notes), alloués et libérés à la main
- **Format binaire** : sauvegarde et relecture d'une promotion complète
- **Masques de bits** : matières validées stockées sur un entier de 64 bits
- **Pointeurs de fonction** : choix du critère de tri, recalcul des notes

## Utilisation

Il faut `gcc` et `make`.

```sh
make
./exec
make clean
```

Le programme lit `data/data.txt`. L'option 8 crée `data/binary.bin`, qui est utilisé en priorité au lancement suivant.

## Organisation

```
src/     code source
data/    jeu de données d'exemple
```

## Limite

Le format binaire dépend de la machine : l'inversion d'octets (`src/endian.c`) est écrite, mais pas encore utilisée par la sauvegarde.
