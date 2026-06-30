# joelmaarek.fr

Page d'accueil de Joël Maarek — site statique avec une scène 3D animée
(Three.js) : objets low-poly colorés (drone DJI, appareil photo, stabilisateur,
perceuse AEG, outils…) qui flottent autour du nom, avec parallaxe à la souris
et au gyroscope sur mobile.

## Structure

```
public/index.html   ← toute la page (HTML + CSS + Three.js inline)
Dockerfile          ← nginx:1.27-alpine qui sert public/
nginx.conf          ← config interne (redirect www→apex, cache, gzip)
```

Sous-domaines prévus (sur le NAS de Joël, pas dans ce repo) :
`home.joelmaarek.fr` (Home Assistant) et `photos.joelmaarek.fr` (Immich).

## Dev local

```sh
# Servir simplement le dossier public/
cd public && python3 -m http.server 8000
# → http://localhost:8000

# Ou tester l'image Docker complète :
docker build -t joelmaarek-local .
docker run --rm -p 8090:80 joelmaarek-local
# → http://localhost:8090
```

## Déploiement (VPS Swarm via vps-infra)

Hébergé sur le VPS OVH, stack `vps` (Traefik + Let's Encrypt). Voir
`vps-infra/docs/adding-a-site.md`. En résumé :

1. **DNS Cloudflare** — deux records A vers l'IP du VPS, en *DNS only* (nuage gris) :
   ```
   A   joelmaarek.fr       → <IP_VPS>
   A   www.joelmaarek.fr   → <IP_VPS>
   ```
   Les deux sont nécessaires pour que Let's Encrypt valide le challenge HTTP-01.
2. **vps-infra** — le service `joelmaarek-fr` est ajouté au `docker-compose.yml`
   (router `Host(\`joelmaarek.fr\`) || Host(\`www.joelmaarek.fr\`)`).
3. **Push** sur `main` → GHA build l'image, la push sur GHCR, puis
   `docker service update vps_joelmaarek-fr`.

Premier déploiement : pousser ce repo (le step `deploy` plantera car le service
n'existe pas encore — normal), puis push `vps-infra` pour créer le service via
`docker stack deploy`, puis re-run ce workflow.

## Édition du contenu

Tout est dans `public/index.html`. Pour ajouter un objet 3D, dupliquer une
fonction `makeXxx()` et l'ajouter au tableau `specs`. Les couleurs sont
centralisées dans l'objet `COL`.
