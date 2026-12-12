import Circulant.VerifiedBlock
import Circulant.Certificates.Row959
import Circulant.Certificates.Row960
import Circulant.Certificates.Row961
import Circulant.Certificates.Row962
import Circulant.Certificates.Row963
import Circulant.Certificates.Row964
import Circulant.Certificates.Row965
import Circulant.Certificates.Row966
import Circulant.Certificates.Row967
import Circulant.Certificates.Row968
import Circulant.Certificates.Row969
import Circulant.Certificates.Row970
import Circulant.Certificates.Row971
import Circulant.Certificates.Row972
import Circulant.Certificates.Row973
import Circulant.Certificates.Row974
import Circulant.Certificates.Row975
import Circulant.Certificates.Row976
import Circulant.Certificates.Row977
import Circulant.Certificates.Row978
import Circulant.Certificates.Row979
import Circulant.Certificates.Row980
import Circulant.Certificates.Row981
import Circulant.Certificates.Row982
import Circulant.Certificates.Row983

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block30

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 750 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate959.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate960.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate961.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate962.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate963.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate964.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate965.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate966.saturated⟩
  · exact ⟨16, 55, by decide, by decide, by decide, by decide, Certificate967.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate968.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate969.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate970.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate971.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate972.saturated⟩
  · exact ⟨15, 151, by decide, by decide, by decide, by decide, Certificate973.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate974.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate975.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate976.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate977.saturated⟩
  · exact ⟨13, 30, by decide, by decide, by decide, by decide, Certificate978.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate979.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate980.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate981.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate982.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate983.saturated⟩

end Seven.Verified.Block30
