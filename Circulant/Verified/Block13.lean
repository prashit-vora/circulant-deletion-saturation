import Circulant.VerifiedBlock
import Circulant.Certificates.Row534
import Circulant.Certificates.Row535
import Circulant.Certificates.Row536
import Circulant.Certificates.Row537
import Circulant.Certificates.Row538
import Circulant.Certificates.Row539
import Circulant.Certificates.Row540
import Circulant.Certificates.Row541
import Circulant.Certificates.Row542
import Circulant.Certificates.Row543
import Circulant.Certificates.Row544
import Circulant.Certificates.Row545
import Circulant.Certificates.Row546
import Circulant.Certificates.Row547
import Circulant.Certificates.Row548
import Circulant.Certificates.Row549
import Circulant.Certificates.Row550
import Circulant.Certificates.Row551
import Circulant.Certificates.Row552
import Circulant.Certificates.Row553
import Circulant.Certificates.Row554
import Circulant.Certificates.Row555
import Circulant.Certificates.Row556
import Circulant.Certificates.Row557
import Circulant.Certificates.Row558

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block13

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 325 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate534.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate535.saturated⟩
  · exact ⟨12, 7, by decide, by decide, by decide, by decide, Certificate536.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate537.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate538.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate539.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate540.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate541.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate542.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate543.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate544.saturated⟩
  · exact ⟨12, 7, by decide, by decide, by decide, by decide, Certificate545.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate546.saturated⟩
  · exact ⟨13, 26, by decide, by decide, by decide, by decide, Certificate547.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate548.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate549.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate550.saturated⟩
  · exact ⟨23, 229, by decide, by decide, by decide, by decide, Certificate551.saturated⟩
  · exact ⟨15, 141, by decide, by decide, by decide, by decide, Certificate552.saturated⟩
  · exact ⟨16, 39, by decide, by decide, by decide, by decide, Certificate553.saturated⟩
  · exact ⟨15, 35, by decide, by decide, by decide, by decide, Certificate554.saturated⟩
  · exact ⟨16, 43, by decide, by decide, by decide, by decide, Certificate555.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate556.saturated⟩
  · exact ⟨14, 22, by decide, by decide, by decide, by decide, Certificate557.saturated⟩
  · exact ⟨18, 124, by decide, by decide, by decide, by decide, Certificate558.saturated⟩

end Seven.Verified.Block13
