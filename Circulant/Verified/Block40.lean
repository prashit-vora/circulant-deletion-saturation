import Circulant.VerifiedBlock
import Circulant.Certificates.Row1209
import Circulant.Certificates.Row1210
import Circulant.Certificates.Row1211
import Circulant.Certificates.Row1212
import Circulant.Certificates.Row1213
import Circulant.Certificates.Row1214
import Circulant.Certificates.Row1215
import Circulant.Certificates.Row1216
import Circulant.Certificates.Row1217
import Circulant.Certificates.Row1218
import Circulant.Certificates.Row1219
import Circulant.Certificates.Row1220
import Circulant.Certificates.Row1221
import Circulant.Certificates.Row1222
import Circulant.Certificates.Row1223
import Circulant.Certificates.Row1224
import Circulant.Certificates.Row1225
import Circulant.Certificates.Row1226
import Circulant.Certificates.Row1227
import Circulant.Certificates.Row1228
import Circulant.Certificates.Row1229
import Circulant.Certificates.Row1230
import Circulant.Certificates.Row1231
import Circulant.Certificates.Row1232
import Circulant.Certificates.Row1233

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block40

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 1000 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨20, 159, by decide, by decide, by decide, by decide, Certificate1209.saturated⟩
  · exact ⟨8, 11, by decide, by decide, by decide, by decide, Certificate1210.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1211.saturated⟩
  · exact ⟨17, 111, by decide, by decide, by decide, by decide, Certificate1212.saturated⟩
  · exact ⟨40, 180199, by decide, by decide, by decide, by decide, Certificate1213.saturated⟩
  · exact ⟨18, 95, by decide, by decide, by decide, by decide, Certificate1214.saturated⟩
  · exact ⟨23, 743, by decide, by decide, by decide, by decide, Certificate1215.saturated⟩
  · exact ⟨17, 187, by decide, by decide, by decide, by decide, Certificate1216.saturated⟩
  · exact ⟨19, 221, by decide, by decide, by decide, by decide, Certificate1217.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1218.saturated⟩
  · exact ⟨20, 123, by decide, by decide, by decide, by decide, Certificate1219.saturated⟩
  · exact ⟨11, 55, by decide, by decide, by decide, by decide, Certificate1220.saturated⟩
  · exact ⟨19, 719, by decide, by decide, by decide, by decide, Certificate1221.saturated⟩
  · exact ⟨23, 990, by decide, by decide, by decide, by decide, Certificate1222.saturated⟩
  · exact ⟨19, 221, by decide, by decide, by decide, by decide, Certificate1223.saturated⟩
  · exact ⟨11, 55, by decide, by decide, by decide, by decide, Certificate1224.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate1225.saturated⟩
  · exact ⟨20, 287, by decide, by decide, by decide, by decide, Certificate1226.saturated⟩
  · exact ⟨19, 253, by decide, by decide, by decide, by decide, Certificate1227.saturated⟩
  · exact ⟨19, 622, by decide, by decide, by decide, by decide, Certificate1228.saturated⟩
  · exact ⟨11, 55, by decide, by decide, by decide, by decide, Certificate1229.saturated⟩
  · exact ⟨16, 125, by decide, by decide, by decide, by decide, Certificate1230.saturated⟩
  · exact ⟨19, 365, by decide, by decide, by decide, by decide, Certificate1231.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1232.saturated⟩
  · exact ⟨30, 31474, by decide, by decide, by decide, by decide, Certificate1233.saturated⟩

end Seven.Verified.Block40
