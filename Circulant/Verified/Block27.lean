import Circulant.VerifiedBlock
import Circulant.Certificates.Row884
import Circulant.Certificates.Row885
import Circulant.Certificates.Row886
import Circulant.Certificates.Row887
import Circulant.Certificates.Row888
import Circulant.Certificates.Row889
import Circulant.Certificates.Row890
import Circulant.Certificates.Row891
import Circulant.Certificates.Row892
import Circulant.Certificates.Row893
import Circulant.Certificates.Row894
import Circulant.Certificates.Row895
import Circulant.Certificates.Row896
import Circulant.Certificates.Row897
import Circulant.Certificates.Row898
import Circulant.Certificates.Row899
import Circulant.Certificates.Row900
import Circulant.Certificates.Row901
import Circulant.Certificates.Row902
import Circulant.Certificates.Row903
import Circulant.Certificates.Row904
import Circulant.Certificates.Row905
import Circulant.Certificates.Row906
import Circulant.Certificates.Row907
import Circulant.Certificates.Row908

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block27

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 675 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨23, 591, by decide, by decide, by decide, by decide, Certificate884.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate885.saturated⟩
  · exact ⟨19, 119, by decide, by decide, by decide, by decide, Certificate886.saturated⟩
  · exact ⟨19, 109, by decide, by decide, by decide, by decide, Certificate887.saturated⟩
  · exact ⟨19, 94, by decide, by decide, by decide, by decide, Certificate888.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate889.saturated⟩
  · exact ⟨15, 151, by decide, by decide, by decide, by decide, Certificate890.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate891.saturated⟩
  · exact ⟨19, 111, by decide, by decide, by decide, by decide, Certificate892.saturated⟩
  · exact ⟨18, 79, by decide, by decide, by decide, by decide, Certificate893.saturated⟩
  · exact ⟨20, 215, by decide, by decide, by decide, by decide, Certificate894.saturated⟩
  · exact ⟨28, 6395, by decide, by decide, by decide, by decide, Certificate895.saturated⟩
  · exact ⟨21, 1133, by decide, by decide, by decide, by decide, Certificate896.saturated⟩
  · exact ⟨17, 106, by decide, by decide, by decide, by decide, Certificate897.saturated⟩
  · exact ⟨17, 91, by decide, by decide, by decide, by decide, Certificate898.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate899.saturated⟩
  · exact ⟨17, 303, by decide, by decide, by decide, by decide, Certificate900.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate901.saturated⟩
  · exact ⟨19, 359, by decide, by decide, by decide, by decide, Certificate902.saturated⟩
  · exact ⟨16, 39, by decide, by decide, by decide, by decide, Certificate903.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate904.saturated⟩
  · exact ⟨13, 15, by decide, by decide, by decide, by decide, Certificate905.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate906.saturated⟩
  · exact ⟨15, 167, by decide, by decide, by decide, by decide, Certificate907.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate908.saturated⟩

end Seven.Verified.Block27
