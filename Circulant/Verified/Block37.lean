import Circulant.VerifiedBlock
import Circulant.Certificates.Row1134
import Circulant.Certificates.Row1135
import Circulant.Certificates.Row1136
import Circulant.Certificates.Row1137
import Circulant.Certificates.Row1138
import Circulant.Certificates.Row1139
import Circulant.Certificates.Row1140
import Circulant.Certificates.Row1141
import Circulant.Certificates.Row1142
import Circulant.Certificates.Row1143
import Circulant.Certificates.Row1144
import Circulant.Certificates.Row1145
import Circulant.Certificates.Row1146
import Circulant.Certificates.Row1147
import Circulant.Certificates.Row1148
import Circulant.Certificates.Row1149
import Circulant.Certificates.Row1150
import Circulant.Certificates.Row1151
import Circulant.Certificates.Row1152
import Circulant.Certificates.Row1153
import Circulant.Certificates.Row1154
import Circulant.Certificates.Row1155
import Circulant.Certificates.Row1156
import Circulant.Certificates.Row1157
import Circulant.Certificates.Row1158

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block37

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 925 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨16, 61, by decide, by decide, by decide, by decide, Certificate1134.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1135.saturated⟩
  · exact ⟨17, 347, by decide, by decide, by decide, by decide, Certificate1136.saturated⟩
  · exact ⟨17, 91, by decide, by decide, by decide, by decide, Certificate1137.saturated⟩
  · exact ⟨18, 215, by decide, by decide, by decide, by decide, Certificate1138.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1139.saturated⟩
  · exact ⟨34, 84920, by decide, by decide, by decide, by decide, Certificate1140.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1141.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1142.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1143.saturated⟩
  · exact ⟨15, 143, by decide, by decide, by decide, by decide, Certificate1144.saturated⟩
  · exact ⟨17, 315, by decide, by decide, by decide, by decide, Certificate1145.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate1146.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1147.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate1148.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1149.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate1150.saturated⟩
  · exact ⟨16, 61, by decide, by decide, by decide, by decide, Certificate1151.saturated⟩
  · exact ⟨8, 11, by decide, by decide, by decide, by decide, Certificate1152.saturated⟩
  · exact ⟨17, 126, by decide, by decide, by decide, by decide, Certificate1153.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate1154.saturated⟩
  · exact ⟨17, 126, by decide, by decide, by decide, by decide, Certificate1155.saturated⟩
  · exact ⟨16, 117, by decide, by decide, by decide, by decide, Certificate1156.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1157.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate1158.saturated⟩

end Seven.Verified.Block37
