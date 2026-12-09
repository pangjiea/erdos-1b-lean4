module

public import Erdos36UpperBound.DirectConv
public import Erdos36UpperBound.DirectCert.PairShard07
public import Erdos36UpperBound.DirectData.A08
public import Erdos36UpperBound.DirectData.B12

@[expose] public section

namespace Erdos36UpperBound.DirectCert
open Erdos36UpperBound Erdos36UpperBound.DirectData
set_option maxHeartbeats 0


theorem pair_056 : verifyBlockPair A_056 B_090 126 1125899906842624 16 = some 64448569811129809772 := by decide +kernel
theorem pair_057 : verifyBlockPair A_057 B_089 126 1125899906842624 16 = some 66212030926259305018 := by decide +kernel
theorem pair_058 : verifyBlockPair A_058 B_088 126 1125899906842624 16 = some 47435108046258271899 := by decide +kernel
theorem pair_059 : verifyBlockPair A_059 B_087 126 1125899906842624 16 = some 37587214851756477709 := by decide +kernel
theorem pair_060 : verifyBlockPair A_060 B_086 126 1125899906842624 16 = some 41500556243186174668 := by decide +kernel
theorem pair_061 : verifyBlockPair A_061 B_085 126 1125899906842624 16 = some 63670678155240913727 := by decide +kernel
theorem pair_062 : verifyBlockPair A_062 B_084 126 1125899906842624 16 = some 72857034257765741821 := by decide +kernel

end Erdos36UpperBound.DirectCert

end
