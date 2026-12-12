import Circulant.VerifiedBlock
import Circulant.Certificates.Row459
import Circulant.Certificates.Row460
import Circulant.Certificates.Row461
import Circulant.Certificates.Row462
import Circulant.Certificates.Row463
import Circulant.Certificates.Row464
import Circulant.Certificates.Row465
import Circulant.Certificates.Row466
import Circulant.Certificates.Row467
import Circulant.Certificates.Row468
import Circulant.Certificates.Row469
import Circulant.Certificates.Row470
import Circulant.Certificates.Row471
import Circulant.Certificates.Row472
import Circulant.Certificates.Row473
import Circulant.Certificates.Row474
import Circulant.Certificates.Row475
import Circulant.Certificates.Row476
import Circulant.Certificates.Row477
import Circulant.Certificates.Row478
import Circulant.Certificates.Row479
import Circulant.Certificates.Row480
import Circulant.Certificates.Row481
import Circulant.Certificates.Row482
import Circulant.Certificates.Row483

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block10

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 250 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 11, by decide, by decide, by decide, by decide, Certificate459.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate460.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate461.saturated⟩
  · exact ⟨18, 46, by decide, by decide, by decide, by decide, Certificate462.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate463.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate464.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate465.saturated⟩
  · exact ⟨17, 23, by decide, by decide, by decide, by decide, Certificate466.saturated⟩
  · exact ⟨16, 30, by decide, by decide, by decide, by decide, Certificate467.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate468.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate469.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate470.saturated⟩
  · exact ⟨16, 19, by decide, by decide, by decide, by decide, Certificate471.saturated⟩
  · exact ⟨15, 21, by decide, by decide, by decide, by decide, Certificate472.saturated⟩
  · exact ⟨29, 10342, by decide, by decide, by decide, by decide, Certificate473.saturated⟩
  · exact ⟨17, 78, by decide, by decide, by decide, by decide, Certificate474.saturated⟩
  · exact ⟨17, 78, by decide, by decide, by decide, by decide, Certificate475.saturated⟩
  · exact ⟨17, 91, by decide, by decide, by decide, by decide, Certificate476.saturated⟩
  · exact ⟨21, 252, by decide, by decide, by decide, by decide, Certificate477.saturated⟩
  · exact ⟨20, 89, by decide, by decide, by decide, by decide, Certificate478.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate479.saturated⟩
  · exact ⟨16, 30, by decide, by decide, by decide, by decide, Certificate480.saturated⟩
  · exact ⟨15, 54, by decide, by decide, by decide, by decide, Certificate481.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate482.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate483.saturated⟩

end Seven.Verified.Block10
