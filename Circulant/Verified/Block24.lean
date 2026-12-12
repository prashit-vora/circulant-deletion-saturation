import Circulant.VerifiedBlock
import Circulant.Certificates.Row809
import Circulant.Certificates.Row810
import Circulant.Certificates.Row811
import Circulant.Certificates.Row812
import Circulant.Certificates.Row813
import Circulant.Certificates.Row814
import Circulant.Certificates.Row815
import Circulant.Certificates.Row816
import Circulant.Certificates.Row817
import Circulant.Certificates.Row818
import Circulant.Certificates.Row819
import Circulant.Certificates.Row820
import Circulant.Certificates.Row821
import Circulant.Certificates.Row822
import Circulant.Certificates.Row823
import Circulant.Certificates.Row824
import Circulant.Certificates.Row825
import Circulant.Certificates.Row826
import Circulant.Certificates.Row827
import Circulant.Certificates.Row828
import Circulant.Certificates.Row829
import Circulant.Certificates.Row830
import Circulant.Certificates.Row831
import Circulant.Certificates.Row832
import Circulant.Certificates.Row833

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block24

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 600 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 15, by decide, by decide, by decide, by decide, Certificate809.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate810.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate811.saturated⟩
  · exact ⟨17, 286, by decide, by decide, by decide, by decide, Certificate812.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate813.saturated⟩
  · exact ⟨19, 94, by decide, by decide, by decide, by decide, Certificate814.saturated⟩
  · exact ⟨21, 111, by decide, by decide, by decide, by decide, Certificate815.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate816.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate817.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate818.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate819.saturated⟩
  · exact ⟨11, 13, by decide, by decide, by decide, by decide, Certificate820.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate821.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate822.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate823.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate824.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate825.saturated⟩
  · exact ⟨15, 151, by decide, by decide, by decide, by decide, Certificate826.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate827.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate828.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate829.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate830.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate831.saturated⟩
  · exact ⟨19, 94, by decide, by decide, by decide, by decide, Certificate832.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate833.saturated⟩

end Seven.Verified.Block24
