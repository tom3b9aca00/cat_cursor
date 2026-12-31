# Cat cursor

Un petit chat noir en 3D qui remplace le curseur de la souris sous Windows et Linux, écrit en
[Blood](https://github.com/anomalyco/blood).

## Windows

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

## Linux

Téléchargez [`dist/cat_cursor-linux`](dist/cat_cursor-linux), puis :

```sh
chmod +x cat_cursor-linux
./cat_cursor-linux &    # le chat apparaît
./cat_cursor-linux      # relancé, il s'en va
```

Il faut un PC 64 bits (x86-64) et une **session X11** (aussi appelée Xorg). Le programme ne dépend
de rien d'autre et marche sur toutes les distributions. Avec **Wayland**, aucun programme n'a le
droit de remplacer le curseur : le chat vous le dit et s'arrête. Si votre bureau le propose,
choisissez une session « Xorg » ou « X11 » sur l'écran de connexion. Tapez
`echo $XDG_SESSION_TYPE` pour savoir laquelle vous avez.

## Ce qu'il fait

Le petit point gris est votre vrai curseur : son centre est l'endroit exact du clic, et il suit la
souris sans retard. Le chat court après lui.

| Vous | Le chat |
|---|---|
| bougez la souris | court après le point et l'attrape |
| déplacez un fichier | le tire avec ses pattes avant |
| passez sur un menu | devient tout petit pour ne rien cacher |
| cliquez à gauche ou à droite | tape de la patte gauche ou droite, et fait des ondes |
| double-cliquez | frappe des deux pattes avant |
| tournez la molette | se met en boule et roule dans le même sens |
| faites des ronds rapides | tourne sur lui-même, titube et tombe, étourdi |
| ne bougez plus | se retourne vers vous, s'assoit, s'étire parfois, puis s'endort |

## Compiler

Depuis Linux ou WSL, avec Blood 0.0.28 et Zig (`pip install ziglang`), qui sert à assembler
les deux programmes :

```sh
blood test
./build.sh
```

| Fichier | Rôle |
|---|---|
| `model.blood` | le corps du chat et ses postures |
| `physics.blood` | ses mouvements et ses réactions |
| `render.blood` | le dessin en 3D |
| `linux.blood` | la souris et la fenêtre du chat sous Linux (X11) |
| `cursor_file.blood` | l'image au format des curseurs Windows |
| `windows.blood` | la souris et les curseurs de Windows |

## Licence

[MIT](LICENSE) : vous pouvez utiliser, modifier et partager ce programme librement, en gardant la
mention de licence.
