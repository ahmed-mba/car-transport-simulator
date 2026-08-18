# Simulateur de Système de Transport (Processing)

Simulation interactive d'un système de transport automatisé de voitures : bande d'entrée, ascenseur, trois garages, rame de métro et bande de sortie. Développé en Processing (Java), avec rendu graphique et contrôles interactifs.

Projet individuel.

## Principe

Des voitures (bleues ou grises) circulent dans un système à plusieurs postes :

- **Entrée (E)** → **Ascenseur (A)** → **Garages (G1, G2, G3)** ou **Métro (M)** → **Sortie (S)**
- Les garages ne stockent que des voitures grises
- Les voitures bleues sont prioritaires pour les mouvements vers la sortie et le métro
- L'ascenseur se déplace cycliquement entre les 6 postes et ne peut transporter que 2 voitures à la fois
- Une rame de métro (3 wagons, 12 places) peut arriver avec un nombre aléatoire de voitures, puis repartir

Chaque poste a une capacité limitée (bande d'entrée/sortie : 4, garages : 4 chacun, ascenseur : 2, métro : 12), et chaque action vérifie ces contraintes avant de s'exécuter.

## Contrôles

| Touche | Action |
|---|---|
| B | Nouvelle voiture bleue à l'entrée |
| G | Nouvelle voiture grise à l'entrée |
| E | Entrée → Ascenseur |
| M | Déplacer l'ascenseur (position suivante) |
| K | Ascenseur → Garage |
| R | Garage → Ascenseur |
| A | Arrivée d'une rame de métro |
| D | Départ de la rame de métro |
| T | Ascenseur → Métro |
| Y | Métro → Ascenseur |
| S | Ascenseur → Sortie |
| V | Vider la bande de sortie |

Les mêmes actions sont aussi accessibles via les boutons affichés en bas de la fenêtre.

## Exécution

Ouvrir `de_plus_proc.pde` dans l'[éditeur Processing](https://processing.org/download) et lancer (▶). Une fenêtre de 1000×750 s'ouvre avec la simulation.

## Technique

- Rendu procédural des voitures (génération de sprite pixel par pixel, sans image externe)
- Machine à états pour la position de l'ascenseur (6 positions cycliques)
- Logique de priorité (voitures bleues) appliquée à chaque transfert entre postes
