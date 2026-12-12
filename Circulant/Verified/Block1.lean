import Circulant.VerifiedBlock
import Circulant.Certificates.Row234
import Circulant.Certificates.Row235
import Circulant.Certificates.Row236
import Circulant.Certificates.Row237
import Circulant.Certificates.Row238
import Circulant.Certificates.Row239
import Circulant.Certificates.Row240
import Circulant.Certificates.Row241
import Circulant.Certificates.Row242
import Circulant.Certificates.Row243
import Circulant.Certificates.Row244
import Circulant.Certificates.Row245
import Circulant.Certificates.Row246
import Circulant.Certificates.Row247
import Circulant.Certificates.Row248
import Circulant.Certificates.Row249
import Circulant.Certificates.Row250
import Circulant.Certificates.Row251
import Circulant.Certificates.Row252
import Circulant.Certificates.Row253
import Circulant.Certificates.Row254
import Circulant.Certificates.Row255
import Circulant.Certificates.Row256
import Circulant.Certificates.Row257
import Circulant.Certificates.Row258

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block1

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 25 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 21, by decide, by decide, by decide, by decide, Certificate234.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate235.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate236.saturated⟩
  · exact ⟨9, 17, by decide, by decide, by decide, by decide, Certificate237.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate238.saturated⟩
  · exact ⟨12, 3, by decide, by decide, by decide, by decide, Certificate239.saturated⟩
  · exact ⟨7, 1, by decide, by decide, by decide, by decide, Certificate240.saturated⟩
  · exact ⟨8, 4, by decide, by decide, by decide, by decide, Certificate241.saturated⟩
  · exact ⟨7, 2, by decide, by decide, by decide, by decide, Certificate242.saturated⟩
  · exact ⟨14, 6, by decide, by decide, by decide, by decide, Certificate243.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate244.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate245.saturated⟩
  · exact ⟨7, 1, by decide, by decide, by decide, by decide, Certificate246.saturated⟩
  · exact ⟨7, 1, by decide, by decide, by decide, by decide, Certificate247.saturated⟩
  · exact ⟨16, 13, by decide, by decide, by decide, by decide, Certificate248.saturated⟩
  · exact ⟨11, 36, by decide, by decide, by decide, by decide, Certificate249.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate250.saturated⟩
  · exact ⟨12, 3, by decide, by decide, by decide, by decide, Certificate251.saturated⟩
  · exact ⟨13, 76, by decide, by decide, by decide, by decide, Certificate252.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate253.saturated⟩
  · exact ⟨12, 5, by decide, by decide, by decide, by decide, Certificate254.saturated⟩
  · exact ⟨19, 78, by decide, by decide, by decide, by decide, Certificate255.saturated⟩
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate256.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate257.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate258.saturated⟩

end Seven.Verified.Block1
