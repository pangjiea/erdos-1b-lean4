module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard06
public import Erdos36UpperBound.DirectData.A12
public import Erdos36UpperBound.DirectData.B08

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_084 : verifyBlockPair A_084 B_062 126 1125899906842624 16 = some 73786976294837931634 := by decide +kernel
theorem pair_085 : verifyBlockPair A_085 B_061 126 1125899906842624 16 = some 71011343948683127966 := by decide +kernel
theorem pair_086 : verifyBlockPair A_086 B_060 126 1125899906842624 16 = some 39877036843135207438 := by decide +kernel
theorem pair_087 : verifyBlockPair A_087 B_059 126 1125899906842624 16 = some 37580799506353503189 := by decide +kernel
theorem pair_088 : verifyBlockPair A_088 B_058 126 1125899906842624 16 = some 47489751147740537348 := by decide +kernel
theorem pair_089 : verifyBlockPair A_089 B_057 126 1125899906842624 16 = some 62415246278137049012 := by decide +kernel
theorem pair_090 : verifyBlockPair A_090 B_056 126 1125899906842624 16 = some 68196862993110970557 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
