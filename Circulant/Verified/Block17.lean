import Circulant.VerifiedBlock
import Circulant.Certificates.Row634
import Circulant.Certificates.Row635
import Circulant.Certificates.Row636
import Circulant.Certificates.Row637
import Circulant.Certificates.Row638
import Circulant.Certificates.Row639
import Circulant.Certificates.Row640
import Circulant.Certificates.Row641
import Circulant.Certificates.Row642
import Circulant.Certificates.Row643
import Circulant.Certificates.Row644
import Circulant.Certificates.Row645
import Circulant.Certificates.Row646
import Circulant.Certificates.Row647
import Circulant.Certificates.Row648
import Circulant.Certificates.Row649
import Circulant.Certificates.Row650
import Circulant.Certificates.Row651
import Circulant.Certificates.Row652
import Circulant.Certificates.Row653
import Circulant.Certificates.Row654
import Circulant.Certificates.Row655
import Circulant.Certificates.Row656
import Circulant.Certificates.Row657
import Circulant.Certificates.Row658

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block17

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 425 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate634.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate635.saturated⟩
  · exact ⟨11, 7, by decide, by decide, by decide, by decide, Certificate636.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate637.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate638.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate639.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate640.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate641.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate642.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate643.saturated⟩
  · exact ⟨15, 15, by decide, by decide, by decide, by decide, Certificate644.saturated⟩
  · exact ⟨17, 283, by decide, by decide, by decide, by decide, Certificate645.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate646.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate647.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate648.saturated⟩
  · exact ⟨13, 90, by decide, by decide, by decide, by decide, Certificate649.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate650.saturated⟩
  · exact ⟨14, 19, by decide, by decide, by decide, by decide, Certificate651.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate652.saturated⟩
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate653.saturated⟩
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate654.saturated⟩
  · exact ⟨12, 14, by decide, by decide, by decide, by decide, Certificate655.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate656.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate657.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate658.saturated⟩

end Seven.Verified.Block17
