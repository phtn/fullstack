
# Build the INTUITION this way:

**TypeScript:** “I shape objects and guard runtime chaos.”
**Gleam:** “I model every possible state so chaos has no doorway.” 🧪

Core mindset shifts:

1. **Stop thinking in objects. Think in data shapes.**
   TS often starts with interfaces/classes. Gleam starts with custom types:

```gleam
type User {
  Guest
  Member(id: Int, name: String)
  Admin(id: Int, name: String)
}
```

This replaces a lot of `role: "admin" | "member"` logic.

2. **Stop using `null`, `undefined`, and exceptions as fog machines.**
   In Gleam, failure is usually explicit with `Result` or `Option`, and handled through pattern matching. Gleam’s tour shows `Result` is commonly handled with `case`, `result` helpers, or `use` expressions. ([The Gleam Language Tour][1])

```gleam
case find_user(id) {
  Ok(user) -> render_user(user)
  Error(NotFound) -> render_404()
}
```

3. **Pattern matching is your new `if`, `switch`, and type guard.**

```gleam
case user {
  Guest -> "Please sign in"
  Member(_, name) -> "Welcome " <> name
  Admin(_, name) -> "Welcome boss " <> name
}
```

The compiler checks that you handled every shape. This is the delicious part.

4. **Pipelines replace method-chaining brain.**

TS:

```ts
users.filter(isActive).map(toName).join(", ")
```

Gleam-ish instinct:

```gleam
users
|> list.filter(is_active)
|> list.map(to_name)
|> string.join(", ")
```

Same river, cleaner banks.

5. **Concurrency is not `Promise.all` first. It is processes and messages.**
   Gleam runs on the BEAM, so for backend systems you eventually think in actors, supervised processes, and fault tolerance. The official OTP package focuses on type-safe actors, messages, supervisors, and BEAM compatibility. ([GitHub][2])

The learning path I’d use coming from TS:

**Week 1:** syntax, records, lists, custom types, pattern matching.
**Week 2:** `Result`, `Option`, decoding JSON, errors.
**Week 3:** build a small HTTP API.
**Week 4:** learn actors/OTP only after you feel normal writing pure Gleam.

Best mental shortcut:

> TypeScript helps you survive JavaScript.
> Gleam helps you avoid entire categories of mistakes before the program breathes.

Start by porting small TS utilities into Gleam: validators, parsers, state machines, and API response mappers. Gleam shines hardest when your domain has clear states and failure paths.

[1]: https://tour.gleam.run/everything/?utm_source=chatgpt.com "Everything! - The Gleam Language Tour"
[2]: https://github.com/gleam-lang/otp?utm_source=chatgpt.com "gleam-lang/otp: 📫 Fault tolerant multicore programs with ..."


Pattern matching is arguably **the** feature to master in Gleam. Once it clicks, you'll find yourself writing less code while handling more cases correctly.

Let's dissect this piece by piece.

```gleam
case user {
  Guest -> "Please sign in"
  Member(_, name) -> "Welcome " <> name
  Admin(_, name) -> "Welcome boss " <> name
}
```

---

# `case`

Think of `case` as a supercharged `switch`.

In TypeScript you might write:

```ts
switch (user.role) {
  case "guest":
    return "Please sign in"
  case "member":
    return `Welcome ${user.name}`
  case "admin":
    return `Welcome boss ${user.name}`
}
```

The difference is that Gleam isn't switching on a single property.

It is matching **the entire structure**.

---

# `Guest`

Suppose this type exists:

```gleam
type User {
  Guest
  Member(id: Int, name: String)
  Admin(id: Int, name: String)
}
```

These are called **constructors**.

They are like different "shapes" a value can have.

```
User
├── Guest
├── Member(Int, String)
└── Admin(Int, String)
```

If

```gleam
let user = Guest
```

then

```gleam
Guest -> ...
```

matches immediately.

---

# `Member(_, name)`

This means

> If this value is a Member,
> ignore the first value,
> bind the second value to `name`.

Imagine

```gleam
let user = Member(42, "Alice")
```

Then

```gleam
Member(_, name)
```

becomes

```
Member(42, "Alice")
       ↑      ↑
       _    name
```

So

```
name == "Alice"
```

---

# `_`

The underscore is a wildcard.

It means

> I don't care.

Example

```gleam
Member(_, name)
```

Ignore the id.

If you wanted both

```gleam
Member(id, name)
```

Now you have

```
id
name
```

available.

---

# `->`

Means

> if this pattern matches,
> evaluate this expression.

```
pattern -> expression
```

Think

```
IF
    this shape
THEN
    do this
```

---

# `<>`

This is string concatenation.

```gleam
"Hello " <> name
```

If

```
name = "Alice"
```

Result

```
Hello Alice
```

Equivalent TS

```ts
"Hello " + name
```

or

```ts
`Hello ${name}`
```

---

# Every branch returns a value

Notice there are no `return`s.

```gleam
let message =
  case user {
    Guest -> "Please sign in"
    Member(_, name) -> "Welcome " <> name
    Admin(_, name) -> "Welcome boss " <> name
  }
```

The entire `case` expression evaluates to a string.

---

# Matching actual values

Patterns don't have to be constructors.

```gleam
case number {
  0 -> "zero"
  1 -> "one"
  _ -> "many"
}
```

Like

```ts
switch(number)
```

except safer.

---

# Matching tuples

Suppose

```gleam
let point = #(5, 10)
```

Then

```gleam
case point {
  #(0, 0) -> "origin"
  #(x, 0) -> "x axis"
  #(0, y) -> "y axis"
  #(x, y) -> "somewhere"
}
```

Notice how values are unpacked automatically.

---

# Matching lists

```gleam
case numbers {
  [] ->
    "empty"

  [first] ->
    "one element"

  [first, second] ->
    "two elements"

  [first, ..rest] ->
    "many"
}
```

Imagine

```
[1,2,3,4]
```

becomes

```
first = 1
rest = [2,3,4]
```

The `..` operator means "the remainder of the list."

---

# Matching `Result`

This is one you'll use constantly.

```gleam
type Result(a, e) {
  Ok(a)
  Error(e)
}
```

Suppose

```gleam
let result = Ok("Alice")
```

Then

```gleam
case result {
  Ok(name) ->
    "Hello " <> name

  Error(_) ->
    "Something went wrong"
}
```

Instead of

```ts
if (result.ok) {
   ...
} else {
   ...
}
```

the compiler forces you to think about both cases.

---

# Nested matching

Imagine

```gleam
Ok(Member(1, "Alice"))
```

You can unpack everything at once.

```gleam
case result {
  Ok(Member(_, name)) ->
    "Welcome " <> name

  Ok(Guest) ->
    "Please sign in"

  Error(_) ->
    "Oops"
}
```

This is where pattern matching starts to feel almost like opening nested boxes in a single motion.

---

# Guards

Sometimes the shape isn't enough.

```gleam
case age {
  age if age >= 18 -> "Adult"
  _ -> "Minor"
}
```

Pattern matches first.

Guard checks second.

---

# Why it's so powerful

In TypeScript, you often write code that first **checks** a value, then **extracts** it:

```ts
if (user.type === "member") {
    const name = user.name;
    ...
}
```

These are two separate operations.

In Gleam, matching and extraction happen simultaneously:

```gleam
Member(_, name) -> ...
```

There is no separate "check" and "read." If the pattern matches, the variables are already bound. That fusion of **verification and deconstruction** is what makes pattern matching feel so expressive. Once you start modeling your data with custom types, you naturally begin asking, "What shapes can this value take?" rather than "Which property should I inspect?" That shift is at the heart of idiomatic Gleam.
