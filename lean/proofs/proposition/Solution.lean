-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S1.Phase.SturmianComplexityPalindromicLength

theorem wishpool_solution : wishpool_target_prop := by
  intro u α B hcomplexity hfreq hB
  have h :=
    D5.S1.Phase.SturmianPalindromicLength.sturmian_complexity_log_limsup_lower_bound
      (u := u) (α := α) (B := B) hB hfreq hcomplexity
  exact lt_of_lt_of_le h.1 h.2
