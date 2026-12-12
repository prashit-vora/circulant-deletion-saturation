import Circulant.VerifiedBlock
import Circulant.Certificates.Row384
import Circulant.Certificates.Row385
import Circulant.Certificates.Row386
import Circulant.Certificates.Row387
import Circulant.Certificates.Row388
import Circulant.Certificates.Row389
import Circulant.Certificates.Row390
import Circulant.Certificates.Row391
import Circulant.Certificates.Row392
import Circulant.Certificates.Row393
import Circulant.Certificates.Row394
import Circulant.Certificates.Row395
import Circulant.Certificates.Row396
import Circulant.Certificates.Row397
import Circulant.Certificates.Row398
import Circulant.Certificates.Row399
import Circulant.Certificates.Row400
import Circulant.Certificates.Row401
import Circulant.Certificates.Row402
import Circulant.Certificates.Row403
import Circulant.Certificates.Row404
import Circulant.Certificates.Row405
import Circulant.Certificates.Row406
import Circulant.Certificates.Row407
import Circulant.Certificates.Row408

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block7

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 175 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate384.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate385.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate386.saturated⟩
  · exact ⟨13, 7, by decide, by decide, by decide, by decide, Certificate387.saturated⟩
  · exact ⟨20, 89, by decide, by decide, by decide, by decide, Certificate388.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate389.saturated⟩
  · exact ⟨17, 45, by decide, by decide, by decide, by decide, Certificate390.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate391.saturated⟩
  · exact ⟨13, 21, by decide, by decide, by decide, by decide, Certificate392.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate393.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate394.saturated⟩
  · exact ⟨14, 19, by decide, by decide, by decide, by decide, Certificate395.saturated⟩
  · exact ⟨14, 41, by decide, by decide, by decide, by decide, Certificate396.saturated⟩
  · exact ⟨19, 153, by decide, by decide, by decide, by decide, Certificate397.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate398.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate399.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate400.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate401.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate402.saturated⟩
  · exact ⟨14, 25, by decide, by decide, by decide, by decide, Certificate403.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate404.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate405.saturated⟩
  · exact ⟨15, 19, by decide, by decide, by decide, by decide, Certificate406.saturated⟩
  · exact ⟨11, 10, by decide, by decide, by decide, by decide, Certificate407.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate408.saturated⟩

end Seven.Verified.Block7
