import Circulant.VerifiedBlock
import Circulant.Certificates.Row334
import Circulant.Certificates.Row335
import Circulant.Certificates.Row336
import Circulant.Certificates.Row337
import Circulant.Certificates.Row338
import Circulant.Certificates.Row339
import Circulant.Certificates.Row340
import Circulant.Certificates.Row341
import Circulant.Certificates.Row342
import Circulant.Certificates.Row343
import Circulant.Certificates.Row344
import Circulant.Certificates.Row345
import Circulant.Certificates.Row346
import Circulant.Certificates.Row347
import Circulant.Certificates.Row348
import Circulant.Certificates.Row349
import Circulant.Certificates.Row350
import Circulant.Certificates.Row351
import Circulant.Certificates.Row352
import Circulant.Certificates.Row353
import Circulant.Certificates.Row354
import Circulant.Certificates.Row355
import Circulant.Certificates.Row356
import Circulant.Certificates.Row357
import Circulant.Certificates.Row358

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block5

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 125 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate334.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate335.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate336.saturated⟩
  · exact ⟨9, 18, by decide, by decide, by decide, by decide, Certificate337.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate338.saturated⟩
  · exact ⟨13, 74, by decide, by decide, by decide, by decide, Certificate339.saturated⟩
  · exact ⟨12, 5, by decide, by decide, by decide, by decide, Certificate340.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate341.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate342.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate343.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate344.saturated⟩
  · exact ⟨13, 74, by decide, by decide, by decide, by decide, Certificate345.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate346.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate347.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate348.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate349.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate350.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate351.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate352.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate353.saturated⟩
  · exact ⟨15, 150, by decide, by decide, by decide, by decide, Certificate354.saturated⟩
  · exact ⟨13, 76, by decide, by decide, by decide, by decide, Certificate355.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate356.saturated⟩
  · exact ⟨20, 43, by decide, by decide, by decide, by decide, Certificate357.saturated⟩
  · exact ⟨15, 7, by decide, by decide, by decide, by decide, Certificate358.saturated⟩

end Seven.Verified.Block5
