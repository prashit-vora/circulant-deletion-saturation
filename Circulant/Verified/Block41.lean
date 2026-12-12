import Circulant.VerifiedBlock
import Circulant.Certificates.Row1234
import Circulant.Certificates.Row1235
import Circulant.Certificates.Row1236
import Circulant.Certificates.Row1237
import Circulant.Certificates.Row1238
import Circulant.Certificates.Row1239
import Circulant.Certificates.Row1240
import Circulant.Certificates.Row1241
import Circulant.Certificates.Row1242
import Circulant.Certificates.Row1243
import Circulant.Certificates.Row1244
import Circulant.Certificates.Row1245
import Circulant.Certificates.Row1246
import Circulant.Certificates.Row1247
import Circulant.Certificates.Row1248
import Circulant.Certificates.Row1249
import Circulant.Certificates.Row1250
import Circulant.Certificates.Row1251

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block41

theorem checked (j : Fin 18) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 1025 18 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨29, 26447, by decide, by decide, by decide, by decide, Certificate1234.saturated⟩
  · exact ⟨14, 111, by decide, by decide, by decide, by decide, Certificate1235.saturated⟩
  · exact ⟨23, 1887, by decide, by decide, by decide, by decide, Certificate1236.saturated⟩
  · exact ⟨14, 79, by decide, by decide, by decide, by decide, Certificate1237.saturated⟩
  · exact ⟨19, 223, by decide, by decide, by decide, by decide, Certificate1238.saturated⟩
  · exact ⟨23, 990, by decide, by decide, by decide, by decide, Certificate1239.saturated⟩
  · exact ⟨20, 247, by decide, by decide, by decide, by decide, Certificate1240.saturated⟩
  · exact ⟨7, 7, by decide, by decide, by decide, by decide, Certificate1241.saturated⟩
  · exact ⟨19, 973, by decide, by decide, by decide, by decide, Certificate1242.saturated⟩
  · exact ⟨7, 7, by decide, by decide, by decide, by decide, Certificate1243.saturated⟩
  · exact ⟨23, 1887, by decide, by decide, by decide, by decide, Certificate1244.saturated⟩
  · exact ⟨23, 703, by decide, by decide, by decide, by decide, Certificate1245.saturated⟩
  · exact ⟨9, 15, by decide, by decide, by decide, by decide, Certificate1246.saturated⟩
  · exact ⟨9, 15, by decide, by decide, by decide, by decide, Certificate1247.saturated⟩
  · exact ⟨29, 7354, by decide, by decide, by decide, by decide, Certificate1248.saturated⟩
  · exact ⟨11, 31, by decide, by decide, by decide, by decide, Certificate1249.saturated⟩
  · exact ⟨23, 799, by decide, by decide, by decide, by decide, Certificate1250.saturated⟩
  · exact ⟨6, 7, by decide, by decide, by decide, by decide, Certificate1251.saturated⟩

end Seven.Verified.Block41
