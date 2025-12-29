import { describe, it } from "node:test";
import assert from "node:assert";
import { greet, add } from "./example.js";

describe("greet", () => {
  it("should return greeting with name", () => {
    assert.strictEqual(greet("World"), "Hello, World!");
  });
});

describe("add", () => {
  it("should add two numbers", () => {
    assert.strictEqual(add(2, 3), 5);
  });
});
