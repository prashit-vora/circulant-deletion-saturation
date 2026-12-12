import Circulant.VerifiedBlock
import Circulant.Certificates.Row1109
import Circulant.Certificates.Row1110
import Circulant.Certificates.Row1111
import Circulant.Certificates.Row1112
import Circulant.Certificates.Row1113
import Circulant.Certificates.Row1114
import Circulant.Certificates.Row1115
import Circulant.Certificates.Row1116
import Circulant.Certificates.Row1117
import Circulant.Certificates.Row1118
import Circulant.Certificates.Row1119
import Circulant.Certificates.Row1120
import Circulant.Certificates.Row1121
import Circulant.Certificates.Row1122
import Circulant.Certificates.Row1123
import Circulant.Certificates.Row1124
import Circulant.Certificates.Row1125
import Circulant.Certificates.Row1126
import Circulant.Certificates.Row1127
import Circulant.Certificates.Row1128
import Circulant.Certificates.Row1129
import Circulant.Certificates.Row1130
import Circulant.Certificates.Row1131
import Circulant.Certificates.Row1132
import Circulant.Certificates.Row1133

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block36

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 900 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 15, by decide, by decide, by decide, by decide, Certificate1109.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1110.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1111.saturated⟩
  · exact ⟨19, 79, by decide, by decide, by decide, by decide, Certificate1112.saturated⟩
  · exact ⟨23, 2476, by decide, by decide, by decide, by decide, Certificate1113.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate1114.saturated⟩
  · exact ⟨17, 143, by decide, by decide, by decide, by decide, Certificate1115.saturated⟩
  · exact ⟨15, 119, by decide, by decide, by decide, by decide, Certificate1116.saturated⟩
  · exact ⟨18, 119, by decide, by decide, by decide, by decide, Certificate1117.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1118.saturated⟩
  · exact ⟨17, 315, by decide, by decide, by decide, by decide, Certificate1119.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1120.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1121.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1122.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate1123.saturated⟩
  · exact ⟨19, 223, by decide, by decide, by decide, by decide, Certificate1124.saturated⟩
  · exact ⟨11, 39, by decide, by decide, by decide, by decide, Certificate1125.saturated⟩
  · exact ⟨11, 51, by decide, by decide, by decide, by decide, Certificate1126.saturated⟩
  · exact ⟨20, 237, by decide, by decide, by decide, by decide, Certificate1127.saturated⟩
  · exact ⟨18, 118, by decide, by decide, by decide, by decide, Certificate1128.saturated⟩
  · exact ⟨23, 951, by decide, by decide, by decide, by decide, Certificate1129.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1130.saturated⟩
  · exact ⟨18, 111, by decide, by decide, by decide, by decide, Certificate1131.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1132.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1133.saturated⟩

end Seven.Verified.Block36
