module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard00
public import Erdos36UpperBound.DirectData.A06
public import Erdos36UpperBound.DirectData.B14

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_042 : verifyBlockPair A_042 B_104 126 1125899906842624 16 = some 71350492320118136095 := by decide +kernel
theorem pair_043 : verifyBlockPair A_043 B_103 126 1125899906842624 16 = some 70622011296779015443 := by decide +kernel
theorem pair_044 : verifyBlockPair A_044 B_102 126 1125899906842624 16 = some 31769175638594391823 := by decide +kernel
theorem pair_045 : verifyBlockPair A_045 B_101 126 1125899906842624 16 = some 25991647327008233538 := by decide +kernel
theorem pair_046 : verifyBlockPair A_046 B_100 126 1125899906842624 16 = some 24106964509604812924 := by decide +kernel
theorem pair_047 : verifyBlockPair A_047 B_099 126 1125899906842624 16 = some 19475652611362769041 := by decide +kernel
theorem pair_048 : verifyBlockPair A_048 B_098 126 1125899906842624 16 = some 26588542679040872193 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
