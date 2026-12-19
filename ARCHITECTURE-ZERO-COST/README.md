# RAWANIS — architecture gratuite et déploiement statique

**Branche de travail :** `architecture/rawanis-zero-cost-cloudflare`  
**Base :** `feature/rawanis-premium-evolution` au commit `2e21b000d8dfd52643f29354058c8a92008b324d`  
**État :** préparation uniquement — aucun déploiement, aucun domaine connecté, aucune fusion.

## 1. Décision d’architecture

Pour respecter le budget strict de **0 DT/an**, le meilleur premier palier est un site statique HTML/CSS/JavaScript hébergé sur **Cloudflare Pages Free**, avec une adresse `*.pages.dev` et HTTPS géré par la plateforme.

Le site public ne dépendra pas d’un serveur PHP, d’une base MySQL, d’une API externe, d’une clé secrète ou d’un service payant. Le catalogue sera fourni comme données JSON versionnées avec le code.

Le thème WordPress déjà présent dans le dépôt est conservé. Il reste une piste d’évolution CMS, mais WordPress auto-hébergé nécessite un hébergement PHP/MySQL et des sauvegardes : aucun hébergement WordPress de production gratuit, durable et garanti n’est présumé ici.

## 2. Préservation du dépôt

- Cette branche est créée à partir du commit de la branche de prévisualisation, sans modifier cette branche.
- La branche `main` reste intacte.
- La PR #1 reste ouverte, en brouillon et non fusionnée.
- Les fichiers existants sont conservés ; les nouveaux éléments d’architecture sont ajoutés dans ce dossier et `scripts/`.
- Aucun workflow GitHub Actions ne publie automatiquement le site.
- La création d’un projet Cloudflare et toute publication restent à faire séparément, après autorisation explicite.

## 3. Architecture cible

```
Visiteur
  |
  | HTTPS
  v
Cloudflare Pages Free (CDN mondial)
  |
  +-- index.html
  +-- 21 fiches HTML
  +-- app.js + style.css
  +-- destinations.json
  +-- Assets/Destinations/*.webp
  |
  +-- Aucun serveur applicatif requis pour le premier lancement
```

**Source de vérité :** GitHub.  
**Publication :** Cloudflare Pages, depuis une branche de production choisie explicitement.  
**Contenus :** catalogue statique, facilement exportable vers un CMS ultérieur.  
**Contact :** liens e-mail/téléphone ; ils ne constituent pas une réservation confirmée.

Le script `scripts/build-cloudflare.sh` assemble le site dans `dist/` sans modifier les sources. Il copie la prévisualisation et le dossier d’images afin de préserver les chemins d’images actuels `../Assets/Destinations/...`.

## 4. Comparaison des solutions

| Solution | Gratuité et accès public | Limites déterminantes | Décision |
|---|---|---|---|
| **Cloudflare Pages Free** | $0, URL `pages.dev`, HTTPS, CDN ; demandes de fichiers statiques gratuites et illimitées | 500 builds/mois, 1 build simultané, 20 000 fichiers/site, 25 MiB/fichier, 100 domaines personnalisés/projet ; déploiements conservés 30 jours sauf les 100 plus récents et la production courante | **Recommandé** pour ce site statique |
| WordPress.com Free | $0 sans date d’expiration, hébergement et SSL gérés, sous-domaine WordPress | 1 GB, publicité WordPress.com, pas de domaine personnalisé sur Free, pas d’installation de plugins ; personnalisation limitée | Trop limité pour le thème et les extensions RAWANIS |
| WordPress.org auto-hébergé | Logiciel libre | Nécessite un hébergeur PHP/MySQL, mises à jour, sauvegardes et sécurité ; le logiciel gratuit ne rend pas le serveur gratuit | À réintroduire quand un hébergement fiable sera financé |
| GitHub Pages | $0, HTTPS et domaine personnalisé possibles | GitHub interdit l’usage de Pages comme hébergement gratuit d’un site principalement destiné à une activité commerciale, aux transactions ou à un SaaS | Écarté pour RAWANIS |
| Netlify Free | $0, domaine personnalisé/SSL et CDN annoncés | 300 crédits/mois ; déploiements, bande passante, requêtes et fonctions consomment le quota. Une limite mensuelle peut interrompre les opérations jusqu’au cycle suivant | Alternative possible, mais quota à surveiller |

### Points de vigilance Cloudflare

- Les requêtes de fichiers statiques sont annoncées gratuites et illimitées. Ne pas ajouter de Pages Functions au premier lancement : elles ont un quota distinct.
- La limite de 25 MiB s’applique à chaque fichier individuel ; les visuels actuels sont très en dessous de cette limite dans le relevé de dépôt.
- Le plafond de 20 000 fichiers est largement supérieur aux besoins actuels du catalogue.
- Les builds sont limités à 500 par mois et à un build simultané.
- Les versions de déploiement ne remplacent pas une sauvegarde : après 30 jours, les anciennes versions sont supprimées, sauf les 100 plus récentes et la version de production courante.
- Cloudflare fournit une URL `pages.dev`. Le domaine `rawanis.com` n’est gratuit que s’il est déjà détenu et renouvelé par le propriétaire ; l’achat ou le renouvellement d’un domaine n’est pas inclus.
- Le plan gratuit n’offre pas de garantie contractuelle de disponibilité de niveau professionnel. Ne pas promettre un SLA.
- Ne jamais collecter de numéros de carte bancaire ou de données de paiement sur cette architecture gratuite. Aucun paiement en ligne n’est prévu.

## 5. État actuel des fonctionnalités

### Présentes dans la base de travail

- Identité visuelle bleu nuit `#102B50` et bleu ciel `#79C9F2`.
- Page d’accueil avec présentation graphique du globe.
- Catalogue JSON de 21 destinations (20 internationales + Tunisie).
- 21 fichiers HTML de destination.
- Recherche et filtre par région côté navigateur.
- Liens de contact par e-mail/téléphone.
- Règles CSS responsive de base et prise en compte de `prefers-reduced-motion`.
- Visuels WebP déjà présents dans le dépôt.

### À terminer avant d’appeler le site « prêt à publier »

- Vérifier les chemins d’images et les liens sur la sortie `dist/`.
- Corriger le chargement des données et afficher un message d’erreur accessible.
- Compléter les métadonnées SEO, titres/descriptions par page, Open Graph, canonical et sitemap.
- Relier les boutons de langue sur la page d’accueil.
- Traduire réellement toutes les fiches en français, anglais et arabe ; le sélecteur actuel ne traduit pas encore tous les contenus.
- Mettre en place un RTL arabe complet, y compris navigation, grilles, icônes, formulaires et ordre de lecture.
- Tester les largeurs mobile/tablette/ordinateur, clavier, contraste, lecteur d’écran et navigation sans JavaScript.
- Valider les droits, crédits et correspondances des images. Les images actuelles sont des visuels d’illustration, pas des photographies documentaires certifiées.
- Vérifier l’exactitude des informations de destination et les mentions légales/contact avant publication.
- Effectuer une recette sur l’URL de prévisualisation Cloudflare après autorisation de créer le projet.

## 6. WordPress et évolution CMS

Le thème `Wordpress/` existant reste conservé. À terme, WordPress auto-hébergé peut devenir le back-office éditorial et alimenter le site via export statique ou API.

Modèle de contenu recommandé pour chaque destination :
- identifiant stable et slug ;
- nom et résumé traduits FR/EN/AR ;
- description longue traduite ;
- région, durée indicative et points d’intérêt ;
- galerie et crédits/licences des médias ;
- métadonnées SEO par langue ;
- date de dernière vérification et source des informations.

Prévoir une couche d’accès aux données dans le front-end afin que le catalogue puisse passer du JSON statique à une API WordPress sans réécrire les composants de présentation.

## 7. Réservation : évolution par étapes

**Étape gratuite initiale :** formulaire de demande non transactionnel ou lien e-mail. Le visiteur demande une proposition ; RAWANIS répond manuellement. Le formulaire doit être clairement présenté comme une demande, pas comme une réservation confirmée.

**Étape future :** disponibilité, devis, dossier client et suivi des demandes nécessitent un back-end sécurisé, une base de données, une protection anti-spam, des sauvegardes et une politique de confidentialité. Ces éléments ne sont pas inclus dans le déploiement statique et ne doivent pas être simulés comme s’ils fonctionnaient.

**Paiement :** hors périmètre du plan gratuit proposé. Ne pas collecter de données bancaires sur le site.

## 8. Sécurité, sauvegardes et continuité

- Dépôt GitHub comme copie source versionnée ; conserver une copie locale/export ZIP périodique.
- Créer un tag de version avant chaque mise en production.
- Exporter régulièrement le dépôt complet et conserver les fichiers de médias originaux avec leurs licences.
- Activer l’authentification à deux facteurs sur les comptes GitHub et Cloudflare.
- Ne jamais stocker de mots de passe, jetons ou clés API dans Git.
- Utiliser des en-têtes HTTP de sécurité raisonnables via `_headers`.
- Garder le premier site purement statique ; pas de collecte de données personnelles ni de fonctions serveur sans analyse de confidentialité et de sécurité.
- Tester une restauration depuis une archive Git avant lancement.
- Cloudflare conserve l’historique de déploiements selon ses limites ; ce n’est pas une sauvegarde indépendante.

## 9. SEO et multilingue

Structure cible recommandée :
- `/fr/` pour le français ;
- `/en/` pour l’anglais ;
- `/ar/` pour l’arabe, avec `dir="rtl"` ;
- URLs de destination stables et balises `hreflang` réciproques ;
- `title`, `meta description`, canonical, Open Graph et données structurées pertinentes ;
- `robots.txt` et sitemap XML générés pour le domaine final ;
- images compressées, dimensions déclarées, lazy-loading hors image principale et textes alternatifs descriptifs.

Cette structure multilingue est une cible à développer ; elle n’est pas encore intégralement opérationnelle dans la prévisualisation existante.

## 10. Déploiement — quand l’autorisation sera donnée

1. Créer/ouvrir un compte Cloudflare Free ; ne sélectionner aucun add-on payant.
2. Dans Workers & Pages, créer un projet Pages relié au dépôt GitHub RAWANIS.
3. Choisir la branche de production explicitement ; ne pas choisir `main` par défaut. La branche préparée est `architecture/rawanis-zero-cost-cloudflare`.
4. Configuration de build :
   - Framework preset : None
   - Root directory : `/`
   - Build command : `bash scripts/build-cloudflare.sh`
   - Build output directory : `dist`
5. Vérifier le résumé avant de confirmer la création/déploiement.
6. Tester l’URL `pages.dev` en HTTPS, les 21 fiches, les images, la recherche et le filtre.
7. Corriger les anomalies, refaire la recette, puis décider de la publication publique.
8. Ne connecter `rawanis.com` que si le propriétaire confirme qu’il le détient déjà et autorise le changement DNS.

**Important :** ce dépôt ne contient aucun compte Cloudflare, aucun jeton et aucun domaine. Cette documentation prépare les étapes mais ne crée ni compte ni site en ligne.

## 11. Migration future vers un hébergement professionnel

1. Exporter le dépôt Git et les médias, puis réaliser une sauvegarde complète.
2. Choisir un hébergement PHP/MySQL administré ou un hébergement applicatif adapté.
3. Installer WordPress et importer les 21 destinations avec un import idempotent.
4. Vérifier les URLs, les traductions, les médias, les redirections et les métadonnées SEO.
5. Mettre en place sauvegardes automatiques indépendantes, mises à jour, pare-feu, anti-spam et supervision.
6. Tester le nouvel hébergement sur un sous-domaine de préproduction.
7. Réduire le TTL DNS avant le basculement, effectuer une recette finale et basculer le domaine avec autorisation.
8. Conserver l’ancien site statique en secours jusqu’à validation complète.

La migration ne nécessite pas de réécrire le catalogue : les données JSON sont conçues pour être importées dans les champs WordPress.

## 12. Références officielles vérifiées le 19 décembre 2026

- Cloudflare Pages — limites : https://developers.cloudflare.com/pages/platform/limits/
- Cloudflare Pages — tarification des requêtes statiques et Functions : https://developers.cloudflare.com/pages/functions/pricing/
- Cloudflare Pages — intégration Git : https://developers.cloudflare.com/pages/configuration/git-integration/
- Cloudflare Pages — domaines personnalisés : https://developers.cloudflare.com/pages/configuration/custom-domains/
- Cloudflare Pages — déploiement HTML statique : https://developers.cloudflare.com/pages/framework-guides/deploy-anything/
- WordPress.com — offre gratuite : https://wordpress.com/free/
- WordPress.com — comparaison des offres : https://wordpress.com/pricing/
- GitHub Pages — limites et restrictions : https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits
- Netlify — offres : https://www.netlify.com/pricing/
