using Pkg; Pkg.activate(".."); using Revise;
DATA_DIR = joinpath(@__DIR__, "..", "examples", "data");
SCANCER_DIR = joinpath(DATA_DIR, "small-cancer");
SCANCER_Y = joinpath(DATA_DIR, "cancer_activity.csv");
SCANCER_Xi = joinpath(SCANCER_DIR, "1a.gro");

SINGLE_DIR = joinpath(DATA_DIR, "single");
SINGLE_X = Dict()

for n in ("aspirina", "diazepam", "paracetamol")
    SINGLE_X[n] = Dict(
        "2d" => abspath(joinpath(SINGLE_DIR, "$(n)_2d.mol")),
        "3d_pdb" => abspath(joinpath(SINGLE_DIR, "$(n)_3d.pdb")),
        "3d_sdf" => abspath(joinpath(SINGLE_DIR, "$(n)_3d.sdf")),
        "3d_mol2" => abspath(joinpath(SINGLE_DIR, "$(n)_3d.mol2")),
    )
end

Pkg.status()
