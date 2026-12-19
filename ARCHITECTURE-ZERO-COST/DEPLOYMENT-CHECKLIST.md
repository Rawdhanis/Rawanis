# Checklist de déploiement Cloudflare Pages

Ce guide est volontairement préparatoire. **Ne pas exécuter la création du projet ni la publication sans autorisation explicite.**

## Paramètres Cloudflare Pages

| Paramètre | Valeur |
|---|---|
| Framework preset | None |
| Production branch | `architecture/rawanis-zero-cost-cloudflare` (après validation) |
| Root directory | `/` |
| Build command | `bash scripts/build-cloudflare.sh` |
| Build output directory | `dist` |
| Variables d’environnement | Aucune |
| Functions | Aucune |
| Add-ons / options payantes | Aucun |

## Contrôles avant le premier déploiement

- [ ] Vérifier que la branche choisie est bien la branche d’architecture et non `main`.
- [ ] Vérifier que la création du projet est sur le plan Free.
- [ ] Vérifier que l’écran de confirmation n’indique aucun essai payant ni option facturable.
- [ ] Exécuter le script de build et vérifier la présence des 21 pages et des 21 images.
- [ ] Tester la page d’accueil, la recherche et le filtre par région.
- [ ] Ouvrir les 21 fiches individuellement.
- [ ] Vérifier les images et les chemins réseau.
- [ ] Tester le site sur Android, tablette et ordinateur.
- [ ] Vérifier les liens e-mail/téléphone.
- [ ] Compléter le SEO et le multilingue avant annonce publique.
- [ ] Confirmer les droits d’utilisation de chaque image.
- [ ] Faire une sauvegarde du dépôt et créer un tag de version.
- [ ] Obtenir l’autorisation explicite avant de rendre l’URL publique ou d’attacher un domaine.

## Recette après déploiement autorisé

- [ ] HTTPS actif et certificat valide.
- [ ] Pas d’erreur 404 sur les pages et médias.
- [ ] Pas d’erreur JavaScript ou JSON dans la console navigateur.
- [ ] Navigation mobile utilisable.
- [ ] Pages FR/EN/AR, attributs `lang`, RTL et `hreflang` validés.
- [ ] Sitemap et robots.txt cohérents avec l’URL réelle.
- [ ] Aucune clé API, donnée secrète ou information personnelle exposée.
- [ ] Aucun formulaire ne prétend confirmer une réservation.
- [ ] Procédure de retour à la version précédente testée.

## Sauvegarde minimale

1. Télécharger une archive ZIP du dépôt après chaque version approuvée.
2. Conserver séparément les médias originaux et les preuves de licence.
3. Créer un tag Git annoté pour chaque version publique.
4. Ne pas compter sur la rétention Cloudflare comme seule sauvegarde.
