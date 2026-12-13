using SudoQUBO
using Documenter

DocMeta.setdocmeta!(SudoQUBO, :DocTestSetup, :(using SudoQUBO); recursive=true)

makedocs(;
    modules=[SudoQUBO],
    authors="Flubie sstefff iviannaa Hoang-DucAnh",
    sitename="SudoQUBO.jl",
    format=Documenter.HTML(;
        canonical="https://Flubie.github.io/SudoQUBO.jl",
        edit_link="main",
        assets=String[],
    ),
    pages=[
        "Home" => "index.md",
        "Getting Started" => "started.md",
    ],
)

deploydocs(;
    repo="github.com/Flubie/SudoQUBO.jl",
    devbranch="main",
)
