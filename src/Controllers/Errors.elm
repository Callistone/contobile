module Controllers.Errors exposing (render)

{-| Render error pages.
-}

import Env exposing (Env)
import Views.Errors
import Windsor.Conn as Conn exposing (Conn, Sent)
import Windsor.Error exposing (Error(..))
import Windsor.View as View exposing (View)


{-| Render an error page given the relevant error.
-}
render : Env -> Error -> Conn () -> Sent
render env error conn =
    let
        ( status, message ) =
            case error of
                NotFound ->
                    ( 404, "Not Found" )

                BadRequest detail ->
                    ( 400, "Bad Request" )
    in
    conn
        |> Conn.putStatus status
        |> Conn.render view { siteName = env.siteName, status = status, message = message }


view : View Views.Errors.Data
view =
    View.oneOf [ View.html Views.Errors.html, View.json Views.Errors.json ]
