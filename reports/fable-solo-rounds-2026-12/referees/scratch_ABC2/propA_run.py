"""Prop A (g >= 5) global tests: L := omega^2 I with the zero scheme I placed at singular points."""
from global_tests import *
S456, S23, S25 = map(semigroup, [(4, 5, 6), (2, 3), (2, 5)])
f5 = series_vec(1, 0, [0, 0, 0, 0, 0, 1, 3, 0, 2, 7, 1])   # t^5+3t^6+2t^8+7t^9+t^10 in O
a = series_vec(1, 0, [0, 0, 0, 0, 1, 0, 5])                # t^4+5t^6
res = {}
# g=5: colength I = 5 at the <4,5,6> point, I'' = (f5, a): colength 2
res['P1'] = propA("<4,5,6>@0 + cusp@1, g=5, I (colength 5) at <4,5,6>", [('x', [0], S456), ('z', [1], S23)],
                  {'x': f5}, {'x': [f5, a]})
# g=6: <4,5,6>@0 (delta 4) + <2,5>@1 (delta 2); I colength 7 = 5 at x + 2 at y; I'' colength 3 = 2 at x + 1 at y
f2 = series_vec(1, 0, [0, 0, 1, 0, 4, 1])                  # s^2+4s^4+s^5 in <2,5>
res['P2'] = propA("<4,5,6>@0 + <2,5>@1, g=6, I split over both points", [('x', [0], S456), ('y', [1], S25)],
                  {'x': f5, 'y': f2}, {'x': [f5, a], 'y': [f2, series_vec(1, 0, [0, 0, 1])]})
# g=6 again, I'' concentrated differently: I'' at x colength 3 = (f5, t^4+5t^6, ?) -> use (a, t^5..)? take I''_x=(a)+m^2-type: gens [a, f5] colength 2 plus y colength 1
print("RESULTS:", res, flush=True)
