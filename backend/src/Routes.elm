module Routes exposing (routes)

import Controllers.Pages as Pages
import Env exposing (Env)
import Url.Parser exposing ((</>), s, top)
import Windsor.Router as Router exposing (Route)


routes : Env -> List (Route ())
routes env =
    [ Router.get top (Pages.home env)
    ]
