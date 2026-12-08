// Les boutons de la page : lire le champ, appeler le code de password.js et fizzbuzz.js, afficher le résultat.
document.getElementById("password-button").addEventListener("click", () => {
  const password = document.getElementById("password-input").value;
  const errors = checkPassword(password);
  const result = document.getElementById("password-result");
  if (errors.length === 0) {
    result.textContent = "Le mot de passe est valide.";
    return;
  }
  result.textContent = "Le mot de passe n'est pas valide :";
  const list = document.createElement("ul");
  for (const error of errors) {
    const item = document.createElement("li");
    item.textContent = error;
    list.appendChild(item);
  }
  result.appendChild(list);
});

document.getElementById("fizzbuzz-button").addEventListener("click", () => {
  const n = Number(document.getElementById("fizzbuzz-input").value);
  document.getElementById("fizzbuzz-result").textContent = fizzBuzz(n);
});
