import Circulant.VerifiedBlock
import Circulant.Certificates.Row834
import Circulant.Certificates.Row835
import Circulant.Certificates.Row836
import Circulant.Certificates.Row837
import Circulant.Certificates.Row838
import Circulant.Certificates.Row839
import Circulant.Certificates.Row840
import Circulant.Certificates.Row841
import Circulant.Certificates.Row842
import Circulant.Certificates.Row843
import Circulant.Certificates.Row844
import Circulant.Certificates.Row845
import Circulant.Certificates.Row846
import Circulant.Certificates.Row847
import Circulant.Certificates.Row848
import Circulant.Certificates.Row849
import Circulant.Certificates.Row850
import Circulant.Certificates.Row851
import Circulant.Certificates.Row852
import Circulant.Certificates.Row853
import Circulant.Certificates.Row854
import Circulant.Certificates.Row855
import Circulant.Certificates.Row856
import Circulant.Certificates.Row857
import Circulant.Certificates.Row858

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block25

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 625 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate834.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate835.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate836.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate837.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate838.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate839.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate840.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate841.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate842.saturated⟩
  · exact ⟨16, 47, by decide, by decide, by decide, by decide, Certificate843.saturated⟩
  · exact ⟨10, 7, by decide, by decide, by decide, by decide, Certificate844.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate845.saturated⟩
  · exact ⟨15, 53, by decide, by decide, by decide, by decide, Certificate846.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate847.saturated⟩
  · exact ⟨15, 53, by decide, by decide, by decide, by decide, Certificate848.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate849.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate850.saturated⟩
  · exact ⟨18, 46, by decide, by decide, by decide, by decide, Certificate851.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate852.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate853.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate854.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate855.saturated⟩
  · exact ⟨19, 664, by decide, by decide, by decide, by decide, Certificate856.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate857.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate858.saturated⟩

end Seven.Verified.Block25
