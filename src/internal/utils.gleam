import gleam/http
import gleam/io
import gleam/list
import gleam/string
import wisp.{type Request}

pub fn log_req(req: Request) {

  let method = http.method_to_string(req.method)
  let path = req.path

  let headers = req.headers
    |> list.flat_map(fn(h) {
      let #(k, v) = h
      [k, v]
    })
    |> list.map(fn(h) { "  " <> h })
    |> string.join("\n")

    io.println(
    method <> " " <> path <> "\n"
    <> "Headers:\n"
    <> headers
  )
}
