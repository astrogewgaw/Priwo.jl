using Aqua
using Test
using Priwo

@testset "Priwo.jl" begin
    # The loaders of SIGPROCFiles are reexported.
    for name in (:loadhdr, :loadtim, :loadfil)
        @test name ∈ names(Priwo)
        @test nameof(parentmodule(getfield(Priwo, name))) === :SIGPROCFiles
    end

    @testset "Aqua" begin
        Aqua.test_all(Priwo)
    end
end
