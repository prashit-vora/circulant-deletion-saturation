import Circulant.VerifiedBlock
import Circulant.Certificates.Row1084
import Circulant.Certificates.Row1085
import Circulant.Certificates.Row1086
import Circulant.Certificates.Row1087
import Circulant.Certificates.Row1088
import Circulant.Certificates.Row1089
import Circulant.Certificates.Row1090
import Circulant.Certificates.Row1091
import Circulant.Certificates.Row1092
import Circulant.Certificates.Row1093
import Circulant.Certificates.Row1094
import Circulant.Certificates.Row1095
import Circulant.Certificates.Row1096
import Circulant.Certificates.Row1097
import Circulant.Certificates.Row1098
import Circulant.Certificates.Row1099
import Circulant.Certificates.Row1100
import Circulant.Certificates.Row1101
import Circulant.Certificates.Row1102
import Circulant.Certificates.Row1103
import Circulant.Certificates.Row1104
import Circulant.Certificates.Row1105
import Circulant.Certificates.Row1106
import Circulant.Certificates.Row1107
import Circulant.Certificates.Row1108

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block35

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 875 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate1084.saturated⟩
  · exact ⟨15, 158, by decide, by decide, by decide, by decide, Certificate1085.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1086.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1087.saturated⟩
  · exact ⟨11, 27, by decide, by decide, by decide, by decide, Certificate1088.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate1089.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1090.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate1091.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1092.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate1093.saturated⟩
  · exact ⟨13, 30, by decide, by decide, by decide, by decide, Certificate1094.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1095.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1096.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate1097.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1098.saturated⟩
  · exact ⟨19, 223, by decide, by decide, by decide, by decide, Certificate1099.saturated⟩
  · exact ⟨12, 27, by decide, by decide, by decide, by decide, Certificate1100.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1101.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1102.saturated⟩
  · exact ⟨14, 79, by decide, by decide, by decide, by decide, Certificate1103.saturated⟩
  · exact ⟨15, 61, by decide, by decide, by decide, by decide, Certificate1104.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1105.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1106.saturated⟩
  · exact ⟨11, 42, by decide, by decide, by decide, by decide, Certificate1107.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate1108.saturated⟩

end Seven.Verified.Block35
