import LeanVerify.Correctness
namespace LeanVerify
def hans_bethe_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (hans_bethe_aiDisburse hans_bethe_aiInitReserve 7 200).isSome = true := by decide
example : hans_bethe_aiDisburse hans_bethe_aiInitReserve 9 200 = none := by decide
example : hans_bethe_aiDisburse hans_bethe_aiInitReserve 7 600 = none := by decide
end LeanVerify
