# Petits outils

Une page avec deux outils : un vérificateur de mot de passe et FizzBuzz.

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
