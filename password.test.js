const { checkPassword } = require("./password");

describe("checkPassword", () => {
  test("accepts a valid password", () => {
    expect(checkPassword("Bonjour2026!!")).toEqual([]);
  });

  test("accepts a password of exactly 12 characters", () => {
    expect(checkPassword("Bonjour2026!")).toEqual([]);
  });

  test("rejects a password shorter than 12 characters", () => {
    expect(checkPassword("Bonj2026!")).toContain("Au moins 12 caractères");
  });

  test("rejects a password without a letter", () => {
    expect(checkPassword("123456789012!")).toEqual(["Au moins une lettre"]);
  });

  test("rejects a password without a digit", () => {
    expect(checkPassword("BonjourMonde!")).toEqual(["Au moins un chiffre"]);
  });

  test("rejects a password without a special character", () => {
    expect(checkPassword("Bonjour202612")).toEqual(["Au moins un caractère spécial"]);
  });

  test("rejects a password with a space", () => {
    expect(checkPassword("Bonjour 2026!")).toEqual(["Aucun espace"]);
  });

  test("lists every error at once", () => {
    expect(checkPassword("bonjour")).toEqual([
      "Au moins 12 caractères",
      "Au moins un chiffre",
      "Au moins un caractère spécial",
    ]);
  });
});
