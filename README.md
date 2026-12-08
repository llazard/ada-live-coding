# Petits outils

Une page avec deux outils : un vérificateur de mot de passe et FizzBuzz.

## Les étapes

1. Clone le dépôt sur ton ordinateur, prends connaissance du projet et crée une branche pour la session de live coding.
2. La page : modifie le HTML et le CSS selon ce que je te demande.
3. Le vérificateur de mot de passe a des erreurs. Lance les tests et corrige le code.
4. FizzBuzz : seuls les tests ont été codés. Enlève l'alerte et écris l'algorithme à la place.

**Remarque** : pendant l'exercice, pense à voix haute : dis tout ce que tu fais ou veux faire.

## Installer

Il faut Node.js. Dans le dossier du projet :

```bash
npm install
```

## Lancer

- **La page** : ouvrir `index.html` dans un navigateur.
- **Les tests** : `npm test` pour tous ; `npm run test:password` pour le vérificateur de mot de passe ; `npm run test:fizzbuzz` pour FizzBuzz.

## Les fichiers

| Fichier | Contenu |
|---|---|
| `index.html` | la page |
| `style.css` | son style |
| `app.js` | les boutons de la page : ils appellent le code et affichent le résultat |
| `password.js` | le vérificateur de mot de passe : `checkPassword` |
| `password.test.js` | ses tests |
| `fizzbuzz.js` | FizzBuzz : `fizzBuzz` |
| `fizzbuzz.test.js` | ses tests |
| `sql/02-init-team.sql` | la base SQL : les clubs (`team`) et leurs joueurs (`player`), à charger dans un éditeur SQLite |
