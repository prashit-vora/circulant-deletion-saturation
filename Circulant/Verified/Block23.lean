import Circulant.VerifiedBlock
import Circulant.Certificates.Row784
import Circulant.Certificates.Row785
import Circulant.Certificates.Row786
import Circulant.Certificates.Row787
import Circulant.Certificates.Row788
import Circulant.Certificates.Row789
import Circulant.Certificates.Row790
import Circulant.Certificates.Row791
import Circulant.Certificates.Row792
import Circulant.Certificates.Row793
import Circulant.Certificates.Row794
import Circulant.Certificates.Row795
import Circulant.Certificates.Row796
import Circulant.Certificates.Row797
import Circulant.Certificates.Row798
import Circulant.Certificates.Row799
import Circulant.Certificates.Row800
import Circulant.Certificates.Row801
import Circulant.Certificates.Row802
import Circulant.Certificates.Row803
import Circulant.Certificates.Row804
import Circulant.Certificates.Row805
import Circulant.Certificates.Row806
import Circulant.Certificates.Row807
import Circulant.Certificates.Row808

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block23

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 575 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 77, by decide, by decide, by decide, by decide, Certificate784.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate785.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate786.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate787.saturated⟩
  · exact ⟨17, 94, by decide, by decide, by decide, by decide, Certificate788.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate789.saturated⟩
  · exact ⟨32, 38679, by decide, by decide, by decide, by decide, Certificate790.saturated⟩
  · exact ⟨17, 45, by decide, by decide, by decide, by decide, Certificate791.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate792.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate793.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate794.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate795.saturated⟩
  · exact ⟨19, 555, by decide, by decide, by decide, by decide, Certificate796.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate797.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate798.saturated⟩
  · exact ⟨18, 59, by decide, by decide, by decide, by decide, Certificate799.saturated⟩
  · exact ⟨19, 61, by decide, by decide, by decide, by decide, Certificate800.saturated⟩
  · exact ⟨23, 428, by decide, by decide, by decide, by decide, Certificate801.saturated⟩
  · exact ⟨14, 23, by decide, by decide, by decide, by decide, Certificate802.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate803.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate804.saturated⟩
  · exact ⟨13, 30, by decide, by decide, by decide, by decide, Certificate805.saturated⟩
  · exact ⟨17, 47, by decide, by decide, by decide, by decide, Certificate806.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate807.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate808.saturated⟩

end Seven.Verified.Block23
