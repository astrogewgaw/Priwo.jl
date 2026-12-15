<div align="center">
<h1><code>Priwo.jl</code></h1>
<h4><i>I/O for common pulsar data formats, in Julia.</i></h4>
<br/>

![License][license]
![GitHub Stars][stars]
[![Gitmoji Badge][gitmoji_badge]][gitmoji]

<br/>
</div>

<div align="justify">

This package brings together the readers of common pulsar data formats under one name, so that a single `using Priwo` gives access to all of them. At present, it reexports the loaders of [**`SIGPROCFiles.jl`**][sigprocfiles], for [**`SIGPROC`**][sigproc] filterbank (`*.fil`) and time series (`*.tim`) files.

Install it by typing and running:

```bash
] add Priwo
```

in the Julia REPL.

## Usage

```julia
using Priwo

meta = loadhdr("obs.fil")                # a Dict of the header's fields
meta, data = loadfil("obs.fil")          # data: an nchans × nsamples matrix
meta, data = loadtim("obs.tim")          # data: a vector
```

These are the functions of `SIGPROCFiles.jl`; see its documentation for the details, and for saving files.

</div>

[gitmoji]: https://gitmoji.dev
[sigproc]: https://sigproc.sourceforge.net
[sigprocfiles]: https://github.com/astrogewgaw/SIGPROCFiles.jl
[gitmoji_badge]: https://img.shields.io/badge/gitmoji-%20😜%20😍-FFDD67.svg?style=for-the-badge
[stars]: https://img.shields.io/github/stars/astrogewgaw/Priwo.jl?style=for-the-badge
[license]: https://img.shields.io/github/license/astrogewgaw/Priwo.jl?style=for-the-badge
