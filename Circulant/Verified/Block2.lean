import Circulant.VerifiedBlock
import Circulant.Certificates.Row259
import Circulant.Certificates.Row260
import Circulant.Certificates.Row261
import Circulant.Certificates.Row262
import Circulant.Certificates.Row263
import Circulant.Certificates.Row264
import Circulant.Certificates.Row265
import Circulant.Certificates.Row266
import Circulant.Certificates.Row267
import Circulant.Certificates.Row268
import Circulant.Certificates.Row269
import Circulant.Certificates.Row270
import Circulant.Certificates.Row271
import Circulant.Certificates.Row272
import Circulant.Certificates.Row273
import Circulant.Certificates.Row274
import Circulant.Certificates.Row275
import Circulant.Certificates.Row276
import Circulant.Certificates.Row277
import Circulant.Certificates.Row278
import Circulant.Certificates.Row279
import Circulant.Certificates.Row280
import Circulant.Certificates.Row281
import Circulant.Certificates.Row282
import Circulant.Certificates.Row283

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block2

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 50 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate259.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate260.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate261.saturated⟩
  · exact ⟨15, 131, by decide, by decide, by decide, by decide, Certificate262.saturated⟩
  · exact ⟨11, 17, by decide, by decide, by decide, by decide, Certificate263.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate264.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate265.saturated⟩
  · exact ⟨9, 17, by decide, by decide, by decide, by decide, Certificate266.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate267.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate268.saturated⟩
  · exact ⟨16, 13, by decide, by decide, by decide, by decide, Certificate269.saturated⟩
  · exact ⟨44, 1117358, by decide, by decide, by decide, by decide, Certificate270.saturated⟩
  · exact ⟨14, 41, by decide, by decide, by decide, by decide, Certificate271.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate272.saturated⟩
  · exact ⟨13, 14, by decide, by decide, by decide, by decide, Certificate273.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate274.saturated⟩
  · exact ⟨15, 19, by decide, by decide, by decide, by decide, Certificate275.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate276.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate277.saturated⟩
  · exact ⟨12, 6, by decide, by decide, by decide, by decide, Certificate278.saturated⟩
  · exact ⟨9, 17, by decide, by decide, by decide, by decide, Certificate279.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate280.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate281.saturated⟩
  · exact ⟨11, 3, by decide, by decide, by decide, by decide, Certificate282.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate283.saturated⟩

end Seven.Verified.Block2
