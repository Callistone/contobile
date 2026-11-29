module Views.Pages exposing (home)

{-| Render view markup for individual pages.
-}

import Html.String as Html exposing (Html)
import Views.Layout exposing (layout)


{-| Render the home page.
-}
home : { siteName : String } -> Html Never
home { siteName } =
    layout { siteName = siteName, title = "Home" }
        [ Html.h1 [] [ Html.text "Welcome to the Home Page!" ]
        , Html.p [] [ Html.text "Hello, world!" ]
        ]
