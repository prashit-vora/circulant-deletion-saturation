import Circulant.VerifiedBlock
import Circulant.Certificates.Row659
import Circulant.Certificates.Row660
import Circulant.Certificates.Row661
import Circulant.Certificates.Row662
import Circulant.Certificates.Row663
import Circulant.Certificates.Row664
import Circulant.Certificates.Row665
import Circulant.Certificates.Row666
import Circulant.Certificates.Row667
import Circulant.Certificates.Row668
import Circulant.Certificates.Row669
import Circulant.Certificates.Row670
import Circulant.Certificates.Row671
import Circulant.Certificates.Row672
import Circulant.Certificates.Row673
import Circulant.Certificates.Row674
import Circulant.Certificates.Row675
import Circulant.Certificates.Row676
import Circulant.Certificates.Row677
import Circulant.Certificates.Row678
import Circulant.Certificates.Row679
import Circulant.Certificates.Row680
import Circulant.Certificates.Row681
import Circulant.Certificates.Row682
import Circulant.Certificates.Row683

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block18

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 450 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 7, by decide, by decide, by decide, by decide, Certificate659.saturated⟩
  · exact ⟨15, 141, by decide, by decide, by decide, by decide, Certificate660.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate661.saturated⟩
  · exact ⟨15, 39, by decide, by decide, by decide, by decide, Certificate662.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate663.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate664.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate665.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate666.saturated⟩
  · exact ⟨12, 14, by decide, by decide, by decide, by decide, Certificate667.saturated⟩
  · exact ⟨20, 167, by decide, by decide, by decide, by decide, Certificate668.saturated⟩
  · exact ⟨20, 203, by decide, by decide, by decide, by decide, Certificate669.saturated⟩
  · exact ⟨48, 10618566, by decide, by decide, by decide, by decide, Certificate670.saturated⟩
  · exact ⟨19, 590, by decide, by decide, by decide, by decide, Certificate671.saturated⟩
  · exact ⟨17, 83, by decide, by decide, by decide, by decide, Certificate672.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate673.saturated⟩
  · exact ⟨15, 54, by decide, by decide, by decide, by decide, Certificate674.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate675.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate676.saturated⟩
  · exact ⟨17, 83, by decide, by decide, by decide, by decide, Certificate677.saturated⟩
  · exact ⟨17, 75, by decide, by decide, by decide, by decide, Certificate678.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate679.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate680.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate681.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate682.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate683.saturated⟩

end Seven.Verified.Block18
