import Circulant.Representatives
import Circulant.Assembly

namespace Seven

theorem complete_representative : maskGraph 7 (reps7 (Fin.last 1043)) = ⊤ := by
  apply SimpleGraph.ext
  funext x y
  apply propext
  revert x y
  decide +kernel

end Seven
