/-
Axiom audit of the headline results: the theorems `README.md` presents under
"The classical theorems", "What is proved", "Four exponentials in transcendence
degree one" and "What is assumed", the two theorems of `Diaz/Palomar.lean`, and
every root of the blueprint (`root = true` in `blueprint/nodes/*.toml`).

lean-proof-guard (the `guard` job of CI, `headline_audit_file` in lean-proof-guard.toml)
runs this file and fails unless every theorem below
depends on `propext`, `Classical.choice` and `Quot.sound` only. It is a module, like
every `.lean` file of the repository; `#print axioms` reads the axioms of imported
theorems across module boundaries, from the summary each `.olean` records (Lean 4.35
and later). lean-proof-guard's environment audit recomputes them from the declarations' bodies, and
`scripts/check_ledgers.py` checks that this list, the blueprint and `comparator.json`
agree.
-/
module

import Diaz

-- The classical theorems (README table); the five already listed further down
-- (`hermite_lindemann`, `four_exponentials_trdeg_one`, Baker, the Cartesian
-- Schwarz lemma and Schneider–Lang) are not repeated.
#print axioms linearIndependent_exp
#print axioms algebraicIndependent_exp
#print axioms GelfondSchneider.gelfond_schneider
#print axioms Diaz.six_exponentials
#print axioms Diaz.two_algebraically_independent_of_exp_column
#print axioms Transcendence.exp_e_or_exp_e_sq_transcendental
#print axioms Diaz.transcendence_criterion
#print axioms Diaz.expPoly_zero_count
#print axioms Transcendence.singular_matrix_subspace_annihilating_pair
#print axioms Diaz.e_pi_transcendence

#print axioms Diaz.conj_eq_rho_div
#print axioms Diaz.conj_mem_hull
#print axioms Diaz.eqOn_hull
#print axioms Diaz.model_falsifies
#print axioms Diaz.conj_comm
#print axioms Diaz.exists_conj_intertwining
#print axioms Diaz.candidate_no_vanishing_coeff_Qbar
#print axioms Diaz.candidate_indistinguishable
#print axioms Diaz.four_nodes_candidate
#print axioms Diaz.no_vanishing_coeff_matrix
#print axioms Diaz.candidate_no_vanishing_coeff
#print axioms Diaz.hermite_lindemann
#print axioms Diaz.exists_ringHom_of_transcendental
#print axioms Diaz.four_exponentials_trdeg_one
#print axioms Diaz.diaz_of_exp_not_real_irrational_angle_period_aligned_norm_rat_mult
#print axioms Diaz.no_first_order_arithmetic_operator
#print axioms Diaz.kronecker_factorisation
#print axioms Diaz.exists_algHom_of_transcendental
#print axioms Diaz.coeff_indistinguishable
-- 2026-10-02: Baker's theorem by Schneider–Lang (E12), Diaz's (Qr2) in transcendence degree one (R2),
-- and the unconditional forms of the nodes that had carried Baker as a hypothesis (R3)
#print axioms Transcendence.baker_linear_forms_in_logarithms
#print axioms Transcendence.schneider_lang_cartesian
#print axioms Transcendence.cartesian_schwarz
#print axioms Diaz.baker_two_logs
#print axioms Diaz.diaz_2007_qr2_of_trdeg_one
#print axioms Diaz.candidate_log_mul_real_iff_rat_conj
#print axioms Diaz.no_algebraic_generalized_line_unconditional
#print axioms Diaz.candidate_one_log_saturation_unconditional
#print axioms Diaz.no_first_order_arithmetic_operator_unconditional
#print axioms Diaz.recip_pi_log_of_rational_quadratic_relation
#print axioms Diaz.dilog_half_irrational_or_exp_i_div_pi_transcendental
#print axioms Diaz.generic_circle_point_no_two_by_three_configuration
#print axioms Diaz.candidate_pair_dichotomy
#print axioms Diaz.candidate_axis_ratio
#print axioms Diaz.candidate_mixed_rigidity
#print axioms Diaz.cubic_product_eq_square_normal_form
#print axioms Diaz.two_by_three_configuration_forces_progression
#print axioms Diaz.circle_point_extension_carries_two_by_three_configuration
#print axioms Diaz.circle_hull_progression_contains_square_or_reciprocal
#print axioms Diaz.circle_point_extension_two_by_three_configuration_iff
#print axioms Diaz.circle_point_conjugate_pair_extension_carries_two_by_three_configuration
#print axioms Diaz.circle_point_conjugate_pair_extension_excludes_squares_and_reciprocals
#print axioms Diaz.circle_point_conjugate_pair_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.conj_stable_circle_point_extension_no_two_by_three_configuration
#print axioms Diaz.candidate_div_sq_sub_not_mem_logAlgTilde
#print axioms Diaz.polynomial_submodule_trailing_degrees_card
#print axioms Diaz.polynomial_submodule_mul_finrank_ge
#print axioms Diaz.rank_one_config_card_le_finrank_add_one
#print axioms Diaz.rank_one_config_separation_two
#print axioms Diaz.rank_one_config_separation
#print axioms Diaz.circle_point_config_card_le_four
#print axioms Diaz.generic_circle_point_config_is_two_by_two
#print axioms Diaz.circle_point_two_by_two_normal_form
#print axioms Diaz.circle_point_config_constant_matrix_det_ne_zero
#print axioms Diaz.two_by_two_config_critical_progression
#print axioms Diaz.two_sumset_iff_difference_count
#print axioms Diaz.laurent_hull_config_iff
#print axioms Diaz.power_pair_difference_count_iff
#print axioms Diaz.power_pair_hull_two_by_three_iff
#print axioms Diaz.four_pow_hull_no_two_by_three
#print axioms Diaz.algebraic_mem_span_logAlg_eq_zero
#print axioms Diaz.candidate_two_by_two_config_entry_not_mem_span_logAlg
#print axioms Diaz.candidate_power_pair_not_both_mem_logAlgTilde
#print axioms Diaz.circle_point_two_pole_extension_carries_two_by_three_configuration
#print axioms Diaz.circle_point_two_pole_extension_excludes_squares_and_reciprocals
#print axioms Diaz.circle_point_two_pole_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.candidate_two_pole_not_both_mem_logAlgTilde
#print axioms Diaz.candidate_sum_div_sq_sub_not_mem_logAlgTilde
#print axioms Diaz.candidate_im_mem_pi_rat_of_weak_schanuel
#print axioms Diaz.diaz_iff_single_relation_of_weak_schanuel
#print axioms Diaz.involution_pencil_space_carries_two_by_three_configuration
#print axioms Diaz.involution_pencil_space_excludes_squares_and_reciprocals
#print axioms Diaz.involution_pencil_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.laurent_case_two_configuration_invisible
#print axioms Diaz.conj_stable_real_pencil_space_carries_two_by_three_configuration
#print axioms Diaz.real_pencil_quartic_space_excludes_squares_and_reciprocals
#print axioms Diaz.conj_equivariant_degree_one_space_eq_real_pencil_space
#print axioms Diaz.diaz_of_weak_schanuel_and_kernel_schanuel
#print axioms Diaz.mobius_progression_space_contains_square_or_reciprocal
#print axioms Diaz.real_pencil_quartic_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.candidate_real_pencil_not_both_mem_logAlgTilde
#print axioms Diaz.progression_space_ratio_degree_le_two
#print axioms Diaz.quadratic_ratio_progression_space_eq_involution_pencil_space
#print axioms Diaz.progression_space_contains_square_or_reciprocal_or_eq_involution_pencil_space
#print axioms Diaz.laurent_cubic_space_excludes_squares_and_reciprocals
#print axioms Diaz.laurent_cubic_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.laurent_cubic_space_no_mobius_ratio_configuration
#print axioms Diaz.two_orbit_space_excludes_squares_and_reciprocals
#print axioms Diaz.two_orbit_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.conj_stable_two_orbit_space
#print axioms Diaz.quadratic_over_ratio_of_mem_progression_pair_span
#print axioms Diaz.progression_pair_span_ratio_degree_le_two
#print axioms Diaz.laurent_real_pencil_space_excludes_squares_and_reciprocals
#print axioms Diaz.laurent_real_pencil_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.laurent_real_pencil_space_contains_square_of_root
#print axioms Diaz.conj_swapped_two_orbit_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.cyclic_pair_space_excludes_squares_and_reciprocals
#print axioms Diaz.cyclic_pair_configuration_invisible_to_four_dimensional_extensions
#print axioms Diaz.cyclic_pair_space_no_mobius_ratio_configuration
#print axioms Diaz.polynomial_submodule_degrees_card
#print axioms Diaz.five_point_sumset_rigid
#print axioms Diaz.shifted_polynomial_hull_orders
#print axioms Diaz.config_shifted_polynomial_spans
#print axioms Diaz.rank_one_polynomial_matrix_factor
#print axioms Diaz.polynomial_hull_no_two_by_three_configuration
#print axioms Diaz.rank_one_config_inverse_adjoin
#print axioms Diaz.polynomial_hull_two_by_three_configuration_iff
#print axioms Diaz.real_polynomial_hull_no_two_by_three_configuration
#print axioms Diaz.logAlgTilde_adjoin_circle_point_no_two_by_three_configuration
#print axioms Diaz.degree_one_space_visible_to_four_dimensional_extensions_iff_cubic_over_quadratic
#print axioms Diaz.rational_degree_one_space_visible_to_four_dimensional_extensions_iff_natDegree_le
#print axioms Diaz.rational_pencil_space_visible_to_four_dimensional_extensions_iff_natDegree_le
#print axioms Diaz.laurent_conj_hull_two_by_three_configuration_iff
#print axioms Diaz.laurent_conj_hull_large_exponent_configuration_iff_real_pencil_class
#print axioms Diaz.cubic_window_conj_hull_two_by_three_configuration_iff_criterion
#print axioms Diaz.candidate_laurent_conj_hull_class_not_mem_logAlgTilde
#print axioms Diaz.laurent_conj_hull_configuration_classes_disjoint
#print axioms Diaz.logAlg_adjoin_circle_point_theorem_D
#print axioms Diaz.theorem_D_barrier
#print axioms Diaz.span_logAlg_theorem_D_properties
#print axioms Diaz.degree_two_configuration_normal_form
#print axioms Diaz.rational_space_two_by_three_configuration_iff
#print axioms Diaz.rational_conj_hull_two_by_three_configuration_iff
#print axioms Diaz.conj_hull_finrank_four_two_by_three_configuration_iff
#print axioms Diaz.conj_stable_degree_one_multiplier_space_visible_or_real_pencil_space
#print axioms Diaz.laurent_conj_hull_configuration_shape_iff_class
#print axioms Diaz.candidate_rational_conj_hull_criterion_not_mem_logAlgTilde
#print axioms Diaz.degree_two_configuration_multiplier_space_eq

-- Roy's strong six exponentials theorem from the multiplicity estimate `hME` (C1.4, 29 October 2026):
-- the README table row, the headline node and the linear subgroup theorem. `hME` is a hypothesis.
#print axioms Diaz.strongSixExponentials_of_multiplicityEstimateElem
#print axioms Diaz.strong_six_exponentials
#print axioms Diaz.linear_subgroup_transcendence

-- The Hilbert side of the multiplicity estimate (C1.1, 29 October 2026): the chain bound
-- (DALAG Th. 8.8 at finite level), the Hilbert side on hME's boxes, and the translates bound.
-- Unmixedness `hU : UnmixedHeight _` is a hypothesis of the chain bound and of the Hilbert side.
#print axioms Diaz.boxHilb_le_of_height
#print axioms Diaz.torus_hilbert_side
#print axioms Diaz.exists_card_mul_boxHilb_le_translates

-- Macaulay's unmixedness for polynomial rings (C1.2, 29 October 2026): `UnmixedHeight (MvPolynomial σ K)` for K
-- algebraically closed and σ finite, the inequality half (Macaulay 1916; Bruns–Herzog Th. 2.1.6), and the Hilbert
-- side of the multiplicity estimate over ℂ with `hU` supplied by it.
#print axioms Diaz.unmixedHeight_mvPolynomial
#print axioms Diaz.torus_hilbert_side_complex

-- The multiplicity estimate (C1.3, 30 October 2026): `hME`, the case G⁻ = {e} of DALAG Th. 8.1 for 𝔾ₐ^{A₀} × 𝔾ₘ^{A₁}
-- over ℂ in coordinates (the proof of DALAG §8.4 at finite level), and Roy's strong six exponentials theorem with no
-- hypothesis, as the platform node and as the library's proposition.
#print axioms Diaz.multiplicityEstimateElem
#print axioms Diaz.strong_six_exponentials_unconditional
#print axioms Diaz.strongSixExponentials
-- The results that took Roy's theorem as the hypothesis `hSSE`, with no hypothesis (Diaz/RoyUnconditional.lean).
#print axioms Diaz.span_insert_one_exp_mem_Qbar_eq_logAlgTilde
#print axioms Diaz.strong_six_exponentials_quotient_form_unconditional
#print axioms Diaz.diaz_2007_cor2_P1_unconditional
#print axioms Diaz.nonreal_two_point_fibre_pi_sq_unconditional
#print axioms Diaz.algebraic_modulus_log_multiplier_rational_unconditional
#print axioms Diaz.candidate_cube_and_axis_multiple_not_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_div_sq_sub_not_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_laurent_conj_hull_class_not_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_power_pair_not_both_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_rational_conj_hull_criterion_not_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_real_pencil_not_both_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_sum_div_sq_sub_not_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_two_pole_not_both_mem_logAlgTilde_unconditional
#print axioms Diaz.diaz_2007_cor1_PQ_unconditional
#print axioms Diaz.diaz_2007_cor2_P_consequences_unconditional
#print axioms Diaz.diaz_2007_cor3_Q_unconditional
#print axioms Diaz.diaz_2007_cor4_unconditional
#print axioms Diaz.diaz_2007_cor5_unconditional
#print axioms Diaz.diaz_2007_cor6_unconditional
#print axioms Diaz.diaz_2007_cor7_unconditional
#print axioms Diaz.diaz_2007_th4_unconditional
#print axioms Diaz.diaz_2007_th5_unconditional
#print axioms Diaz.diaz_2007_th6_unconditional
#print axioms Diaz.diaz_2007_th7_unconditional
#print axioms Diaz.logAlgTilde_adjoin_circle_point_no_two_by_three_configuration_unconditional
#print axioms Diaz.pi_powers_not_both_mem_logAlgTilde_unconditional
#print axioms Diaz.candidate_multiplier_module_unconditional
#print axioms Diaz.two_orbit_space_visible_to_four_dimensional_extensions_iff_common_zero
#print axioms Diaz.cyclic_space_visible_to_four_dimensional_extensions_iff_common_zero
#print axioms Diaz.invisible_two_orbit_space_u_multiplier_space_eq
#print axioms Diaz.invisible_cyclic_space_u_multiplier_space_eq
#print axioms Diaz.invisible_two_orbit_space_configuration_ratio_mobius
#print axioms Diaz.invisible_cyclic_space_configuration_ratio_mobius
#print axioms Diaz.conj_stable_invisible_quadratic_space_conj_ratio_mobius
#print axioms Diaz.five_exponentials
#print axioms Diaz.two_pow_pi_or_three_pow_pi_transcendental
#print axioms Diaz.exp_mul_or_exp_sq_mul_transcendental
#print axioms Diaz.quadric_trdeg_two_alg
#print axioms Diaz.log_modulus_forces_independence_alg
#print axioms Diaz.roy_field_lifts
#print axioms Diaz.roy_upsilon_dims
#print axioms Diaz.roy_intKer_image
#print axioms Diaz.roy_relation_rank_le
#print axioms Diaz.roy_period_space
#print axioms Diaz.roy_rational_adapted_basis
#print axioms Diaz.roy_semistable_node
#print axioms Diaz.roy_slope_bound
#print axioms Diaz.roy_theorem_four
#print axioms Diaz.roy_rank_bound
#print axioms Diaz.baker_columns_qbar_independent
#print axioms Diaz.dalag_cor_12_21
#print axioms Diaz.matrix_rank_le_of_zero_block
#print axioms Diaz.dalag_cor_12_22
#print axioms Diaz.dalag_cor_12_24
#print axioms Diaz.fischler_commute_of_trace
#print axioms Diaz.fischler_prop_5_5
#print axioms Diaz.remond_commuting_end
#print axioms Diaz.remond_commuting_subspaces
#print axioms Diaz.fischler_centralizer
#print axioms Diaz.fv_max_slope
#print axioms Diaz.fv_dot_orthogonal
#print axioms Diaz.fv_gram_zero_block
#print axioms Diaz.fv_semistable_core
#print axioms Diaz.fv_theorem_2_1
#print axioms Diaz.fv_two_by_three_lines
#print axioms Diaz.fv_theorem_1_2
#print axioms Diaz.fv_cor_1_4
#print axioms Diaz.fv_lambda_squares
#print axioms Diaz.roy_hull_transport
#print axioms Diaz.roy_theorem_four_exists
#print axioms Diaz.roy_theorem_five
#print axioms Diaz.roy_theorem_five_dmin
#print axioms Diaz.variations_hyperplane_bound
#print axioms Diaz.variations_theorem_2_11
#print axioms Diaz.role_cor_6_3
#print axioms Diaz.variations_cor_2_13_corrected
#print axioms Diaz.variations_cor_2_14
#print axioms Diaz.variations_cor_3_2
#print axioms Diaz.logAlg_exists_rat_basis
#print axioms Diaz.baker_rat_add_logAlg_free
#print axioms Diaz.roy_phi_closed_form_superadd
#print axioms Diaz.roy_lemma_phi
#print axioms Diaz.dalag_psi_floor_roy_phi
#print axioms Diaz.dalag_cor_11_15_psi
#print axioms Diaz.matrix_rank_map_field
#print axioms Diaz.dalag_cor_12_23
#print axioms Diaz.fv_rho_excess
#print axioms Diaz.fv_rho_inf
#print axioms Diaz.fv_rho_sInf
#print axioms Diaz.fv_finite_approx
#print axioms Diaz.fv_rank_quot_witness
#print axioms Diaz.fv_theorem_2_1_general
#print axioms Diaz.fv_theorem_2_1_rank
#print axioms Diaz.ratLogAlg_mem_iff
#print axioms Diaz.roy_rat_adapted_basis
#print axioms Diaz.roy_rat_relation_rank_le
#print axioms Diaz.roy_rat_period_space
#print axioms Diaz.roy_rat_semistable_node
#print axioms Diaz.roy_rat_slope_bound
#print axioms Diaz.roy_rat_theorem_five
#print axioms Diaz.dalag_cor_11_15_rat
#print axioms Diaz.dalag_lemma_12_9_dehomog
#print axioms Diaz.dalag_lemma_12_8_linear
#print axioms Diaz.dalag_lemma_12_9
#print axioms Diaz.dalag_cor_12_23_affine
#print axioms Diaz.roy_rat_theorem_four
#print axioms Diaz.dalag_prop_11_19_rat
#print axioms Diaz.dalag_prop_12_7_step
#print axioms Diaz.dalag_prop_12_7
#print axioms Diaz.dalag_prop_12_10
#print axioms Diaz.dalag_prop_12_13_iv_iii
#print axioms Diaz.dalag_conclusion_12_1_6
#print axioms Diaz.dalag_cor_12_14
#print axioms Diaz.dalag_prop_12_13
#print axioms Diaz.dalag_prop_12_13_i_ii
#print axioms Diaz.dalag_prop_12_13_i_ii_span
#print axioms Diaz.dalag_prop_12_13_ii_i
#print axioms Diaz.dalag_prop_12_13_ii_iv
#print axioms Diaz.dalag_prop_12_13_iii_ii
#print axioms Diaz.dalag_prop_12_2
#print axioms Diaz.dalag_prop_12_2_det
#print axioms Diaz.dalag_prop_12_2_ii
#print axioms Diaz.dalag_prop_12_2_split
#print axioms Diaz.dalag_prop_12_2_step
#print axioms Diaz.dalag_prop_12_6
#print axioms Diaz.dalag_remark_12_1_3
#print axioms Diaz.matrix_exists_rank_normal_form
#print axioms Diaz.fischler_centralizer_nb
#print axioms Diaz.fischler_cor_6_3
#print axioms Diaz.fischler_lemma_6_1
#print axioms Diaz.fischler_linear_pow_prod_mem
#print axioms Diaz.fischler_power_span_finrank
#print axioms Diaz.fischler_rational_hull
#print axioms Diaz.fischler_theorem_1_1
#print axioms Diaz.fischler_theorem_6_2_two
#print axioms Diaz.fischler_theorem_6_4_one
#print axioms Diaz.fischler_theorem_6_4_two
#print axioms Diaz.fv_cor_1_3
#print axioms Diaz.qbar_linearIndependent_complex
#print axioms Diaz.rational_common_kernel
#print axioms Diaz.rational_preimage_finrank
#print axioms Diaz.fischler_theorem_2_3
#print axioms Diaz.fischler_theorem_5_3
#print axioms Diaz.fischler_cor_6_5
#print axioms Diaz.fischler_prop_3_2_pencil
#print axioms Diaz.rational_proper_annihilator
#print axioms Diaz.fischler_theorem_4_2_pencil
#print axioms Diaz.fischler_theorem_2_1
#print axioms Diaz.fischler_prop_3_1_pencil
#print axioms Diaz.fischler_theorem_4_1_pencil
#print axioms Diaz.fischler_theorem_5_1
#print axioms Diaz.dalag_prop_12_5_card
#print axioms Diaz.dalag_prop_12_5
#print axioms Diaz.dalag_prop_12_5_matrix
#print axioms Diaz.four_exponentials_trdeg_one_of_singular
#print axioms Diaz.dalag_lemma_12_3
#print axioms Diaz.dalag_prop_12_4_step
#print axioms Diaz.dalag_prop_12_4
#print axioms Diaz.dalag_prop_12_2_second
#print axioms Diaz.dalag_remark_12_1_4
#print axioms Diaz.dalag_lemma_12_11
#print axioms Diaz.sylvester_hankel_kernel
#print axioms Diaz.hankel_form_eq_zero_on_degreeLT_iff
#print axioms Diaz.exists_mem_isCoprime_of_forall_exists_eval_ne_zero
#print axioms Diaz.exists_nondegenerate_trace_form_of_hankel_rank_eq_natDegree
#print axioms Diaz.mem_of_forall_dual_apply_eq_zero
#print axioms Diaz.reflect_comp_add_const_inverse_on_degree_le
#print axioms Diaz.reflect_comp_add_const_mul
#print axioms Diaz.two_by_three_configuration_of_mul_common_factor
#print axioms Diaz.two_mul_finrank_isotropic_le_of_trace_form_nondegenerate
#print axioms Diaz.two_mul_finrank_le_finrank_inf_hankel_ker_add_of_isotropic
#print axioms Diaz.exists_pencil_member_finrank_ker_ge
#print axioms Diaz.finite_setOf_hankel_ker_finrank_lt_along_line
#print axioms Diaz.finrank_ratio_mod_add_finrank_mul_mem_eq
#print axioms Diaz.mul_eq_zero_of_isotropic_eigenvector_of_mul_mem
#print axioms Diaz.sq_le_degreeLT_of_le_degreeLT
#print axioms Diaz.finrank_add_finrank_le_of_trace_form_orthogonal
#print axioms Diaz.two_by_three_configuration_of_pencil_kernel
#print axioms Diaz.two_mul_finrank_le_two_mul_finrank_inf_hankel_ker_add_rank
#print axioms Diaz.exists_algHom_of_mul_sub_smul_mem
#print axioms Diaz.exists_mul_mem_ker_of_mul_sub_smul_mem
#print axioms Diaz.exists_subalgebra_of_one_mem_of_mul_le
#print axioms Diaz.finrank_multiplier_add_one_of_finrank_sq_eq_succ
#print axioms Diaz.finrank_adjoinRoot_eq_natDegree
#print axioms Diaz.residue_pairing_degreeLT_nondegenerate
#print axioms Diaz.finrank_reflect_comp_add_const_image_eq
#print axioms Diaz.finrank_sq_reflect_comp_add_const_image_eq
#print axioms Diaz.reflect_comp_add_const_image_base_point_free_of_natDegree
#print axioms Diaz.reflect_comp_add_const_image_fixed_scheme
#print axioms Diaz.two_by_three_configuration_of_reflect_comp_add_const_image
#print axioms Diaz.finrank_sq_ratio_mod_add_of_mul_degreeLT_le_sq
#print axioms Diaz.two_by_three_configuration_of_degree_add_five_le_two_mul_finrank
#print axioms Diaz.two_by_three_configuration_of_degree_le_eight_of_pencil
#print axioms Diaz.two_by_three_configuration_of_mul_degreeLT_four_le
#print axioms Diaz.codim_one_subalgebra_adjoinRoot_eq_scalars_sup_conductor
#print axioms Diaz.hankel_ker_generators_dependent_of_not_two_by_three_configuration
#print axioms Diaz.exists_codim_two_ideal_of_finrank_sq_eq_succ
#print axioms Diaz.finrank_degreeLT_mk_mem_subalgebra_mul_eq
#print axioms Diaz.finrank_ker_mul_adjoinRoot_mk_le_natDegree
#print axioms Diaz.finrank_residue_orthogonal_subalgebra_eq_codim
#print axioms Diaz.two_by_three_configuration_of_common_root_or_degree_lt
#print axioms Diaz.annihilator_sq_vanishes_on_mul_degreeLT_of_max_hankel_rank
#print axioms Diaz.exists_subalgebra_codim_sub_two_of_isotropic_finrank_sq_eq_succ
#print axioms Diaz.finrank_pencil_ker_subalgebra_mul_add_ge
#print axioms Diaz.two_le_finrank_residue_orthogonal_degreeLT
#print axioms Diaz.exists_fixed_scheme_of_not_two_by_three_configuration
#print axioms Diaz.exists_quadratic_divisor_pencil_of_finrank_eq_six
#print axioms Diaz.exists_pencil_finrank_ker_subalgebra_mul_ge
#print axioms Diaz.exists_pencil_finrank_ker_ge_of_le_subalgebra_mul
#print axioms Diaz.two_by_three_configuration_of_le_subalgebra_mul
#print axioms Diaz.two_by_three_configuration_of_fixed_scheme_of_natDegree_eq
#print axioms Diaz.two_by_three_configuration_of_degree_2n_sub_4_of_finrank_sq_le

-- Blueprint roots that had no line here (ledger reconciliation, 11 December 2026). Every root of
-- blueprint/nodes is audited; scripts/check_ledgers.py checks it.
#print axioms Diaz.box_ray_lower_bound
#print axioms Diaz.det_pencil_eq_conic
#print axioms Diaz.diaz_of_strong_five_exponentials
#print axioms Diaz.exists_boxHilb_family
#print axioms Diaz.exists_translation_algEquiv
#print axioms Diaz.generic_period_never_enters
#print axioms Diaz.generic_quadratic_relation_is_norm
#print axioms Diaz.laurent_involution_class_space_cyclic_form
#print axioms Diaz.laurent_polynomial_class_conj_hull_two_orbit_form
#print axioms Diaz.laurent_real_pencil_class_space_u_multiplier_triple
#print axioms Diaz.le_hME_constant
#print axioms Diaz.log_pair_rigid_of_trdeg_one
#print axioms Diaz.log_two_log_three_not_both_rational
#print axioms Diaz.no_vanishing_coeff
#print axioms Diaz.power_hull_strong_six_exp_configuration_iff
#print axioms Diaz.recip_pi_log_of_torsion_rational_modulus
#print axioms Diaz.torsion_rational_modulus_unique
#print axioms Diaz.torus_coeff_poly

-- Pinned in Challenge.lean (comparator.json) and not audited above (11 December 2026).
#print axioms Diaz.diaz_iff_no_candidate
#print axioms Diaz.diaz_of_sfe
