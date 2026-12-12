import Circulant.VerifiedBlock
import Circulant.Certificates.Row484
import Circulant.Certificates.Row485
import Circulant.Certificates.Row486
import Circulant.Certificates.Row487
import Circulant.Certificates.Row488
import Circulant.Certificates.Row489
import Circulant.Certificates.Row490
import Circulant.Certificates.Row491
import Circulant.Certificates.Row492
import Circulant.Certificates.Row493
import Circulant.Certificates.Row494
import Circulant.Certificates.Row495
import Circulant.Certificates.Row496
import Circulant.Certificates.Row497
import Circulant.Certificates.Row498
import Circulant.Certificates.Row499
import Circulant.Certificates.Row500
import Circulant.Certificates.Row501
import Circulant.Certificates.Row502
import Circulant.Certificates.Row503
import Circulant.Certificates.Row504
import Circulant.Certificates.Row505
import Circulant.Certificates.Row506
import Circulant.Certificates.Row507
import Circulant.Certificates.Row508

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block11

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 275 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate484.saturated⟩
  · exact ⟨15, 142, by decide, by decide, by decide, by decide, Certificate485.saturated⟩
  · exact ⟨13, 30, by decide, by decide, by decide, by decide, Certificate486.saturated⟩
  · exact ⟨18, 79, by decide, by decide, by decide, by decide, Certificate487.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate488.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate489.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate490.saturated⟩
  · exact ⟨12, 7, by decide, by decide, by decide, by decide, Certificate491.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate492.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate493.saturated⟩
  · exact ⟨15, 11, by decide, by decide, by decide, by decide, Certificate494.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate495.saturated⟩
  · exact ⟨12, 7, by decide, by decide, by decide, by decide, Certificate496.saturated⟩
  · exact ⟨12, 7, by decide, by decide, by decide, by decide, Certificate497.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate498.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate499.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate500.saturated⟩
  · exact ⟨17, 23, by decide, by decide, by decide, by decide, Certificate501.saturated⟩
  · exact ⟨16, 23, by decide, by decide, by decide, by decide, Certificate502.saturated⟩
  · exact ⟨17, 75, by decide, by decide, by decide, by decide, Certificate503.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate504.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate505.saturated⟩
  · exact ⟨18, 30, by decide, by decide, by decide, by decide, Certificate506.saturated⟩
  · exact ⟨9, 21, by decide, by decide, by decide, by decide, Certificate507.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate508.saturated⟩

end Seven.Verified.Block11
