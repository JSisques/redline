import { add, parseNumber, InvalidNumberError } from "./add.js";

const [rawA, rawB] = process.argv.slice(2);

if (rawA === undefined || rawB === undefined) {
  console.error("usage: redline-add <a> <b>");
  process.exit(1);
}

try {
  const a = parseNumber("a", rawA);
  const b = parseNumber("b", rawB);
  console.log(String(add(a, b)));
} catch (err) {
  if (err instanceof InvalidNumberError) {
    console.error(err.message);
    process.exit(1);
  }
  throw err;
}
