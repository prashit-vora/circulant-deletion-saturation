import Circulant.VerifiedBlock
import Circulant.Certificates.Row1184
import Circulant.Certificates.Row1185
import Circulant.Certificates.Row1186
import Circulant.Certificates.Row1187
import Circulant.Certificates.Row1188
import Circulant.Certificates.Row1189
import Circulant.Certificates.Row1190
import Circulant.Certificates.Row1191
import Circulant.Certificates.Row1192
import Circulant.Certificates.Row1193
import Circulant.Certificates.Row1194
import Circulant.Certificates.Row1195
import Circulant.Certificates.Row1196
import Circulant.Certificates.Row1197
import Circulant.Certificates.Row1198
import Circulant.Certificates.Row1199
import Circulant.Certificates.Row1200
import Circulant.Certificates.Row1201
import Circulant.Certificates.Row1202
import Circulant.Certificates.Row1203
import Circulant.Certificates.Row1204
import Circulant.Certificates.Row1205
import Circulant.Certificates.Row1206
import Circulant.Certificates.Row1207
import Circulant.Certificates.Row1208

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block39

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 975 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨43, 2223293, by decide, by decide, by decide, by decide, Certificate1184.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1185.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1186.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1187.saturated⟩
  · exact ⟨19, 223, by decide, by decide, by decide, by decide, Certificate1188.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1189.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1190.saturated⟩
  · exact ⟨17, 415, by decide, by decide, by decide, by decide, Certificate1191.saturated⟩
  · exact ⟨19, 635, by decide, by decide, by decide, by decide, Certificate1192.saturated⟩
  · exact ⟨19, 119, by decide, by decide, by decide, by decide, Certificate1193.saturated⟩
  · exact ⟨17, 311, by decide, by decide, by decide, by decide, Certificate1194.saturated⟩
  · exact ⟨17, 126, by decide, by decide, by decide, by decide, Certificate1195.saturated⟩
  · exact ⟨14, 79, by decide, by decide, by decide, by decide, Certificate1196.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1197.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1198.saturated⟩
  · exact ⟨17, 111, by decide, by decide, by decide, by decide, Certificate1199.saturated⟩
  · exact ⟨19, 157, by decide, by decide, by decide, by decide, Certificate1200.saturated⟩
  · exact ⟨19, 359, by decide, by decide, by decide, by decide, Certificate1201.saturated⟩
  · exact ⟨8, 11, by decide, by decide, by decide, by decide, Certificate1202.saturated⟩
  · exact ⟨18, 119, by decide, by decide, by decide, by decide, Certificate1203.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1204.saturated⟩
  · exact ⟨16, 125, by decide, by decide, by decide, by decide, Certificate1205.saturated⟩
  · exact ⟨19, 743, by decide, by decide, by decide, by decide, Certificate1206.saturated⟩
  · exact ⟨16, 125, by decide, by decide, by decide, by decide, Certificate1207.saturated⟩
  · exact ⟨29, 26870, by decide, by decide, by decide, by decide, Certificate1208.saturated⟩

end Seven.Verified.Block39
