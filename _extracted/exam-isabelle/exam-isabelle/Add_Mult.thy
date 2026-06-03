chapter \<open> Library for addition and multiplication \<close>

theory Add_Mult
imports Main
begin

subsection \<open> Addition \<close>

text \<open>
  Here is addition and its lemmas as seen in the lecture.
\<close>

fun add :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "add 0 m = m"
| "add (Suc n) m = Suc (add n m)"

value "add (Suc (Suc 0)) (Suc (Suc (Suc 0)))"

lemma add_0:
  "add n 0 = n"
proof (induction n)
  case 0
  then show ?case
    apply simp
    done
next
  case (Suc n)
  then show ?case
    apply simp 
    done
qed

lemma add_Suc:
  "add n (Suc m) = Suc (add n m)"
proof (induction n)
  case 0
  then show ?case
    apply simp
    done
next
  case (Suc n)
  then show ?case
    apply simp
    done
qed

lemma add_commute: 
  "add n m = add m n"
proof (induction n)
  case 0
  then show ?case 
    apply (simp add: add_0[of m] add.simps(1)[of m])
    done
next
  case (Suc n)
  then show ?case
    apply (simp add: add_Suc)
    done
qed

lemma add_assoc:
  "add (add n m) k = add n (add m k)"
proof (induction n)
  case 0
  then show ?case
    apply simp
    done
next
  case (Suc n)
  then show ?case
    apply simp
    done
qed

lemma add_left_commute:
  "add n (add m k) = add m (add n k)"
  using add_assoc add_commute add_assoc 
  apply simp
  done

subsection \<open> Multiplication \<close>

text \<open>
  The following definition implements multiplication on @{typ nat}.
\<close>
fun mult :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "mult 0 m = 0"
| "mult (Suc n) m = add (mult n m) m"

text \<open>
  Here follows a number of lemmas.
\<close>

lemma mult_0: "mult n 0 = 0"
proof (induction n)
  case 0
  then show ?case
    apply simp 
    done
next
  case (Suc n)
  then show ?case 
    apply simp
    done
qed

lemma mult_Suc: "mult n (Suc m) = add n (mult n m)"
proof (induction n)
  case 0
  then show ?case
    apply simp 
    done
next
  case (Suc n)
  then show ?case 
    using add_Suc add_assoc apply simp
    done
qed

lemma mult_add_distrib2:
  "mult k (add n m) = add (mult k n) (mult k m)"
proof (induction k)
  case 0
  then show ?case
    apply simp
    done
next
  case (Suc k)
  then show ?case 
    apply(simp add: add_commute add_assoc add_left_commute)
    done
qed

lemma mult_add_distrib1:
  "mult (add n m) k = add (mult n k) (mult m k)"
proof (induction n)
  case 0
  then show ?case 
    apply simp
    done
next
  case (Suc n)
  then show ?case 
    apply(simp_all add: add_Suc add_commute add_assoc add_left_commute)
    done
qed

lemma mult_commute: "mult n m = mult m n"
proof (induction n)
  case 0
  then show ?case 
    using mult_0 apply simp
    done
next
  case (Suc n)
  then show ?case 
    apply(simp_all add: mult_Suc add_commute)
    done
qed

lemma mult_assoc:
  "mult (mult n m) k = mult n (mult m k)"
proof (induction n)
  case 0
  then show ?case
    apply simp
    done
next
  case (Suc n)
  then show ?case
    apply(simp add: mult_add_distrib1)
    done
qed

lemma mult_assoc_sym:
  "mult n (mult m k) = mult (mult n m) k"
  using mult_assoc[symmetric] (* Here we are using symmetric to get the symmetric version of
                                 mult_assoc. Feel free to use this technique in your proofs if you
                                 need it. *)
  apply simp
  done

end

