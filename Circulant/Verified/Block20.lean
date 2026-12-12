import Circulant.VerifiedBlock
import Circulant.Certificates.Row709
import Circulant.Certificates.Row710
import Circulant.Certificates.Row711
import Circulant.Certificates.Row712
import Circulant.Certificates.Row713
import Circulant.Certificates.Row714
import Circulant.Certificates.Row715
import Circulant.Certificates.Row716
import Circulant.Certificates.Row717
import Circulant.Certificates.Row718
import Circulant.Certificates.Row719
import Circulant.Certificates.Row720
import Circulant.Certificates.Row721
import Circulant.Certificates.Row722
import Circulant.Certificates.Row723
import Circulant.Certificates.Row724
import Circulant.Certificates.Row725
import Circulant.Certificates.Row726
import Circulant.Certificates.Row727
import Circulant.Certificates.Row728
import Circulant.Certificates.Row729
import Circulant.Certificates.Row730
import Circulant.Certificates.Row731
import Circulant.Certificates.Row732
import Circulant.Certificates.Row733

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block20

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 500 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 25, by decide, by decide, by decide, by decide, Certificate709.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate710.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate711.saturated⟩
  · exact ⟨8, 5, by decide, by decide, by decide, by decide, Certificate712.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate713.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate714.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate715.saturated⟩
  · exact ⟨11, 7, by decide, by decide, by decide, by decide, Certificate716.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate717.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate718.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate719.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate720.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate721.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate722.saturated⟩
  · exact ⟨12, 14, by decide, by decide, by decide, by decide, Certificate723.saturated⟩
  · exact ⟨18, 22, by decide, by decide, by decide, by decide, Certificate724.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate725.saturated⟩
  · exact ⟨23, 2206, by decide, by decide, by decide, by decide, Certificate726.saturated⟩
  · exact ⟨14, 29, by decide, by decide, by decide, by decide, Certificate727.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate728.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate729.saturated⟩
  · exact ⟨15, 39, by decide, by decide, by decide, by decide, Certificate730.saturated⟩
  · exact ⟨16, 15, by decide, by decide, by decide, by decide, Certificate731.saturated⟩
  · exact ⟨19, 109, by decide, by decide, by decide, by decide, Certificate732.saturated⟩
  · exact ⟨15, 23, by decide, by decide, by decide, by decide, Certificate733.saturated⟩

end Seven.Verified.Block20
