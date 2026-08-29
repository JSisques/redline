export class InvalidNumberError extends Error {
  constructor(label: string, received: string) {
    super(`expected a finite number for ${label}, received "${received}"`);
    this.name = "InvalidNumberError";
  }
}

export function add(a: number, b: number): number {
  return a + b;
}

export function parseNumber(label: string, raw: string): number {
  const value = Number(raw);
  if (raw.trim() === "" || Number.isNaN(value) || !Number.isFinite(value)) {
    throw new InvalidNumberError(label, raw);
  }
  return value;
}
