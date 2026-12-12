import Circulant.VerifiedBlock
import Circulant.Certificates.Row934
import Circulant.Certificates.Row935
import Circulant.Certificates.Row936
import Circulant.Certificates.Row937
import Circulant.Certificates.Row938
import Circulant.Certificates.Row939
import Circulant.Certificates.Row940
import Circulant.Certificates.Row941
import Circulant.Certificates.Row942
import Circulant.Certificates.Row943
import Circulant.Certificates.Row944
import Circulant.Certificates.Row945
import Circulant.Certificates.Row946
import Circulant.Certificates.Row947
import Circulant.Certificates.Row948
import Circulant.Certificates.Row949
import Circulant.Certificates.Row950
import Circulant.Certificates.Row951
import Circulant.Certificates.Row952
import Circulant.Certificates.Row953
import Circulant.Certificates.Row954
import Circulant.Certificates.Row955
import Circulant.Certificates.Row956
import Circulant.Certificates.Row957
import Circulant.Certificates.Row958

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block29

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 725 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨17, 91, by decide, by decide, by decide, by decide, Certificate934.saturated⟩
  · exact ⟨15, 39, by decide, by decide, by decide, by decide, Certificate935.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate936.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate937.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate938.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate939.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate940.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate941.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate942.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate943.saturated⟩
  · exact ⟨17, 327, by decide, by decide, by decide, by decide, Certificate944.saturated⟩
  · exact ⟨21, 167, by decide, by decide, by decide, by decide, Certificate945.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate946.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate947.saturated⟩
  · exact ⟨15, 54, by decide, by decide, by decide, by decide, Certificate948.saturated⟩
  · exact ⟨16, 47, by decide, by decide, by decide, by decide, Certificate949.saturated⟩
  · exact ⟨17, 79, by decide, by decide, by decide, by decide, Certificate950.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate951.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate952.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate953.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate954.saturated⟩
  · exact ⟨15, 167, by decide, by decide, by decide, by decide, Certificate955.saturated⟩
  · exact ⟨17, 55, by decide, by decide, by decide, by decide, Certificate956.saturated⟩
  · exact ⟨17, 61, by decide, by decide, by decide, by decide, Certificate957.saturated⟩
  · exact ⟨21, 158, by decide, by decide, by decide, by decide, Certificate958.saturated⟩

end Seven.Verified.Block29
