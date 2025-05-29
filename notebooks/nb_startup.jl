using Pkg; Pkg.activate(".."); using Revise;
DATA_DIR = abspath(joinpath(@__DIR__, "..", "examples", "data"));
SCANCER_DIR = joinpath(DATA_DIR, "small-cancer");
SCANCER_Y = joinpath(DATA_DIR, "cancer_activity.csv");
SCANCER_Xi = joinpath(SCANCER_DIR, "1a.gro");

SINGLE_DIR = joinpath(DATA_DIR, "single");
SINGLE_X = Dict()

PUBCHEM_DIR = joinpath(DATA_DIR, "classic")
PUBCHEM = Dict(
    "aspirina" => joinpath(PUBCHEM_DIR, "CID2244.sdf"),
    "diazepam" => joinpath(PUBCHEM_DIR, "CID3016.sdf"),
    "aspirina_name" => joinpath(PUBCHEM_DIR, "CID2244"),
    "diazepam_name" => joinpath(PUBCHEM_DIR, "CID3016"),
)

for n in ("aspirina", "diazepam", "paracetamol")
    SINGLE_X[n] = Dict(
        "2d" => joinpath(SINGLE_DIR, "$(n)_2d.mol"),
        "3d_pdb" => joinpath(SINGLE_DIR, "$(n)_3d.pdb"),
        "3d_sdf" => joinpath(SINGLE_DIR, "$(n)_3d.sdf"),
        "3d_mol2" => joinpath(SINGLE_DIR, "$(n)_3d.mol2"),
    )
end

Pkg.status()
