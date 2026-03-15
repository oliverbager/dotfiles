local in_mathzone = function()
    return vim.fn['vimtex#syntax#in_mathzone']() == 1
end

return {
    -- generic snippet
    s({trig="beg", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{<>}
	        <>
	    \end{<>}<>
	    ]],
	    { i(1), i(2), rep(1), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="defi", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{defi}[<>]\label{defi:<>}
	        <>
	    \end{defi}<>
	    ]],
	    { i(1), i(2), i(3), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="theo", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{theo}\label{theo:<>}
	        <>
	    \end{theo}<>
	    ]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="prop", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{prop}\label{prop:<>}
	        <>
	    \end{prop}<>
	    ]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="lemm", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{lemm}\label{lemm:<>}
	        <>
	    \end{lemm}<>
	    ]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="corr", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
	    \begin{corr}\label{corr:<>}
	        <>
	    \end{corr}<>
	    ]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="dm", snippetType="autosnippet", condition = conds.line_begin },
        fmt(
	    [[
        \[
	           <>
        \]<>
        ]],
	    { i(1), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="mk", snippetType="autosnippet", wordTrig = true },
        fmt(
	    [[$<>$<>]],
	    { i(1), i(0) },
	    { delimiters = "<>" }
        )
    ),

    -- math snippets
    s({trig="tt", snippetType="autosnippet", condition = in_mathzone, wordTrig = false},
        fmt(
        [[\text{<>}<>]], 
        { i(1), i(0) }, 
        { delimiters = "<>" }
        )
    ),

    s({trig=";a", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\alpha"),}
    ),

    s({trig=";b", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\beta"),}
    ),

    s({trig=";g", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\gamma"),}
    ),

    s({trig=";l", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\lambda"),}
    ),

    s({trig=";T", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\Theta"),}
    ),

    s({trig=";O", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\Omega"),}
    ),

    s({trig="NN", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{N}"),}
    ),

    s({trig="ZZ", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{Z}"),}
    ),

    s({trig="QQ", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{Q}"),}
    ),

    s({trig="RR", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{R}"),}
    ),

    s({trig="CC", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{C}"),}
    ),

    s({trig="FF", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\mathbb{F}"),}
    ),

    s({trig="=>", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        {t("\\implies "),}
    ),

    s({trig="lrp", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
        [[
        \left(<>\right)<>
        ]],
        { i(1), i(0) },
        { delimiters = "<>" }
        )
    ),

    s({trig="bmat", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
        [[
        \begin{bmatrix}<>\end{bmatrix}<>
        ]],
        { i(1), i(0) },
        { delimiters = "<>" }
        )
    ),

    s({trig="_", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
	    [[
	        _{<>}<>
	    ]],
	    { i(1), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="^", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
	    [[
	        ^{<>}<>
	    ]],
	    { i(1), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="sum", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
	    [[
	        \sum_{<>}^{<>}<>
	    ]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="//", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
	    [[\frac{<>}{<>}<>]],
	    { i(1), i(2), i(0) },
	    { delimiters = "<>" }
        )
    ),

    s({trig="ovr", snippetType="autosnippet", condition = in_mathzone, wordTrig = false },
        fmt(
	    [[\overline{<>}<>]],
	    { i(1), i(0) },
	    { delimiters = "<>" }
        )
    ),
}
