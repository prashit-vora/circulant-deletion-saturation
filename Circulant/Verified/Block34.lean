import Circulant.VerifiedBlock
import Circulant.Certificates.Row1059
import Circulant.Certificates.Row1060
import Circulant.Certificates.Row1061
import Circulant.Certificates.Row1062
import Circulant.Certificates.Row1063
import Circulant.Certificates.Row1064
import Circulant.Certificates.Row1065
import Circulant.Certificates.Row1066
import Circulant.Certificates.Row1067
import Circulant.Certificates.Row1068
import Circulant.Certificates.Row1069
import Circulant.Certificates.Row1070
import Circulant.Certificates.Row1071
import Circulant.Certificates.Row1072
import Circulant.Certificates.Row1073
import Circulant.Certificates.Row1074
import Circulant.Certificates.Row1075
import Circulant.Certificates.Row1076
import Circulant.Certificates.Row1077
import Circulant.Certificates.Row1078
import Circulant.Certificates.Row1079
import Circulant.Certificates.Row1080
import Circulant.Certificates.Row1081
import Circulant.Certificates.Row1082
import Circulant.Certificates.Row1083

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block34

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 850 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1059.saturated⟩
  · exact ⟨19, 244, by decide, by decide, by decide, by decide, Certificate1060.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1061.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1062.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1063.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1064.saturated⟩
  · exact ⟨11, 13, by decide, by decide, by decide, by decide, Certificate1065.saturated⟩
  · exact ⟨19, 110, by decide, by decide, by decide, by decide, Certificate1066.saturated⟩
  · exact ⟨13, 30, by decide, by decide, by decide, by decide, Certificate1067.saturated⟩
  · exact ⟨19, 749, by decide, by decide, by decide, by decide, Certificate1068.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1069.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1070.saturated⟩
  · exact ⟨20, 303, by decide, by decide, by decide, by decide, Certificate1071.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1072.saturated⟩
  · exact ⟨14, 47, by decide, by decide, by decide, by decide, Certificate1073.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate1074.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate1075.saturated⟩
  · exact ⟨18, 119, by decide, by decide, by decide, by decide, Certificate1076.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1077.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1078.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1079.saturated⟩
  · exact ⟨17, 283, by decide, by decide, by decide, by decide, Certificate1080.saturated⟩
  · exact ⟨19, 571, by decide, by decide, by decide, by decide, Certificate1081.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1082.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1083.saturated⟩

end Seven.Verified.Block34
