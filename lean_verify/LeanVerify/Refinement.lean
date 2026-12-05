import LeanVerify.Correctness
namespace LeanVerify
def luigi_galvani_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (luigi_galvani_aiDisburse luigi_galvani_aiInitReserve 7 200).isSome = true := by decide
example : luigi_galvani_aiDisburse luigi_galvani_aiInitReserve 9 200 = none := by decide
example : luigi_galvani_aiDisburse luigi_galvani_aiInitReserve 7 600 = none := by decide
end LeanVerify
