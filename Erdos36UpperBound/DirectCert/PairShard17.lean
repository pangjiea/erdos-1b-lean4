module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard11
public import Erdos36UpperBound.DirectData.A17
public import Erdos36UpperBound.DirectData.B03

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_119 : verifyBlockPair A_119 B_027 126 1125899906842624 16 = some 163137714334122 := by decide +kernel
theorem pair_120 : verifyBlockPair A_120 B_026 126 1125899906842624 16 = some 7461131967914444156 := by decide +kernel
theorem pair_121 : verifyBlockPair A_121 B_025 126 1125899906842624 16 = some 52874005528792138438 := by decide +kernel
theorem pair_122 : verifyBlockPair A_122 B_024 126 1125899906842624 16 = some 73670735412534533879 := by decide +kernel
theorem pair_123 : verifyBlockPair A_123 B_023 126 1125899906842624 16 = some 71227838077297008599 := by decide +kernel
theorem pair_124 : verifyBlockPair A_124 B_022 126 1125899906842624 16 = some 65869892011488327883 := by decide +kernel
theorem pair_125 : verifyBlockPair A_125 B_021 126 1125899906842624 16 = some 48248251842792606076 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
