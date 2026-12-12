import Circulant.VerifiedBlock
import Circulant.Certificates.Row734
import Circulant.Certificates.Row735
import Circulant.Certificates.Row736
import Circulant.Certificates.Row737
import Circulant.Certificates.Row738
import Circulant.Certificates.Row739
import Circulant.Certificates.Row740
import Circulant.Certificates.Row741
import Circulant.Certificates.Row742
import Circulant.Certificates.Row743
import Circulant.Certificates.Row744
import Circulant.Certificates.Row745
import Circulant.Certificates.Row746
import Circulant.Certificates.Row747
import Circulant.Certificates.Row748
import Circulant.Certificates.Row749
import Circulant.Certificates.Row750
import Circulant.Certificates.Row751
import Circulant.Certificates.Row752
import Circulant.Certificates.Row753
import Circulant.Certificates.Row754
import Circulant.Certificates.Row755
import Circulant.Certificates.Row756
import Circulant.Certificates.Row757
import Circulant.Certificates.Row758

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block21

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 525 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨20, 143, by decide, by decide, by decide, by decide, Certificate734.saturated⟩
  · exact ⟨19, 143, by decide, by decide, by decide, by decide, Certificate735.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate736.saturated⟩
  · exact ⟨19, 55, by decide, by decide, by decide, by decide, Certificate737.saturated⟩
  · exact ⟨11, 10, by decide, by decide, by decide, by decide, Certificate738.saturated⟩
  · exact ⟨17, 43, by decide, by decide, by decide, by decide, Certificate739.saturated⟩
  · exact ⟨23, 791, by decide, by decide, by decide, by decide, Certificate740.saturated⟩
  · exact ⟨17, 87, by decide, by decide, by decide, by decide, Certificate741.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate742.saturated⟩
  · exact ⟨19, 79, by decide, by decide, by decide, by decide, Certificate743.saturated⟩
  · exact ⟨18, 31, by decide, by decide, by decide, by decide, Certificate744.saturated⟩
  · exact ⟨39, 978169, by decide, by decide, by decide, by decide, Certificate745.saturated⟩
  · exact ⟨20, 238, by decide, by decide, by decide, by decide, Certificate746.saturated⟩
  · exact ⟨19, 244, by decide, by decide, by decide, by decide, Certificate747.saturated⟩
  · exact ⟨17, 78, by decide, by decide, by decide, by decide, Certificate748.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate749.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate750.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate751.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate752.saturated⟩
  · exact ⟨19, 94, by decide, by decide, by decide, by decide, Certificate753.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate754.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate755.saturated⟩
  · exact ⟨17, 43, by decide, by decide, by decide, by decide, Certificate756.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate757.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate758.saturated⟩

end Seven.Verified.Block21
