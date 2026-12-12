import Circulant.VerifiedBlock
import Circulant.Certificates.Row409
import Circulant.Certificates.Row410
import Circulant.Certificates.Row411
import Circulant.Certificates.Row412
import Circulant.Certificates.Row413
import Circulant.Certificates.Row414
import Circulant.Certificates.Row415
import Circulant.Certificates.Row416
import Circulant.Certificates.Row417
import Circulant.Certificates.Row418
import Circulant.Certificates.Row419
import Circulant.Certificates.Row420
import Circulant.Certificates.Row421
import Circulant.Certificates.Row422
import Circulant.Certificates.Row423
import Circulant.Certificates.Row424
import Circulant.Certificates.Row425
import Circulant.Certificates.Row426
import Circulant.Certificates.Row427
import Circulant.Certificates.Row428
import Circulant.Certificates.Row429
import Circulant.Certificates.Row430
import Circulant.Certificates.Row431
import Circulant.Certificates.Row432
import Circulant.Certificates.Row433

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block8

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 200 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate409.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate410.saturated⟩
  · exact ⟨16, 19, by decide, by decide, by decide, by decide, Certificate411.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate412.saturated⟩
  · exact ⟨9, 3, by decide, by decide, by decide, by decide, Certificate413.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate414.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate415.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate416.saturated⟩
  · exact ⟨11, 10, by decide, by decide, by decide, by decide, Certificate417.saturated⟩
  · exact ⟨7, 10, by decide, by decide, by decide, by decide, Certificate418.saturated⟩
  · exact ⟨16, 19, by decide, by decide, by decide, by decide, Certificate419.saturated⟩
  · exact ⟨17, 83, by decide, by decide, by decide, by decide, Certificate420.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate421.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate422.saturated⟩
  · exact ⟨15, 150, by decide, by decide, by decide, by decide, Certificate423.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate424.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate425.saturated⟩
  · exact ⟨13, 74, by decide, by decide, by decide, by decide, Certificate426.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate427.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate428.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate429.saturated⟩
  · exact ⟨16, 14, by decide, by decide, by decide, by decide, Certificate430.saturated⟩
  · exact ⟨13, 69, by decide, by decide, by decide, by decide, Certificate431.saturated⟩
  · exact ⟨11, 44, by decide, by decide, by decide, by decide, Certificate432.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate433.saturated⟩

end Seven.Verified.Block8
