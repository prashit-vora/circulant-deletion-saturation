import Circulant.VerifiedBlock
import Circulant.Certificates.Row584
import Circulant.Certificates.Row585
import Circulant.Certificates.Row586
import Circulant.Certificates.Row587
import Circulant.Certificates.Row588
import Circulant.Certificates.Row589
import Circulant.Certificates.Row590
import Circulant.Certificates.Row591
import Circulant.Certificates.Row592
import Circulant.Certificates.Row593
import Circulant.Certificates.Row594
import Circulant.Certificates.Row595
import Circulant.Certificates.Row596
import Circulant.Certificates.Row597
import Circulant.Certificates.Row598
import Circulant.Certificates.Row599
import Circulant.Certificates.Row600
import Circulant.Certificates.Row601
import Circulant.Certificates.Row602
import Circulant.Certificates.Row603
import Circulant.Certificates.Row604
import Circulant.Certificates.Row605
import Circulant.Certificates.Row606
import Circulant.Certificates.Row607
import Circulant.Certificates.Row608

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block15

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 375 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨16, 23, by decide, by decide, by decide, by decide, Certificate584.saturated⟩
  · exact ⟨13, 7, by decide, by decide, by decide, by decide, Certificate585.saturated⟩
  · exact ⟨19, 569, by decide, by decide, by decide, by decide, Certificate586.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate587.saturated⟩
  · exact ⟨17, 23, by decide, by decide, by decide, by decide, Certificate588.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate589.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate590.saturated⟩
  · exact ⟨16, 23, by decide, by decide, by decide, by decide, Certificate591.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate592.saturated⟩
  · exact ⟨17, 27, by decide, by decide, by decide, by decide, Certificate593.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate594.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate595.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate596.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate597.saturated⟩
  · exact ⟨21, 107, by decide, by decide, by decide, by decide, Certificate598.saturated⟩
  · exact ⟨17, 62, by decide, by decide, by decide, by decide, Certificate599.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate600.saturated⟩
  · exact ⟨17, 58, by decide, by decide, by decide, by decide, Certificate601.saturated⟩
  · exact ⟨18, 46, by decide, by decide, by decide, by decide, Certificate602.saturated⟩
  · exact ⟨20, 203, by decide, by decide, by decide, by decide, Certificate603.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate604.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate605.saturated⟩
  · exact ⟨16, 39, by decide, by decide, by decide, by decide, Certificate606.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate607.saturated⟩
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate608.saturated⟩

end Seven.Verified.Block15
