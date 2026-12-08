// Exercice 1 : le vérificateur de mot de passe.
// Renvoie la liste des erreurs ; une liste vide veut dire que le mot de passe est valide.
function checkPassword(password) {
  const errors = [];
  let hasLetter = false;
  let hasSpecial = false;
  let hasSpace = false;
  for (const c of password) {
    if (isLetter(c)) {
      hasLetter = true;
    } else if (isSpace(c)) {
      hasSpace = true;
    } else if (!isDigit(c)) {
      hasSpecial = true;
    }
  }
  if (password.length <= 12) {
    errors.push("Au moins 12 caractères");
  }
  if (!hasLetter) {
    errors.push("Au moins une lettre");
  }
  if (!hasSpecial) {
    errors.push("Au moins un caractère spécial");
  }
  if (hasSpace) {
    errors.push("Aucun espace");
  }
  return errors;
}

function isLetter(c) {
  return c.toLowerCase() !== c.toUpperCase();
}

function isDigit(c) {
  return c >= "0" && c <= "9";
}

function isSpace(c) {
  return c.trim() === "";
}

// Pour les tests (Jest) ; dans le navigateur, cette ligne ne fait rien.
if (typeof module !== "undefined") module.exports = { checkPassword };
