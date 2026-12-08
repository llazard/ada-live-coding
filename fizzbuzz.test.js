const { fizzBuzz } = require("./fizzbuzz");

describe("fizzBuzz", () => {
  test("returns Fizz for a multiple of 3", () => {
    expect(fizzBuzz(3)).toBe("Fizz");
    expect(fizzBuzz(9)).toBe("Fizz");
  });

  test("returns Buzz for a multiple of 5", () => {
    expect(fizzBuzz(5)).toBe("Buzz");
    expect(fizzBuzz(10)).toBe("Buzz");
  });

  test("returns FizzBuzz for a multiple of 15", () => {
    expect(fizzBuzz(15)).toBe("FizzBuzz");
    expect(fizzBuzz(30)).toBe("FizzBuzz");
  });

  test("returns the number itself otherwise, as text", () => {
    expect(fizzBuzz(1)).toBe("1");
    expect(fizzBuzz(7)).toBe("7");
  });
});
