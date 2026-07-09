# Fullstack Gleam

## stack

- Frontend Gleam 
- Backend Gleam
- Database Sqlight

---

## dirs

```zsh
gleam new shared
gleam new client
gleam new server
```
---

## structure

```zsh
 fullstack
 ┳
 ┣─┄┄client
 ┊   ┊
 ┊   ┣─┄gleam.toml
 ┊   ┣─┄src
 ┊   ┗─┄test
 ┊
 ┣─┄┄server
 ┊   ┊
 ┊   ┣─┄gleam.toml
 ┊   ┣─┄src
 ┊   ┗─┄test
 ┊
 ┗─┄┄shared
     ┊
     ┣─┄gleam.toml
     ┣─┄src
     ┗─┄test
     
10 directories, 3 files

```
---

## deps

```zsh
gleam add lustre wisp squirrel mist envoy sqlight
gleam add gleam_erlang gleam_http
```

---
