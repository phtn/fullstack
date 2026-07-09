import internal/utils
import gleam/erlang/process
import mist
import wisp/wisp_mist
import wisp.{type Request, type Response}


pub fn handler(req: Request) -> Response {
  echo req as "HTTP Request"
  utils.log_req(req)
  wisp.ok()
  |> wisp.string_body("Hello, Motherfuckers!")
}


pub fn main() -> Nil {
  let assert Ok(_) = wisp_mist.handler(handler, "secret")
  |> mist.new
  |> mist.port(8080)
  |> mist.start()

  process.sleep_forever()
}
