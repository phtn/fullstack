# COMPILATION

**Gleam *is* a compiled language.** What makes it unusual is **what it compiles to.**

Unlike C, Go, or Rust, which compile directly to machine code, Gleam compiles to another platform's executable format.

Currently, Gleam has two compilation targets:

1. **Erlang**
2. **JavaScript**

Think of it like this:

```text
Gleam Source
      │
      ├──────────────┐
      │              │
      ▼              ▼
 Erlang code     JavaScript
      │              │
      ▼              ▼
     BEAM      Node.js / Browser
```

So when you write

```gleam
pub fn add(a, b) {
  a + b
}
```

it doesn't execute directly.

The compiler translates it.

For the JavaScript target, you'll get something conceptually like:

```js
export function add(a, b) {
  return a + b;
}
```

For the Erlang target, you'll get Erlang modules that the BEAM VM executes.

---

## It's similar to TypeScript

You're already familiar with this idea.

```text
TypeScript
      │
      ▼
JavaScript
      │
      ▼
Node / Browser
```

TypeScript is compiled (or more precisely, transpiled) into JavaScript.

Gleam is also compiled, but it has **multiple backends**.

```text
Gleam
      │
      ├──► JavaScript
      │
      └──► Erlang
```

The compiler chooses the target based on your project configuration.

---

## Compare with Go

Go:

```text
Go
   │
   ▼
Machine Code
   │
   ▼
CPU
```

There is no runtime like Node or the BEAM involved. The output is a native executable.

---

## Compare with Rust

```text
Rust
   │
   ▼
LLVM
   │
   ▼
Machine Code
```

Again, native binaries.

---

## Compare with Java

```text
Java
   │
   ▼
Bytecode
   │
   ▼
JVM
```

Java compiles to JVM bytecode.

The JVM then executes it.

---

## Compare with C#

```text
C#
   │
   ▼
IL
   │
   ▼
.NET CLR
```

---

## Compare with Gleam

```text
Gleam
   │
   ├────────► Erlang
   │             │
   │             ▼
   │           BEAM
   │
   └────────► JavaScript
                 │
                 ▼
         Node / Browser
```

So the runtime depends on the compilation target.

---

## Why doesn't Gleam have its own runtime?

This is actually one of its biggest strengths.

Instead of inventing a new virtual machine, Gleam leverages mature ecosystems:

* **BEAM** gives you decades of work on concurrency, fault tolerance, hot code upgrades, and distributed systems.
* **JavaScript** gives you access to Node.js and the browser ecosystem.

The Gleam team focuses on making the language excellent rather than building and maintaining an entirely new runtime.

---

## A helpful mental model

Think of Gleam as a language with **multiple "accents."**

You write one language:

```gleam
pub fn greet(name) {
  "Hello " <> name
}
```

Then you ask the compiler:

> "Speak Erlang."

or

> "Speak JavaScript."

The meaning stays the same, but the emitted code changes to suit the environment.

That's why Gleam can power a BEAM service one day and a JavaScript library the next, while you continue writing idiomatic Gleam.
