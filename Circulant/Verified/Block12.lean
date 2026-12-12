import Circulant.VerifiedBlock
import Circulant.Certificates.Row509
import Circulant.Certificates.Row510
import Circulant.Certificates.Row511
import Circulant.Certificates.Row512
import Circulant.Certificates.Row513
import Circulant.Certificates.Row514
import Circulant.Certificates.Row515
import Circulant.Certificates.Row516
import Circulant.Certificates.Row517
import Circulant.Certificates.Row518
import Circulant.Certificates.Row519
import Circulant.Certificates.Row520
import Circulant.Certificates.Row521
import Circulant.Certificates.Row522
import Circulant.Certificates.Row523
import Circulant.Certificates.Row524
import Circulant.Certificates.Row525
import Circulant.Certificates.Row526
import Circulant.Certificates.Row527
import Circulant.Certificates.Row528
import Circulant.Certificates.Row529
import Circulant.Certificates.Row530
import Circulant.Certificates.Row531
import Circulant.Certificates.Row532
import Circulant.Certificates.Row533

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block12

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 300 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨15, 13, by decide, by decide, by decide, by decide, Certificate509.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate510.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate511.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate512.saturated⟩
  · exact ⟨17, 45, by decide, by decide, by decide, by decide, Certificate513.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate514.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate515.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate516.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate517.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate518.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate519.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate520.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate521.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate522.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate523.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate524.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate525.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate526.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate527.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate528.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate529.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate530.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate531.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate532.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate533.saturated⟩

end Seven.Verified.Block12
