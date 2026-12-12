import Circulant.VerifiedBlock
import Circulant.Certificates.Row759
import Circulant.Certificates.Row760
import Circulant.Certificates.Row761
import Circulant.Certificates.Row762
import Circulant.Certificates.Row763
import Circulant.Certificates.Row764
import Circulant.Certificates.Row765
import Circulant.Certificates.Row766
import Circulant.Certificates.Row767
import Circulant.Certificates.Row768
import Circulant.Certificates.Row769
import Circulant.Certificates.Row770
import Circulant.Certificates.Row771
import Circulant.Certificates.Row772
import Circulant.Certificates.Row773
import Circulant.Certificates.Row774
import Circulant.Certificates.Row775
import Circulant.Certificates.Row776
import Circulant.Certificates.Row777
import Circulant.Certificates.Row778
import Circulant.Certificates.Row779
import Circulant.Certificates.Row780
import Circulant.Certificates.Row781
import Circulant.Certificates.Row782
import Circulant.Certificates.Row783

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block22

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 550 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate759.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate760.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate761.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate762.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate763.saturated⟩
  · exact ⟨19, 58, by decide, by decide, by decide, by decide, Certificate764.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate765.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate766.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate767.saturated⟩
  · exact ⟨17, 369, by decide, by decide, by decide, by decide, Certificate768.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate769.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate770.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate771.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate772.saturated⟩
  · exact ⟨17, 303, by decide, by decide, by decide, by decide, Certificate773.saturated⟩
  · exact ⟨13, 15, by decide, by decide, by decide, by decide, Certificate774.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate775.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate776.saturated⟩
  · exact ⟨17, 57, by decide, by decide, by decide, by decide, Certificate777.saturated⟩
  · exact ⟨15, 151, by decide, by decide, by decide, by decide, Certificate778.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate779.saturated⟩
  · exact ⟨15, 30, by decide, by decide, by decide, by decide, Certificate780.saturated⟩
  · exact ⟨19, 103, by decide, by decide, by decide, by decide, Certificate781.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate782.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate783.saturated⟩

end Seven.Verified.Block22
