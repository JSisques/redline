import { describe, expect, it } from "vitest";
import { add, parseNumber, InvalidNumberError } from "../src/add.js";

describe("add", () => {
  it("suma dos positivos", () => {
    expect(add(2, 3)).toBe(5);
  });

  it("suma dos negativos", () => {
    expect(add(-2, -3)).toBe(-5);
  });

  it("suma decimales", () => {
    expect(add(0.1, 0.2)).toBeCloseTo(0.3);
  });
});

describe("parseNumber", () => {
  it("parsea un número válido", () => {
    expect(parseNumber("a", "42")).toBe(42);
  });

  it("lanza InvalidNumberError con un string no numérico", () => {
    expect(() => parseNumber("a", "abc")).toThrow(InvalidNumberError);
  });

  it("lanza InvalidNumberError con un string vacío", () => {
    expect(() => parseNumber("a", "")).toThrow(InvalidNumberError);
  });
});
