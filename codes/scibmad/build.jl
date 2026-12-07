# Both projects pin the registered release. Only develop a checkout on explicit request.
using Pkg

if haskey(ENV, "SCIBMAD_PATH")
    Pkg.develop(path=ENV["SCIBMAD_PATH"])
end
Pkg.instantiate()
Pkg.precompile()
Pkg.status()
