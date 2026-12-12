import Circulant.VerifiedBlock
import Circulant.Certificates.Row559
import Circulant.Certificates.Row560
import Circulant.Certificates.Row561
import Circulant.Certificates.Row562
import Circulant.Certificates.Row563
import Circulant.Certificates.Row564
import Circulant.Certificates.Row565
import Circulant.Certificates.Row566
import Circulant.Certificates.Row567
import Circulant.Certificates.Row568
import Circulant.Certificates.Row569
import Circulant.Certificates.Row570
import Circulant.Certificates.Row571
import Circulant.Certificates.Row572
import Circulant.Certificates.Row573
import Circulant.Certificates.Row574
import Circulant.Certificates.Row575
import Circulant.Certificates.Row576
import Circulant.Certificates.Row577
import Circulant.Certificates.Row578
import Circulant.Certificates.Row579
import Circulant.Certificates.Row580
import Circulant.Certificates.Row581
import Circulant.Certificates.Row582
import Circulant.Certificates.Row583

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block14

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 350 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate559.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate560.saturated⟩
  · exact ⟨11, 13, by decide, by decide, by decide, by decide, Certificate561.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate562.saturated⟩
  · exact ⟨13, 90, by decide, by decide, by decide, by decide, Certificate563.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate564.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate565.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate566.saturated⟩
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate567.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate568.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate569.saturated⟩
  · exact ⟨16, 26, by decide, by decide, by decide, by decide, Certificate570.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate571.saturated⟩
  · exact ⟨11, 13, by decide, by decide, by decide, by decide, Certificate572.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate573.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate574.saturated⟩
  · exact ⟨8, 3, by decide, by decide, by decide, by decide, Certificate575.saturated⟩
  · exact ⟨11, 7, by decide, by decide, by decide, by decide, Certificate576.saturated⟩
  · exact ⟨15, 139, by decide, by decide, by decide, by decide, Certificate577.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate578.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate579.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate580.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate581.saturated⟩
  · exact ⟨23, 1147, by decide, by decide, by decide, by decide, Certificate582.saturated⟩
  · exact ⟨9, 10, by decide, by decide, by decide, by decide, Certificate583.saturated⟩

end Seven.Verified.Block14
