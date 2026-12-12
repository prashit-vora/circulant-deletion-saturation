import Circulant.VerifiedBlock
import Circulant.Certificates.Row1034
import Circulant.Certificates.Row1035
import Circulant.Certificates.Row1036
import Circulant.Certificates.Row1037
import Circulant.Certificates.Row1038
import Circulant.Certificates.Row1039
import Circulant.Certificates.Row1040
import Circulant.Certificates.Row1041
import Circulant.Certificates.Row1042
import Circulant.Certificates.Row1043
import Circulant.Certificates.Row1044
import Circulant.Certificates.Row1045
import Circulant.Certificates.Row1046
import Circulant.Certificates.Row1047
import Circulant.Certificates.Row1048
import Circulant.Certificates.Row1049
import Circulant.Certificates.Row1050
import Circulant.Certificates.Row1051
import Circulant.Certificates.Row1052
import Circulant.Certificates.Row1053
import Circulant.Certificates.Row1054
import Circulant.Certificates.Row1055
import Circulant.Certificates.Row1056
import Circulant.Certificates.Row1057
import Circulant.Certificates.Row1058

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block33

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 825 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1034.saturated⟩
  · exact ⟨17, 122, by decide, by decide, by decide, by decide, Certificate1035.saturated⟩
  · exact ⟨22, 237, by decide, by decide, by decide, by decide, Certificate1036.saturated⟩
  · exact ⟨23, 443, by decide, by decide, by decide, by decide, Certificate1037.saturated⟩
  · exact ⟨23, 251, by decide, by decide, by decide, by decide, Certificate1038.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate1039.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1040.saturated⟩
  · exact ⟨16, 61, by decide, by decide, by decide, by decide, Certificate1041.saturated⟩
  · exact ⟨11, 27, by decide, by decide, by decide, by decide, Certificate1042.saturated⟩
  · exact ⟨15, 158, by decide, by decide, by decide, by decide, Certificate1043.saturated⟩
  · exact ⟨18, 125, by decide, by decide, by decide, by decide, Certificate1044.saturated⟩
  · exact ⟨11, 27, by decide, by decide, by decide, by decide, Certificate1045.saturated⟩
  · exact ⟨15, 167, by decide, by decide, by decide, by decide, Certificate1046.saturated⟩
  · exact ⟨17, 378, by decide, by decide, by decide, by decide, Certificate1047.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate1048.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate1049.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1050.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1051.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate1052.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate1053.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate1054.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1055.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1056.saturated⟩
  · exact ⟨15, 167, by decide, by decide, by decide, by decide, Certificate1057.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1058.saturated⟩

end Seven.Verified.Block33
