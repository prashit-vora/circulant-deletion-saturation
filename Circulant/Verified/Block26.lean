import Circulant.VerifiedBlock
import Circulant.Certificates.Row859
import Circulant.Certificates.Row860
import Circulant.Certificates.Row861
import Circulant.Certificates.Row862
import Circulant.Certificates.Row863
import Circulant.Certificates.Row864
import Circulant.Certificates.Row865
import Circulant.Certificates.Row866
import Circulant.Certificates.Row867
import Circulant.Certificates.Row868
import Circulant.Certificates.Row869
import Circulant.Certificates.Row870
import Circulant.Certificates.Row871
import Circulant.Certificates.Row872
import Circulant.Certificates.Row873
import Circulant.Certificates.Row874
import Circulant.Certificates.Row875
import Circulant.Certificates.Row876
import Circulant.Certificates.Row877
import Circulant.Certificates.Row878
import Circulant.Certificates.Row879
import Circulant.Certificates.Row880
import Circulant.Certificates.Row881
import Circulant.Certificates.Row882
import Circulant.Certificates.Row883

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block26

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 650 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate859.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate860.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate861.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate862.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate863.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate864.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate865.saturated⟩
  · exact ⟨10, 7, by decide, by decide, by decide, by decide, Certificate866.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate867.saturated⟩
  · exact ⟨15, 47, by decide, by decide, by decide, by decide, Certificate868.saturated⟩
  · exact ⟨17, 303, by decide, by decide, by decide, by decide, Certificate869.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate870.saturated⟩
  · exact ⟨19, 158, by decide, by decide, by decide, by decide, Certificate871.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate872.saturated⟩
  · exact ⟨15, 53, by decide, by decide, by decide, by decide, Certificate873.saturated⟩
  · exact ⟨7, 5, by decide, by decide, by decide, by decide, Certificate874.saturated⟩
  · exact ⟨11, 13, by decide, by decide, by decide, by decide, Certificate875.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate876.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate877.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate878.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate879.saturated⟩
  · exact ⟨30, 1005, by decide, by decide, by decide, by decide, Certificate880.saturated⟩
  · exact ⟨15, 42, by decide, by decide, by decide, by decide, Certificate881.saturated⟩
  · exact ⟨15, 42, by decide, by decide, by decide, by decide, Certificate882.saturated⟩
  · exact ⟨23, 125, by decide, by decide, by decide, by decide, Certificate883.saturated⟩

end Seven.Verified.Block26
