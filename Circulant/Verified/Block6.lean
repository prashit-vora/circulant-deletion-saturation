import Circulant.VerifiedBlock
import Circulant.Certificates.Row359
import Circulant.Certificates.Row360
import Circulant.Certificates.Row361
import Circulant.Certificates.Row362
import Circulant.Certificates.Row363
import Circulant.Certificates.Row364
import Circulant.Certificates.Row365
import Circulant.Certificates.Row366
import Circulant.Certificates.Row367
import Circulant.Certificates.Row368
import Circulant.Certificates.Row369
import Circulant.Certificates.Row370
import Circulant.Certificates.Row371
import Circulant.Certificates.Row372
import Circulant.Certificates.Row373
import Circulant.Certificates.Row374
import Circulant.Certificates.Row375
import Circulant.Certificates.Row376
import Circulant.Certificates.Row377
import Circulant.Certificates.Row378
import Circulant.Certificates.Row379
import Circulant.Certificates.Row380
import Circulant.Certificates.Row381
import Circulant.Certificates.Row382
import Circulant.Certificates.Row383

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block6

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 150 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate359.saturated⟩
  · exact ⟨17, 13, by decide, by decide, by decide, by decide, Certificate360.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate361.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate362.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate363.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate364.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate365.saturated⟩
  · exact ⟨13, 7, by decide, by decide, by decide, by decide, Certificate366.saturated⟩
  · exact ⟨15, 139, by decide, by decide, by decide, by decide, Certificate367.saturated⟩
  · exact ⟨16, 13, by decide, by decide, by decide, by decide, Certificate368.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate369.saturated⟩
  · exact ⟨13, 21, by decide, by decide, by decide, by decide, Certificate370.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate371.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate372.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate373.saturated⟩
  · exact ⟨16, 23, by decide, by decide, by decide, by decide, Certificate374.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate375.saturated⟩
  · exact ⟨15, 13, by decide, by decide, by decide, by decide, Certificate376.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate377.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate378.saturated⟩
  · exact ⟨20, 155, by decide, by decide, by decide, by decide, Certificate379.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate380.saturated⟩
  · exact ⟨14, 14, by decide, by decide, by decide, by decide, Certificate381.saturated⟩
  · exact ⟨19, 105, by decide, by decide, by decide, by decide, Certificate382.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate383.saturated⟩

end Seven.Verified.Block6
