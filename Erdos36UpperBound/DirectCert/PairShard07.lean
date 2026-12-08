module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard01
public import Erdos36UpperBound.DirectData.A07
public import Erdos36UpperBound.DirectData.B13

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_049 : verifyBlockPair A_049 B_097 126 1125899906842624 16 = some 54208968538973241190 := by decide +kernel
theorem pair_050 : verifyBlockPair A_050 B_096 126 1125899906842624 16 = some 73150662373838954850 := by decide +kernel
theorem pair_051 : verifyBlockPair A_051 B_095 126 1125899906842624 16 = some 58742170510621033560 := by decide +kernel
theorem pair_052 : verifyBlockPair A_052 B_094 126 1125899906842624 16 = some 31785527281913644162 := by decide +kernel
theorem pair_053 : verifyBlockPair A_053 B_093 126 1125899906842624 16 = some 31500198322048150858 := by decide +kernel
theorem pair_054 : verifyBlockPair A_054 B_092 126 1125899906842624 16 = some 59521737979892020077 := by decide +kernel
theorem pair_055 : verifyBlockPair A_055 B_091 126 1125899906842624 16 = some 73383103781287585281 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
