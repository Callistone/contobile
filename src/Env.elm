module Env exposing (Env, decoder)

{-| Make environment variable data available to the application.
-}

import Json.Decode as Decode exposing (Decoder)


type alias Env =
    { siteName : String
    }


{-| Decode environment variable data from JSON.
-}
decoder : Decoder Env
decoder =
    Decode.map Env
        (optional "siteName" "Contobile")


{-| Decode an environment variable of the given name, using the fallback value if the variable is not present.
-}
optional : String -> String -> Decoder String
optional name fallback =
    Decode.maybe (Decode.field name Decode.string)
        |> Decode.map (Maybe.withDefault fallback)
