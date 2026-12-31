# Cat cursor

Un petit chat noir en 3D qui remplace le curseur de la souris sous Windows, écrit en
[Blood](https://github.com/anomalyco/blood).

## Installer

1. Téléchargez [`dist/cat_cursor.exe`](dist/cat_cursor.exe). Il n'y a rien d'autre à installer.
2. Double-cliquez dessus : le chat apparaît.
3. Double-cliquez dessus à nouveau : votre curseur normal revient.

Il faut Windows 10 ou 11, en 64 bits. Le programme n'est pas signé : au premier lancement, Windows
peut afficher « Windows a protégé votre ordinateur ». Cliquez alors sur « Informations
complémentaires », puis « Exécuter quand même ».

Pour le lancer avec Windows : `Win + R`, tapez `shell:startup`, et mettez-y un raccourci vers le
programme.

Le chat remplace les curseurs en mémoire seulement : rien n'est écrit dans les réglages de Windows,
et un redémarrage suffit à tout remettre en place.

## Ce qu'il fait

| Vous | Le chat |
|---|---|
| bougez la souris | marche ou galope dans cette direction |
| cliquez à gauche ou à droite | tape de la patte gauche ou droite |
| double-cliquez | frappe des deux pattes avant |
| tournez la molette | se met en boule et roule dans le même sens |
| faites des ronds rapides | tourne sur lui-même, titube et tombe, étourdi |
| ne bougez plus | se retourne vers vous, s'assoit, s'étire parfois, puis s'endort |

## Compiler

Depuis Linux ou WSL, avec Blood 0.0.28 et Zig (`pip install ziglang`), qui sert à assembler le
programme Windows :

```sh
blood test
./build.sh
```

| Fichier | Rôle |
|---|---|
| `model.blood` | le corps du chat et ses postures |
| `physics.blood` | ses mouvements et ses réactions |
| `render.blood` | le dessin en 3D |
| `cursor_file.blood` | l'image au format des curseurs Windows |
| `windows.blood` | la souris et les curseurs de Windows |
