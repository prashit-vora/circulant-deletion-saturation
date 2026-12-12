import Circulant.VerifiedBlock
import Circulant.Certificates.Row684
import Circulant.Certificates.Row685
import Circulant.Certificates.Row686
import Circulant.Certificates.Row687
import Circulant.Certificates.Row688
import Circulant.Certificates.Row689
import Circulant.Certificates.Row690
import Circulant.Certificates.Row691
import Circulant.Certificates.Row692
import Circulant.Certificates.Row693
import Circulant.Certificates.Row694
import Circulant.Certificates.Row695
import Circulant.Certificates.Row696
import Circulant.Certificates.Row697
import Circulant.Certificates.Row698
import Circulant.Certificates.Row699
import Circulant.Certificates.Row700
import Circulant.Certificates.Row701
import Circulant.Certificates.Row702
import Circulant.Certificates.Row703
import Circulant.Certificates.Row704
import Circulant.Certificates.Row705
import Circulant.Certificates.Row706
import Circulant.Certificates.Row707
import Circulant.Certificates.Row708

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block19

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 475 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate684.saturated⟩
  · exact ⟨14, 53, by decide, by decide, by decide, by decide, Certificate685.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate686.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate687.saturated⟩
  · exact ⟨15, 13, by decide, by decide, by decide, by decide, Certificate688.saturated⟩
  · exact ⟨20, 94, by decide, by decide, by decide, by decide, Certificate689.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate690.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate691.saturated⟩
  · exact ⟨15, 13, by decide, by decide, by decide, by decide, Certificate692.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate693.saturated⟩
  · exact ⟨11, 11, by decide, by decide, by decide, by decide, Certificate694.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate695.saturated⟩
  · exact ⟨11, 7, by decide, by decide, by decide, by decide, Certificate696.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate697.saturated⟩
  · exact ⟨12, 11, by decide, by decide, by decide, by decide, Certificate698.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate699.saturated⟩
  · exact ⟨16, 29, by decide, by decide, by decide, by decide, Certificate700.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate701.saturated⟩
  · exact ⟨15, 29, by decide, by decide, by decide, by decide, Certificate702.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate703.saturated⟩
  · exact ⟨14, 52, by decide, by decide, by decide, by decide, Certificate704.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate705.saturated⟩
  · exact ⟨15, 43, by decide, by decide, by decide, by decide, Certificate706.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate707.saturated⟩
  · exact ⟨13, 21, by decide, by decide, by decide, by decide, Certificate708.saturated⟩

end Seven.Verified.Block19
