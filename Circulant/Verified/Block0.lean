import Circulant.VerifiedBlock
import Circulant.Certificates.Row209
import Circulant.Certificates.Row210
import Circulant.Certificates.Row211
import Circulant.Certificates.Row212
import Circulant.Certificates.Row213
import Circulant.Certificates.Row214
import Circulant.Certificates.Row215
import Circulant.Certificates.Row216
import Circulant.Certificates.Row217
import Circulant.Certificates.Row218
import Circulant.Certificates.Row219
import Circulant.Certificates.Row220
import Circulant.Certificates.Row221
import Circulant.Certificates.Row222
import Circulant.Certificates.Row223
import Circulant.Certificates.Row224
import Circulant.Certificates.Row225
import Circulant.Certificates.Row226
import Circulant.Certificates.Row227
import Circulant.Certificates.Row228
import Circulant.Certificates.Row229
import Circulant.Certificates.Row230
import Circulant.Certificates.Row231
import Circulant.Certificates.Row232
import Circulant.Certificates.Row233

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block0

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 0 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 32, by decide, by decide, by decide, by decide, Certificate209.saturated⟩
  · exact ⟨9, 16, by decide, by decide, by decide, by decide, Certificate210.saturated⟩
  · exact ⟨10, 1, by decide, by decide, by decide, by decide, Certificate211.saturated⟩
  · exact ⟨7, 8, by decide, by decide, by decide, by decide, Certificate212.saturated⟩
  · exact ⟨11, 8, by decide, by decide, by decide, by decide, Certificate213.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate214.saturated⟩
  · exact ⟨9, 1, by decide, by decide, by decide, by decide, Certificate215.saturated⟩
  · exact ⟨9, 1, by decide, by decide, by decide, by decide, Certificate216.saturated⟩
  · exact ⟨9, 1, by decide, by decide, by decide, by decide, Certificate217.saturated⟩
  · exact ⟨14, 3, by decide, by decide, by decide, by decide, Certificate218.saturated⟩
  · exact ⟨14, 6, by decide, by decide, by decide, by decide, Certificate219.saturated⟩
  · exact ⟨13, 21, by decide, by decide, by decide, by decide, Certificate220.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate221.saturated⟩
  · exact ⟨8, 1, by decide, by decide, by decide, by decide, Certificate222.saturated⟩
  · exact ⟨8, 4, by decide, by decide, by decide, by decide, Certificate223.saturated⟩
  · exact ⟨11, 34, by decide, by decide, by decide, by decide, Certificate224.saturated⟩
  · exact ⟨8, 1, by decide, by decide, by decide, by decide, Certificate225.saturated⟩
  · exact ⟨8, 1, by decide, by decide, by decide, by decide, Certificate226.saturated⟩
  · exact ⟨8, 1, by decide, by decide, by decide, by decide, Certificate227.saturated⟩
  · exact ⟨13, 3, by decide, by decide, by decide, by decide, Certificate228.saturated⟩
  · exact ⟨17, 11, by decide, by decide, by decide, by decide, Certificate229.saturated⟩
  · exact ⟨13, 3, by decide, by decide, by decide, by decide, Certificate230.saturated⟩
  · exact ⟨12, 3, by decide, by decide, by decide, by decide, Certificate231.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate232.saturated⟩
  · exact ⟨14, 9, by decide, by decide, by decide, by decide, Certificate233.saturated⟩

end Seven.Verified.Block0
