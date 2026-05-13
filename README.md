# PartyDeck - Plateforme mobile de jeux entre amis

PartyDeck est une application web mobile-first pour creer des profils, trouver des joueurs, ouvrir des salons, discuter et jouer entre amis depuis un navigateur iOS ou Android.

Le frontend est construit avec Next.js en export statique, donc publiable sur GitHub Pages. Le MVP inclus fonctionne en mode demo local avec persistance `localStorage`. Pour du vrai multijoueur entre telephones, il faut brancher un backend temps reel externe comme Firebase, Supabase ou un serveur Node.js WebSocket.

## MVP livre

- Interface PWA mobile-first compatible portrait.
- Profil joueur invité avec pseudo, avatar, age facultatif, bio, statut et statistiques.
- Accueil avec jeux disponibles, salons actifs et amis en ligne.
- Recherche de salons par nom, code, etat ou jeu.
- Recherche de joueurs par pseudo, statut ou code invitation.
- Creation de salle publique/privee avec nombre de joueurs, chat ecrit et option vocal.
- Lobby avec invitation de joueurs demo, hote, code de salle et chat ecrit.
- Jeu Undercover jouable de bout en bout : attribution des mots, tours de parole, vote, elimination, conditions de victoire.
- PWA : manifest, icone, service worker et cache de base.
- Export statique pour GitHub Pages.

Les modules Loup-Garou, Ludo, Echecs et Cartes Flash sont presents dans le catalogue et prets a etre branches comme futurs moteurs de jeu.

## Stack

- Frontend : Next.js 14, React 18, TypeScript, CSS mobile-first.
- Build statique : `next build` avec `output: "export"`.
- Persistance demo : `localStorage`.
- PWA : `apps/frontend/public/manifest.webmanifest` et `apps/frontend/public/sw.js`.

## Installation

```bash
npm install
npm run dev --workspace apps/frontend
```

L'application locale est disponible sur [http://localhost:3000](http://localhost:3000).

## Verification

```bash
npm run lint --workspace apps/frontend
npm run type-check --workspace apps/frontend
npm run build --workspace apps/frontend
```

La sortie statique est generee dans `apps/frontend/out`.

## Captures mobile

- Accueil : `docs/screenshots/partydeck-home.png`
- Partie Undercover : `docs/screenshots/partydeck-game.png`

## Publication GitHub Pages

1. Construire le frontend :

```bash
npm run build --workspace apps/frontend
```

2. Publier le contenu de `apps/frontend/out` sur GitHub Pages.

3. Si le site est publie dans un sous-chemin de depot, definir `NEXT_PUBLIC_BASE_PATH` avant le build :

```bash
set NEXT_PUBLIC_BASE_PATH=/nom-du-repo
npm run build --workspace apps/frontend
```

## Documentation

- [Configuration temps reel](./docs/realtime-backend.md)
- [Ajouter un nouveau jeu](./docs/add-a-game.md)
- [Limites connues](./docs/known-limits.md)

## Important

GitHub Pages ne fournit ni base de donnees, ni authentification, ni WebSocket, ni signalisation WebRTC. Pour respecter le cahier des charges en production, PartyDeck doit etre connecte a un service externe pour :

- authentification utilisateur ;
- profils persistants ;
- salons synchronises ;
- chat ecrit temps reel ;
- signalisation WebRTC pour le vocal ;
- moderation et signalements.
