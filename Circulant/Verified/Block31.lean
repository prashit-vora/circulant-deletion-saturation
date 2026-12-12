import Circulant.VerifiedBlock
import Circulant.Certificates.Row984
import Circulant.Certificates.Row985
import Circulant.Certificates.Row986
import Circulant.Certificates.Row987
import Circulant.Certificates.Row988
import Circulant.Certificates.Row989
import Circulant.Certificates.Row990
import Circulant.Certificates.Row991
import Circulant.Certificates.Row992
import Circulant.Certificates.Row993
import Circulant.Certificates.Row994
import Circulant.Certificates.Row995
import Circulant.Certificates.Row996
import Circulant.Certificates.Row997
import Circulant.Certificates.Row998
import Circulant.Certificates.Row999
import Circulant.Certificates.Row1000
import Circulant.Certificates.Row1001
import Circulant.Certificates.Row1002
import Circulant.Certificates.Row1003
import Circulant.Certificates.Row1004
import Circulant.Certificates.Row1005
import Circulant.Certificates.Row1006
import Circulant.Certificates.Row1007
import Circulant.Certificates.Row1008

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block31

theorem checked (j : Fin 25) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex 775 25 (by decide) j).castSucc)).Adj := by
  fin_cases j
  · exact ⟨11, 39, by decide, by decide, by decide, by decide, Certificate984.saturated⟩
  · exact ⟨11, 39, by decide, by decide, by decide, by decide, Certificate985.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate986.saturated⟩
  · exact ⟨15, 53, by decide, by decide, by decide, by decide, Certificate987.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate988.saturated⟩
  · exact ⟨16, 43, by decide, by decide, by decide, by decide, Certificate989.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate990.saturated⟩
  · exact ⟨20, 174, by decide, by decide, by decide, by decide, Certificate991.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate992.saturated⟩
  · exact ⟨13, 27, by decide, by decide, by decide, by decide, Certificate993.saturated⟩
  · exact ⟨14, 27, by decide, by decide, by decide, by decide, Certificate994.saturated⟩
  · exact ⟨15, 167, by decide, by decide, by decide, by decide, Certificate995.saturated⟩
  · exact ⟨17, 59, by decide, by decide, by decide, by decide, Certificate996.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate997.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate998.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate999.saturated⟩
  · exact ⟨10, 11, by decide, by decide, by decide, by decide, Certificate1000.saturated⟩
  · exact ⟨12, 23, by decide, by decide, by decide, by decide, Certificate1001.saturated⟩
  · exact ⟨12, 13, by decide, by decide, by decide, by decide, Certificate1002.saturated⟩
  · exact ⟨11, 19, by decide, by decide, by decide, by decide, Certificate1003.saturated⟩
  · exact ⟨14, 75, by decide, by decide, by decide, by decide, Certificate1004.saturated⟩
  · exact ⟨11, 57, by decide, by decide, by decide, by decide, Certificate1005.saturated⟩
  · exact ⟨14, 39, by decide, by decide, by decide, by decide, Certificate1006.saturated⟩
  · exact ⟨29, 2940, by decide, by decide, by decide, by decide, Certificate1007.saturated⟩
  · exact ⟨16, 116, by decide, by decide, by decide, by decide, Certificate1008.saturated⟩

end Seven.Verified.Block31
