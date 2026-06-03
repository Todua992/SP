theory Exam1 imports Main begin


section \<open> Exam exercise 1: Verified Friendship Match Algorithm \<close>


subsection \<open> Part 1: Datatype \<close>

text \<open>Imagine you are working at a competitor of Facebook and you have to develop an algorithm that
      suggests friends for your users based on their interests.

      Define a datatype named "interest" -- it should have two constructors without parameters: 
      "Music" and "Sports"\<close>

datatype interest = DEFINE THE DESCRIBED DATATYPE

term "Music :: interest" (* <-- After you have defined the datatype this should not give an error.
                                And Music should be colored black *)
term "Sports :: interest" (* <-- After you have defined the datatype this should not give an error.
                                And Sports should be colored black *)


text \<open>Consider now the following datatype for users:\<close>

datatype user = User string interest


text \<open>Here are two examples of strings:\<close> 

term "''Bjorn Borg''"
term "''John Lennon''"


text \<open>Replace the below undefined with two different terms of type user:\<close>

term "undefined :: user"
term "undefined :: user"

subsection \<open> Part 2: Functions\<close>

text \<open>Finish the below function "interest_of" that given a user returns the user's interest.
      You have to replace "undefined" with the correct term. ( It is very simple :-) )"\<close>


fun interest_of :: "user \<Rightarrow> interest" where
  "interest_of (User n i) = undefined"


text \<open>Prove the following two lemmas:
      (Hint: There are several ways to do this. E.g. you can do it with a proof method. If you have
             defined interest_of correctly and pick the right proof methods you can do each
             proof with two lines of code or less.)
\<close>

lemma "interest_of (User ''Bjorn Borg'' Sports) = Sports"
  sorry

lemma "interest_of (User ''John Lennon'' Music) = Music"
  sorry


text \<open>We imagine that your company needs to have databases of users. In this exercises databases
      will be of the type "list of users". Finish the following type synonym to be like that by 
      replacing YYY:\<close>

type_synonym database = "YYY"


text \<open>
  You now have to make a function that takes a user and a database as input and returns a user:
  * If the database is empty the function should return the input-user.
  * Otherwise the function should return a user from the database whose interest is the same as that 
    of the input user.
    (Hint: In each case consider if such a user is at the front of the list. If so, then you have found it!
           If not you need to recursively look in the tail of the list.)

  Write the function by replacing "undefined" in the below function.
\<close>

fun find_friend_match :: "user \<Rightarrow> database \<Rightarrow> user" where 
  "find_friend_match p [] = p"
| "find_friend_match (User n Music) (User m Music#ps) = undefined" 
| "find_friend_match (User n Sports) (User m Sports#ps) = undefined" 
| "find_friend_match (User n Music) (User m Sports#ps) = undefined"
| "find_friend_match (User n Sports) (User m Music#ps) = undefined"

text \<open>Prove the following lemmas that show that the function is at least correct for two specific
      inputs.
      (Hint: There are several ways to do this. E.g. you can do it with a proof method. If you have
             defined interest_of correctly and pick the right proof methods you can do each
             proof with two lines of code or less.)
\<close>

lemma "find_friend_match (User ''Bjorn'' Sports) [] = (User ''Bjorn'' Sports)"
  sorry

lemma "find_friend_match (User ''John'' Music) [User ''Bjorn'' Sports, User ''Paul'' Music] = User ''Paul'' Music"
  sorry


subsection \<open> Part 3: Correctness proofs\<close>

text \<open>Here is a lemma stating that any interest i is either Music or Sports.
 \<close>
lemma Music_or_Sports: "i = Music \<or> i = Sports"
proof (induction i)
  case Music
  show ?case
  proof (rule disjI1)
    show "Music = Music"
      by simp
  qed
next
  case Sports
  show ?case
  proof (rule disjI2)
    show "Sports = Sports"
      by simp
  qed
qed

text \<open>Here is a lemma stating that for any user u there exists an interest i and a name m
      from which the user can be constructed. Here we are using induction and the automatic proof 
      method blast to prove the lemma.
 \<close>

lemma User_exi: "\<exists>m. (\<exists>i. u = User m i)"
proof (induction u)
  case (User i m)
  then show ?case 
    by blast
qed


text \<open>We imagine that before deploying your product, the minister of technology demands 
      that you prove that it works. The minister states the below lemma. This says that if a user 
      with an interest in music uses the algorithm, then the friend they find will also like music.
      Here you see a template of a proof of the lemma. What you have to do is replace LOGIC_RULE,
      and ANOTHER_LOGIC_RULE with the names of appropriate logic rules such that Isabelle accepts
      the proof. Additionally you have to replace each "sorry" with proofs (e.g. using the 
      simplifier and appropriate facts).

      Note that we are using the "have" keyword of Isabelle to introduce intermediate facts
      in our proof.
\<close>

lemma interest_of_Music: "interest_of (find_friend_match (User n Music) ps) = Music"
proof (induction ps)
  case Nil
  show ?case
    sorry
next
  case (Cons p ps) (* <-- Put the cursor here to see the induction hypothesis.
                          Its name is "Cons". *)

  have p_exi: "\<exists>m. (\<exists>i. p = User m i)"
    using User_exi[of p] .
  
  from \<open>\<exists>m. (\<exists>i. p = User m i)\<close> show ?case (* <-- Put the cursor here to see what we are trying to prove *)
  proof (rule LOGIC_RULE)
    fix m
    assume "\<exists>i. p = User m i"
    from \<open>\<exists>i. p = User m i\<close> show ?case
    proof (rule LOGIC_RULE)
      fix i
      assume "p = User m i"

      have "i = Music \<or> i = Sports"
        using Music_or_Sports[of i] .

      from \<open>i = Music \<or> i = Sports\<close> show ?case
      proof (rule ANOTHER_LOGIC_RULE)
        assume "i = Music"
        show ?case
          sorry (* Hint: There are many ways to prove this. You can e.g. use simplification and
                         appropriate facts. *)
      next
        assume "i = Sports" 
        show ?case
          sorry (* Hint: There are many ways to prove this. You can e.g. use simplification and
                         appropriate facts. *)
      qed
    qed
  qed
qed


text \<open>The minister states another lemma. Do you understand it? Can you prove it?
      (Hint: The proof can be very similar to the proof of interest_of_Music.)
\<close>

lemma interest_of_Sports: "interest_of (find_friend_match (User n Sports) ps) = Sports"
  sorry


text \<open>The minister states a final lemma. Do you understand it? Can you prove it?
      Here is a hint: 
      * You may use interest_of_Sports and interest_of_Music in your proof.
\<close>

theorem interest_of_find_friend_match: "interest_of (find_friend_match (User n i) ps) = i"
proof -
  have "i = Music \<or> i = Sports"
    using Music_or_Sports[of i] .

  from \<open>i = Music \<or> i = Sports\<close> show ?thesis
  proof (rule disjE)
    assume "i = Music"
    show ?thesis
      sorry
  next
    assume "i = Sports"
    show ?thesis
      sorry
  qed
qed


end
