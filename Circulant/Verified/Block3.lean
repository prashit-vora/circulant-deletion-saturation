import Circulant.VerifiedBlock
import Circulant.Certificates.Row284
import Circulant.Certificates.Row285
import Circulant.Certificates.Row286
import Circulant.Certificates.Row287
import Circulant.Certificates.Row288
import Circulant.Certificates.Row289
import Circulant.Certificates.Row290
import Circulant.Certificates.Row291
import Circulant.Certificates.Row292
import Circulant.Certificates.Row293
import Circulant.Certificates.Row294
import Circulant.Certificates.Row295
import Circulant.Certificates.Row296
import Circulant.Certificates.Row297
import Circulant.Certificates.Row298
import Circulant.Certificates.Row299
import Circulant.Certificates.Row300
import Circulant.Certificates.Row301
import Circulant.Certificates.Row302
import Circulant.Certificates.Row303
import Circulant.Certificates.Row304
import Circulant.Certificates.Row305
import Circulant.Certificates.Row306
import Circulant.Certificates.Row307
import Circulant.Certificates.Row308

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block3

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 75 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate284.saturated⟩
  · exact ⟨14, 17, by decide, by decide, by decide, by decide, Certificate285.saturated⟩
  · exact ⟨6, 1, by decide, by decide, by decide, by decide, Certificate286.saturated⟩
  · exact ⟨11, 10, by decide, by decide, by decide, by decide, Certificate287.saturated⟩
  · exact ⟨14, 6, by decide, by decide, by decide, by decide, Certificate288.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate289.saturated⟩
  · exact ⟨15, 137, by decide, by decide, by decide, by decide, Certificate290.saturated⟩
  · exact ⟨17, 142, by decide, by decide, by decide, by decide, Certificate291.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate292.saturated⟩
  · exact ⟨11, 10, by decide, by decide, by decide, by decide, Certificate293.saturated⟩
  · exact ⟨17, 27, by decide, by decide, by decide, by decide, Certificate294.saturated⟩
  · exact ⟨17, 13, by decide, by decide, by decide, by decide, Certificate295.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate296.saturated⟩
  · exact ⟨15, 131, by decide, by decide, by decide, by decide, Certificate297.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate298.saturated⟩
  · exact ⟨14, 7, by decide, by decide, by decide, by decide, Certificate299.saturated⟩
  · exact ⟨19, 92, by decide, by decide, by decide, by decide, Certificate300.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate301.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate302.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate303.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate304.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate305.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate306.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate307.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate308.saturated⟩

end Seven.Verified.Block3
