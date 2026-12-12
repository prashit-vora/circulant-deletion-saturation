import Circulant.VerifiedBlock
import Circulant.Certificates.Row434
import Circulant.Certificates.Row435
import Circulant.Certificates.Row436
import Circulant.Certificates.Row437
import Circulant.Certificates.Row438
import Circulant.Certificates.Row439
import Circulant.Certificates.Row440
import Circulant.Certificates.Row441
import Circulant.Certificates.Row442
import Circulant.Certificates.Row443
import Circulant.Certificates.Row444
import Circulant.Certificates.Row445
import Circulant.Certificates.Row446
import Circulant.Certificates.Row447
import Circulant.Certificates.Row448
import Circulant.Certificates.Row449
import Circulant.Certificates.Row450
import Circulant.Certificates.Row451
import Circulant.Certificates.Row452
import Circulant.Certificates.Row453
import Circulant.Certificates.Row454
import Circulant.Certificates.Row455
import Circulant.Certificates.Row456
import Circulant.Certificates.Row457
import Circulant.Certificates.Row458

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block9

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 225 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate434.saturated⟩
  · exact ⟨9, 3, by decide, by decide, by decide, by decide, Certificate435.saturated⟩
  · exact ⟨9, 3, by decide, by decide, by decide, by decide, Certificate436.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate437.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate438.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate439.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate440.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate441.saturated⟩
  · exact ⟨15, 19, by decide, by decide, by decide, by decide, Certificate442.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate443.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate444.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate445.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate446.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate447.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate448.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate449.saturated⟩
  · exact ⟨9, 3, by decide, by decide, by decide, by decide, Certificate450.saturated⟩
  · exact ⟨7, 10, by decide, by decide, by decide, by decide, Certificate451.saturated⟩
  · exact ⟨14, 7, by decide, by decide, by decide, by decide, Certificate452.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate453.saturated⟩
  · exact ⟨14, 7, by decide, by decide, by decide, by decide, Certificate454.saturated⟩
  · exact ⟨15, 54, by decide, by decide, by decide, by decide, Certificate455.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate456.saturated⟩
  · exact ⟨13, 7, by decide, by decide, by decide, by decide, Certificate457.saturated⟩
  · exact ⟨20, 667, by decide, by decide, by decide, by decide, Certificate458.saturated⟩

end Seven.Verified.Block9
