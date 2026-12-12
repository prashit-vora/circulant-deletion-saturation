import Circulant.VerifiedBlock
import Circulant.Certificates.Row309
import Circulant.Certificates.Row310
import Circulant.Certificates.Row311
import Circulant.Certificates.Row312
import Circulant.Certificates.Row313
import Circulant.Certificates.Row314
import Circulant.Certificates.Row315
import Circulant.Certificates.Row316
import Circulant.Certificates.Row317
import Circulant.Certificates.Row318
import Circulant.Certificates.Row319
import Circulant.Certificates.Row320
import Circulant.Certificates.Row321
import Circulant.Certificates.Row322
import Circulant.Certificates.Row323
import Circulant.Certificates.Row324
import Circulant.Certificates.Row325
import Circulant.Certificates.Row326
import Circulant.Certificates.Row327
import Circulant.Certificates.Row328
import Circulant.Certificates.Row329
import Circulant.Certificates.Row330
import Circulant.Certificates.Row331
import Circulant.Certificates.Row332
import Circulant.Certificates.Row333

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block4

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 100 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate309.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate310.saturated⟩
  · exact ⟨11, 6, by decide, by decide, by decide, by decide, Certificate311.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate312.saturated⟩
  · exact ⟨15, 13, by decide, by decide, by decide, by decide, Certificate313.saturated⟩
  · exact ⟨23, 206, by decide, by decide, by decide, by decide, Certificate314.saturated⟩
  · exact ⟨17, 26, by decide, by decide, by decide, by decide, Certificate315.saturated⟩
  · exact ⟨16, 26, by decide, by decide, by decide, by decide, Certificate316.saturated⟩
  · exact ⟨15, 22, by decide, by decide, by decide, by decide, Certificate317.saturated⟩
  · exact ⟨15, 19, by decide, by decide, by decide, by decide, Certificate318.saturated⟩
  · exact ⟨13, 69, by decide, by decide, by decide, by decide, Certificate319.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate320.saturated⟩
  · exact ⟨14, 13, by decide, by decide, by decide, by decide, Certificate321.saturated⟩
  · exact ⟨9, 6, by decide, by decide, by decide, by decide, Certificate322.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate323.saturated⟩
  · exact ⟨13, 67, by decide, by decide, by decide, by decide, Certificate324.saturated⟩
  · exact ⟨9, 5, by decide, by decide, by decide, by decide, Certificate325.saturated⟩
  · exact ⟨16, 26, by decide, by decide, by decide, by decide, Certificate326.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate327.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate328.saturated⟩
  · exact ⟨13, 13, by decide, by decide, by decide, by decide, Certificate329.saturated⟩
  · exact ⟨10, 3, by decide, by decide, by decide, by decide, Certificate330.saturated⟩
  · exact ⟨13, 11, by decide, by decide, by decide, by decide, Certificate331.saturated⟩
  · exact ⟨11, 5, by decide, by decide, by decide, by decide, Certificate332.saturated⟩
  · exact ⟨11, 9, by decide, by decide, by decide, by decide, Certificate333.saturated⟩

end Seven.Verified.Block4
