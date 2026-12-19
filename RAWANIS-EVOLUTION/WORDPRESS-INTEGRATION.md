# RAWANIS — préparation de l’intégration WordPress

Cette évolution est une prévisualisation front-end additive. Elle ne modifie aucun fichier de la version existante.

## Architecture proposée

- Le type de contenu WordPress `destination` reste la source éditoriale des fiches.
- Chaque fiche doit conserver : titre, résumé, description, région, durée indicative, points d’intérêt, image mise en avant et slug.
- La page d’accueil WordPress doit reprendre la composition visuelle de `index.html`.
- Les destinations doivent être chargées depuis WordPress (boucle WP_Query ou API REST) et non depuis le fichier JSON statique lorsque le CMS sera activé.
- Les langues FR / EN / AR nécessiteront une stratégie éditoriale multilingue (plugin ou champs traduits) et un contrôle RTL pour l’arabe.

## Correspondance des champs

| Prévisualisation | WordPress |
| --- | --- |
| name | post_title |
| intro | post_excerpt |
| description | post_content |
| slug | post_name |
| image | featured image |
| region | champ personnalisé |
| duration | champ personnalisé |
| highlights | champ personnalisé répétable ou bloc |

## Étapes avant mise en production

1. Installer WordPress sur un hébergement PHP/MySQL et activer une copie du thème dans un environnement de test.
2. Vérifier le type de contenu Destination déjà déclaré dans le thème.
3. Ajouter les champs structurés manquants et un mécanisme d’import contrôlé des 21 fiches.
4. Importer les images uniquement après validation de leur origine, licence, crédits et correspondance réelle avec chaque destination.
5. Reproduire les contrôles de recherche, filtres, langues et affichage responsive dans le thème.
6. Tester les permaliens, les pages individuelles, les métadonnées SEO, l’accessibilité et les performances.
7. Faire une sauvegarde complète et une recette sur un site de préproduction avant toute mise en ligne.

## Médias et transparence

Les fichiers images déjà présents dans le dépôt sont décrits dans la documentation actuelle comme des visuels d’illustration, pas comme des photographies documentaires certifiées. La prévisualisation les réutilise comme éléments provisoires afin de ne pas prétendre qu’ils sont des photos réelles. Remplacer chaque image par une photographie réellement représentative, dont les droits commerciaux et les crédits sont vérifiés.

## Fonctionnalités et limites

La prévisualisation comprend le catalogue, les filtres par région, la recherche, les 21 fiches, les liens de contact et un globe graphique léger en SVG/CSS. Les formulaires et demandes de voyage ne confirment aucune réservation. Le raccordement WordPress, la gestion des demandes côté serveur, les comptes, paiements, disponibilités et intégrations partenaires restent des étapes ultérieures.
