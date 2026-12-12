import Circulant.VerifiedBlock
import Circulant.Certificates.Row1009
import Circulant.Certificates.Row1010
import Circulant.Certificates.Row1011
import Circulant.Certificates.Row1012
import Circulant.Certificates.Row1013
import Circulant.Certificates.Row1014
import Circulant.Certificates.Row1015
import Circulant.Certificates.Row1016
import Circulant.Certificates.Row1017
import Circulant.Certificates.Row1018
import Circulant.Certificates.Row1019
import Circulant.Certificates.Row1020
import Circulant.Certificates.Row1021
import Circulant.Certificates.Row1022
import Circulant.Certificates.Row1023
import Circulant.Certificates.Row1024
import Circulant.Certificates.Row1025
import Circulant.Certificates.Row1026
import Circulant.Certificates.Row1027
import Circulant.Certificates.Row1028
import Circulant.Certificates.Row1029
import Circulant.Certificates.Row1030
import Circulant.Certificates.Row1031
import Circulant.Certificates.Row1032
import Circulant.Certificates.Row1033

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block32

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 800 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨28, 6385, by decide, by decide, by decide, by decide, Certificate1009.saturated⟩
  · exact ⟨14, 15, by decide, by decide, by decide, by decide, Certificate1010.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate1011.saturated⟩
  · exact ⟨15, 143, by decide, by decide, by decide, by decide, Certificate1012.saturated⟩
  · exact ⟨21, 175, by decide, by decide, by decide, by decide, Certificate1013.saturated⟩
  · exact ⟨23, 734, by decide, by decide, by decide, by decide, Certificate1014.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1015.saturated⟩
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate1016.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate1017.saturated⟩
  · exact ⟨18, 55, by decide, by decide, by decide, by decide, Certificate1018.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate1019.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate1020.saturated⟩
  · exact ⟨13, 15, by decide, by decide, by decide, by decide, Certificate1021.saturated⟩
  · exact ⟨19, 223, by decide, by decide, by decide, by decide, Certificate1022.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate1023.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate1024.saturated⟩
  · exact ⟨19, 119, by decide, by decide, by decide, by decide, Certificate1025.saturated⟩
  · exact ⟨20, 189, by decide, by decide, by decide, by decide, Certificate1026.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate1027.saturated⟩
  · exact ⟨20, 94, by decide, by decide, by decide, by decide, Certificate1028.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate1029.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate1030.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate1031.saturated⟩
  · exact ⟨29, 31126, by decide, by decide, by decide, by decide, Certificate1032.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1033.saturated⟩

end Seven.Verified.Block32
