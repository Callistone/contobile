module Controllers.Pages exposing (home)

import Env exposing (Env)
import Views.Pages
import Windsor.Conn as Conn
import Windsor.Router as Router exposing (Handler)
import Windsor.Task as Task
import Windsor.View as View


{-| Handle requests to the home page.
-}
home : Env -> Handler ctx
home { siteName } conn =
    conn
        |> Conn.render (View.html Views.Pages.home) { siteName = siteName }
        |> Task.succeed
