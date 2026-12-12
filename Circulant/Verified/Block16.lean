import Circulant.VerifiedBlock
import Circulant.Certificates.Row609
import Circulant.Certificates.Row610
import Circulant.Certificates.Row611
import Circulant.Certificates.Row612
import Circulant.Certificates.Row613
import Circulant.Certificates.Row614
import Circulant.Certificates.Row615
import Circulant.Certificates.Row616
import Circulant.Certificates.Row617
import Circulant.Certificates.Row618
import Circulant.Certificates.Row619
import Circulant.Certificates.Row620
import Circulant.Certificates.Row621
import Circulant.Certificates.Row622
import Circulant.Certificates.Row623
import Circulant.Certificates.Row624
import Circulant.Certificates.Row625
import Circulant.Certificates.Row626
import Circulant.Certificates.Row627
import Circulant.Certificates.Row628
import Circulant.Certificates.Row629
import Circulant.Certificates.Row630
import Circulant.Certificates.Row631
import Circulant.Certificates.Row632
import Circulant.Certificates.Row633

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block16

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 400 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨16, 23, by decide, by decide, by decide, by decide, Certificate609.saturated⟩
  · exact ⟨17, 78, by decide, by decide, by decide, by decide, Certificate610.saturated⟩
  · exact ⟨9, 10, by decide, by decide, by decide, by decide, Certificate611.saturated⟩
  · exact ⟨14, 91, by decide, by decide, by decide, by decide, Certificate612.saturated⟩
  · exact ⟨17, 75, by decide, by decide, by decide, by decide, Certificate613.saturated⟩
  · exact ⟨16, 27, by decide, by decide, by decide, by decide, Certificate614.saturated⟩
  · exact ⟨19, 710, by decide, by decide, by decide, by decide, Certificate615.saturated⟩
  · exact ⟨15, 39, by decide, by decide, by decide, by decide, Certificate616.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate617.saturated⟩
  · exact ⟨19, 590, by decide, by decide, by decide, by decide, Certificate618.saturated⟩
  · exact ⟨23, 221, by decide, by decide, by decide, by decide, Certificate619.saturated⟩
  · exact ⟨16, 27, by decide, by decide, by decide, by decide, Certificate620.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate621.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate622.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate623.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate624.saturated⟩
  · exact ⟨17, 313, by decide, by decide, by decide, by decide, Certificate625.saturated⟩
  · exact ⟨19, 94, by decide, by decide, by decide, by decide, Certificate626.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate627.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate628.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate629.saturated⟩
  · exact ⟨17, 302, by decide, by decide, by decide, by decide, Certificate630.saturated⟩
  · exact ⟨17, 75, by decide, by decide, by decide, by decide, Certificate631.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate632.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate633.saturated⟩

end Seven.Verified.Block16
