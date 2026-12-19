# RAWANIS — rapport de recette avant publication

Date de contrôle : 19 décembre 2026  
Branche examinée : `feature/rawanis-premium-evolution`  
Pull request : `#1` — brouillon, non fusionné

## 1. Contrôles effectués

| Contrôle | Résultat | Commentaire |
| --- | --- | --- |
| Préservation de la version principale | Conforme | Les ajouts de la prévisualisation sont isolés dans `RAWANIS-EVOLUTION/`. |
| Catalogue | Conforme sur les données | Le JSON contient 21 destinations : 20 internationales et la Tunisie. |
| Pages individuelles | Conforme sur l’existence | Les 21 fichiers HTML correspondant aux slugs sont présents. |
| Chemins des images | Conforme sur l’existence | Les 21 chemins du JSON correspondent à des fichiers de la branche principale. |
| Identité visuelle | Présente | Les couleurs principales sont #102B50 et #79C9F2. |
| Responsive | À vérifier visuellement | Des règles CSS mobile et ordinateur sont présentes, mais aucun rendu navigateur mobile/desktop n'a été validé dans cette recette. |
| Photos réelles | Non conforme à l'exigence | La documentation V7 du dépôt indique que les images de destination sont des illustrations générées/découpées, pas des photographies documentaires certifiées. |
| Multilingue | Partiel | Les libellés FR/EN/AR existent, mais les contenus des fiches ne sont pas intégralement traduits. Les boutons de langue de la page d'accueil ne sont pas encore reliés à un changement de langue. |
| Globe | Partiel | Le globe est un visuel SVG/CSS stylisé, pas encore un globe interactif avec destinations cliquables. |
| WordPress | Non finalisé | Le thème existant possède un type de contenu Destination et des templates, mais n'est pas encore relié aux données de la prévisualisation. |

## 2. Points à corriger dans la prévisualisation

1. Effectuer un vrai test navigateur aux largeurs mobile, tablette et ordinateur, y compris sur les pages individuelles.
2. Relier les commandes de langue de la page d'accueil et fournir des contenus réellement traduits en français, anglais et arabe, avec RTL complet.
3. Rendre les marqueurs du globe interactifs et les relier aux fiches de destination, ou présenter explicitement le globe comme un visuel décoratif.
4. Compléter les fiches : meilleure présentation, informations pratiques vérifiées, saisons, durée réaliste, idées d'itinéraires, cartes et sources.
5. Vérifier les liens, le comportement sans JavaScript, les états d'erreur du JSON, le contraste, le clavier et les lecteurs d'écran.

## 3. Vérification des images

Les 21 chemins d'images existent dans le dépôt principal, mais l'existence d'un fichier ne prouve ni qu'il s'agit d'une photo réelle, ni que sa légende représente fidèlement le lieu, ni que son utilisation commerciale est autorisée.

Avant publication, créer pour chaque image une fiche de contrôle comportant :
- destination et lieu réellement représenté ;
- source originale et auteur ;
- licence et preuve d'autorisation commerciale ;
- crédit requis ;
- date de vérification et version du fichier.

Ne pas publier les illustrations actuelles comme photographies documentaires. Pour la Tunisie, valider aussi une image qui représente réellement la destination choisie, plutôt qu'un visuel générique de marque.

## 4. État du thème WordPress existant

Le thème dans `Wordpress/` comprend déjà :
- un type de contenu personnalisé `destination` ;
- une page d'accueil, une archive et une fiche individuelle ;
- un thème responsive de base ;
- les champs WordPress standards titre, contenu, extrait et image mise en avant.

Écarts constatés :
1. La page d'accueil WordPress n'intègre pas le globe de la nouvelle prévisualisation.
2. Le thème n'importe pas les 21 entrées de `RAWANIS-EVOLUTION/destinations.json`.
3. Les champs structurés région, durée et points d'intérêt ne disposent pas encore d'une interface éditoriale dédiée.
4. Aucun mécanisme de synchronisation ou d'import contrôlé n'est installé.
5. Les filtres/recherche et les langues FR/EN/AR de la prévisualisation ne sont pas raccordés au thème.
6. Le CSS du thème référence `assets/hero-rawanis.webp`, alors que l'arborescence contrôlée contient `Wordpress/hero-rawanis.webp` et pas ce sous-dossier `assets/` : le chemin du visuel héro doit être corrigé dans une nouvelle version du thème.
7. L'installation WordPress réelle, les permaliens, les médias, les menus et les fiches n'ont pas été testés sur une instance WordPress.

## 5. Conditions de recette WordPress

- Créer une instance de préproduction WordPress distincte du site public.
- Installer une nouvelle version du thème sans écraser le thème actuellement actif.
- Ajouter les champs structurés et une procédure d'import idempotente (ne pas créer de doublons lors d'un second import).
- Importer les 21 fiches avec leurs images validées dans la médiathèque WordPress.
- Vérifier l'archive, les fiches, les permaliens, la recherche, les langues, le RTL et les appareils.
- Tester les sauvegardes, la sécurité, les formulaires et la délivrabilité des demandes.
- Effectuer une recette fonctionnelle et éditoriale, puis seulement préparer la mise en production.

## 6. Accès nécessaires pour terminer l'intégration

L'intégration ne peut pas être considérée comme finalisée depuis le seul dépôt GitHub. Il faudra un accès de préproduction WordPress (ou une sauvegarde exportable du site), la version de PHP/WordPress utilisée, et la confirmation des extensions multilingues déjà installées. Ne pas envoyer de mot de passe dans une conversation ; utiliser un accès temporaire et sécurisé si nécessaire.

## 7. Décision de publication

**Ne pas fusionner et ne pas publier à ce stade.**

La prévisualisation constitue une base de travail. Les photographies, le test visuel réel, les traductions complètes et le raccordement WordPress sont des critères bloquants avant publication.
