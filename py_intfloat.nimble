# Package

version       = "0.1.0"
author        = "litlighilit"
description   = "Python-like int and float types with methods"
license       = "MIT"
srcDir        = "src"


# Dependencies

requires "nim > 2.0.8"


var pylibPre = "https://github.com/nimpylib"
let envVal = getEnv("NIMPYLIB_PKGS_BARE_PREFIX")
if envVal != "": pylibPre = ""
#if pylibPre == Def: pylibPre = ""
elif pylibPre[^1] != '/':
  pylibPre.add '/'
template pylib(x, ver) =
  requires if pylibPre == "": x & ver
           else: pylibPre & x

pylib "py_version", " ^= 0.1.0"
pylib "intobject", " ^= 0.1.3"
pylib "float_utils", " ^= 0.1.1"
pylib "pysimperr", " ^= 0.1.0"
pylib "float_utils", " ^= 0.1.1"
pylib "pystrbytes_decl", " ^= 0.1.0"
pylib "nimpatch", " ^= 0.1.1"


