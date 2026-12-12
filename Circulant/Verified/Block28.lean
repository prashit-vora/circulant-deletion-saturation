import Circulant.VerifiedBlock
import Circulant.Certificates.Row909
import Circulant.Certificates.Row910
import Circulant.Certificates.Row911
import Circulant.Certificates.Row912
import Circulant.Certificates.Row913
import Circulant.Certificates.Row914
import Circulant.Certificates.Row915
import Circulant.Certificates.Row916
import Circulant.Certificates.Row917
import Circulant.Certificates.Row918
import Circulant.Certificates.Row919
import Circulant.Certificates.Row920
import Circulant.Certificates.Row921
import Circulant.Certificates.Row922
import Circulant.Certificates.Row923
import Circulant.Certificates.Row924
import Circulant.Certificates.Row925
import Circulant.Certificates.Row926
import Circulant.Certificates.Row927
import Circulant.Certificates.Row928
import Circulant.Certificates.Row929
import Circulant.Certificates.Row930
import Circulant.Certificates.Row931
import Circulant.Certificates.Row932
import Circulant.Certificates.Row933

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block28

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 700 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate909.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate910.saturated⟩
  · exact ⟨17, 55, by decide, by decide, by decide, by decide, Certificate911.saturated⟩
  · exact ⟨17, 287, by decide, by decide, by decide, by decide, Certificate912.saturated⟩
  · exact ⟨27, 12659, by decide, by decide, by decide, by decide, Certificate913.saturated⟩
  · exact ⟨17, 126, by decide, by decide, by decide, by decide, Certificate914.saturated⟩
  · exact ⟨20, 151, by decide, by decide, by decide, by decide, Certificate915.saturated⟩
  · exact ⟨19, 359, by decide, by decide, by decide, by decide, Certificate916.saturated⟩
  · exact ⟨15, 53, by decide, by decide, by decide, by decide, Certificate917.saturated⟩
  · exact ⟨19, 87, by decide, by decide, by decide, by decide, Certificate918.saturated⟩
  · exact ⟨19, 157, by decide, by decide, by decide, by decide, Certificate919.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate920.saturated⟩
  · exact ⟨16, 79, by decide, by decide, by decide, by decide, Certificate921.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate922.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate923.saturated⟩
  · exact ⟨20, 94, by decide, by decide, by decide, by decide, Certificate924.saturated⟩
  · exact ⟨18, 143, by decide, by decide, by decide, by decide, Certificate925.saturated⟩
  · exact ⟨13, 23, by decide, by decide, by decide, by decide, Certificate926.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate927.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate928.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate929.saturated⟩
  · exact ⟨15, 157, by decide, by decide, by decide, by decide, Certificate930.saturated⟩
  · exact ⟨17, 79, by decide, by decide, by decide, by decide, Certificate931.saturated⟩
  · exact ⟨19, 555, by decide, by decide, by decide, by decide, Certificate932.saturated⟩
  · exact ⟨18, 111, by decide, by decide, by decide, by decide, Certificate933.saturated⟩

end Seven.Verified.Block28
