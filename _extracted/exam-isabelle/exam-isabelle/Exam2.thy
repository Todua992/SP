theory Exam2
  imports Add_Mult (* We here import a small library (the file Add_Mult.thy) with an addition 
                      function (add) and a multiplication function (mult) *)
begin


section \<open> Exam exercise 2: Exponentiation for Natural Numbers \<close>

text \<open>
  This exercise is about implementing an exponentiation function in Isabelle and proving a number
  of properties about it.

  Notice above that we are importing the file Add_Mult.thy. In order to solve this exercise on
  exponentiation you will need read Add_Mult.thy and understand the functions and lemmas in the
  file. The file is based on one of the course lectures.
\<close>


subsection \<open>Part 1: Defining exponentiation\<close>

(*
  Remember that exponentiation on natural numbers is repeated multiplication.
  E.g. 5\<^sup>3 = (5 * 5) * 5
  Here we are multiplying 5 repeatedly (3 times).
  Write a recursive function exp which implements exponentiation; in this exercise your code for exp
  must include a call to the mult function from Add_Mult.thy.
  There is a sketch here, but you need to replace undefined with code such that exponentiation is
  implemented.
*)

fun exp :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "exp n 0 = undefined"                       
| "exp n (Suc m) = undefined"


subsection \<open>Part 2: Testing the function\<close>

text \<open>
  Replace the below undefined with calls to the exp function on some concrete numbers.
  Check whether your function gives the expected result.
\<close>

value "undefined"
value "undefined"
value "undefined"
value "undefined"


subsection \<open>Part 3: Proving properties about exponentiation\<close>

text \<open>
  You now have to prove a number of lemmas to show that your exponentiation function works as
  intended.

  In each proof you will need to use one or more of the following techniques:
   * Induction on natural numbers.
   * Simplification.
   * Simplification using appropriate lemmas from Add_Mult.thy.

  Note: Some proofs may need you to use all of these techniques. Others may only require you to
        use some of them.

  Advise: When you are use Isabelle's simplifier, make sure you actually understand how it is
          proving the lemmas. One way to do this is to try to do the equational proofs also by hand
          on a piece of paper.
          A good way to find the proofs may actually be to do the equational rewriting by hand on
          a piece of paper first.
\<close>

lemma exp_Suc0_left: "exp (Suc 0) m = (Suc 0)"
  sorry

lemma exp_one_left: "exp 1 m = 1"
  sorry

lemma exp_Suc0_right: "exp n (Suc 0) = n"
  sorry

lemma exp_one_right: "exp n 1 = n"
  sorry

lemma exp_Suc_left: "exp n (Suc m) = mult n (exp n m)"
  sorry

lemma exp_Suc_right: "exp n (Suc m) = mult (exp n m) n"
  sorry


subsection \<open>Part 4: More challenging lemmas\<close>

lemma exp_add: "exp n (add m k) = mult (exp n m) (exp n k)"
  sorry

lemma exp_mult: "exp n (mult m k) = exp (exp n m) k"
  sorry

end

