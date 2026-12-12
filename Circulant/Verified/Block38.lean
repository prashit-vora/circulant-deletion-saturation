import Circulant.VerifiedBlock
import Circulant.Certificates.Row1159
import Circulant.Certificates.Row1160
import Circulant.Certificates.Row1161
import Circulant.Certificates.Row1162
import Circulant.Certificates.Row1163
import Circulant.Certificates.Row1164
import Circulant.Certificates.Row1165
import Circulant.Certificates.Row1166
import Circulant.Certificates.Row1167
import Circulant.Certificates.Row1168
import Circulant.Certificates.Row1169
import Circulant.Certificates.Row1170
import Circulant.Certificates.Row1171
import Circulant.Certificates.Row1172
import Circulant.Certificates.Row1173
import Circulant.Certificates.Row1174
import Circulant.Certificates.Row1175
import Circulant.Certificates.Row1176
import Circulant.Certificates.Row1177
import Circulant.Certificates.Row1178
import Circulant.Certificates.Row1179
import Circulant.Certificates.Row1180
import Circulant.Certificates.Row1181
import Circulant.Certificates.Row1182
import Circulant.Certificates.Row1183

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block38

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 950 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1159.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1160.saturated⟩
  · exact ⟨17, 159, by decide, by decide, by decide, by decide, Certificate1161.saturated⟩
  · exact ⟨15, 61, by decide, by decide, by decide, by decide, Certificate1162.saturated⟩
  · exact ⟨19, 359, by decide, by decide, by decide, by decide, Certificate1163.saturated⟩
  · exact ⟨27, 16279, by decide, by decide, by decide, by decide, Certificate1164.saturated⟩
  · exact ⟨17, 159, by decide, by decide, by decide, by decide, Certificate1165.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1166.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate1167.saturated⟩
  · exact ⟨14, 79, by decide, by decide, by decide, by decide, Certificate1168.saturated⟩
  · exact ⟨8, 11, by decide, by decide, by decide, by decide, Certificate1169.saturated⟩
  · exact ⟨19, 359, by decide, by decide, by decide, by decide, Certificate1170.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1171.saturated⟩
  · exact ⟨48, 15955922, by decide, by decide, by decide, by decide, Certificate1172.saturated⟩
  · exact ⟨17, 378, by decide, by decide, by decide, by decide, Certificate1173.saturated⟩
  · exact ⟨17, 187, by decide, by decide, by decide, by decide, Certificate1174.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1175.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1176.saturated⟩
  · exact ⟨17, 95, by decide, by decide, by decide, by decide, Certificate1177.saturated⟩
  · exact ⟨17, 317, by decide, by decide, by decide, by decide, Certificate1178.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1179.saturated⟩
  · exact ⟨17, 143, by decide, by decide, by decide, by decide, Certificate1180.saturated⟩
  · exact ⟨15, 183, by decide, by decide, by decide, by decide, Certificate1181.saturated⟩
  · exact ⟨19, 973, by decide, by decide, by decide, by decide, Certificate1182.saturated⟩
  · exact ⟨18, 125, by decide, by decide, by decide, by decide, Certificate1183.saturated⟩

end Seven.Verified.Block38
