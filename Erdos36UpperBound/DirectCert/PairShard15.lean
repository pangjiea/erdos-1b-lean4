module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard14
public import Erdos36UpperBound.DirectData.A15
public import Erdos36UpperBound.DirectData.B05

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_105 : verifyBlockPair A_105 B_041 126 1125899906842624 16 = some 48801147549114520532 := by decide +kernel
theorem pair_106 : verifyBlockPair A_106 B_040 126 1125899906842624 16 = some 44369321927592403808 := by decide +kernel
theorem pair_107 : verifyBlockPair A_107 B_039 126 1125899906842624 16 = some 32333791931726599403 := by decide +kernel
theorem pair_108 : verifyBlockPair A_108 B_038 126 1125899906842624 16 = some 29863430767136359655 := by decide +kernel
theorem pair_109 : verifyBlockPair A_109 B_037 126 1125899906842624 16 = some 36483640890465762690 := by decide +kernel
theorem pair_110 : verifyBlockPair A_110 B_036 126 1125899906842624 16 = some 29920671946777420173 := by decide +kernel
theorem pair_111 : verifyBlockPair A_111 B_035 126 1125899906842624 16 = some 48326316897492319737 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
