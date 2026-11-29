module Views.Layout exposing (layout)

import Html.String as Html exposing (Html)


{-| Render ths surrounding page HTML.
-}
layout : { siteName : String, title : String } -> List (Html Never) -> Html Never
layout { siteName, title } content =
    Html.node "html"
        []
        [ Html.node "head" [] [ Html.node "title" [] [ Html.text (siteName ++ " - " ++ title) ] ]
        , Html.node "body" [] content
        ]
