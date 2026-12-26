import LeanTestProject

def add1 (n : Nat) : Nat := n + 1
#eval add1 7
#eval String.append "Hello, " "Lean!"
#eval String.append "great " (String.append "oak " "tree")
def main : IO Unit :=
  IO.println s!"Hello, {hello}!"
def joinStringsWith (a : String) (b : String) (c : String) : String :=
  (b ++ a) ++ c
#eval joinStringsWith "est " "cette exemple " "propre"
def volume (height : Nat) (width : Nat) (depth : Nat) : Nat := height * width * depth
#eval volume 2 2 2

/-Le schéma de pensée est typique pour l'écriture de fonction récursive
sur les entiers.
Contrairement à plusieurs autres langages, Lean assure par défaut que
toute les fonctions récursives atteindront un cas de base. D'un point de vue
programmatique ceci exclut les boucles infinies accidentelles, mais cette
caractéristique est spécialement important quand on prouve des théorèmes où
des boucles inifines causent des difficultés majeures. Une conséquence de cela
est que Lean n'acceptera pas une version d'une fonction récursive qui tente
de s'appeler elle-même-/

def primesUnder10 : List Nat := [2, 3, 5, 7]
#check primesUnder10
#eval primesUnder10.head?
#eval [].head? (α := Int)
#eval ([] : List Int).head?
/-Write a function to find the last entry in a list. It should return an Option-/
def List.lastElement (α : Type) (xs : List α) : Option α := match xs with
  | [] => none
  | y :: [] => y
  | _ :: ys => List.lastElement α ys

#eval primesUnder10.lastElement Nat
def even (n : Nat) : Bool := match n with
  | Nat.zero => true
  | Nat.succ k => not (even k)
def odd (n : Nat) : Bool := match n with
  | Nat.zero => false
  | Nat.succ k => not (odd k)
/-Write a function that finds the first entry in a list that satisfies a given predicate. Start
the definition with -/
def List.findFirst? {α : Type} (xs : List α) (predicate : α -> Bool) : Option α := match xs with
  | [] => none
  | y :: ys =>
    match predicate y with
    | true => y
    | false => List.findFirst? ys predicate

#eval primesUnder10.findFirst? even
#eval primesUnder10.findFirst? odd
/-Write a function Prod.switch that switches the two fields in a pair for each other.
Start the definition with -/
def Prod.switch {α β : Type} (pair : α × β) : β × α := {fst := pair.snd, snd:= pair.fst}
def fives : String × Int := ("cinq", 5)
#eval fives.switch
/-Rewrite the PetName example to use a custom datatype and compare it to the version that uses Sum-/
/-def PetName : Type := Sum String String
def animals : List PetName := [Sum.inl "Spot", Sum.inr "Tiger", Sum.inl "Fifi", Sum.inl "Rex", Sum.inr "Floof"]
#eval animals.lastElement PetName
inductive PetName (α : Type) : Type where
  | dog : α -> PetName α
  | cat : α -> PetName α
-/
inductive PetName : Type where
  | dog : String -> PetName
  | cat : String -> PetName

/-write a function zip that combines two lists into a list of pairs. The resulting list should
be as long as the shortest input list. Start the definition with-/
def zip {α β : Type} (xs : List α) (ys : List β) : List (α × β) := match xs with
  | [] => []
  | x :: xs' =>
    match ys with
    | [] => []
    | y :: ys' => (x, y) :: zip xs' ys'

def ListeNs : List String := ["un", "deux", "trois", "quatre", "cinq"]
def ListeNn : List Nat := [1, 2, 3, 4, 5]
#eval zip ( []: List Nat) ListeNs
#eval zip ListeNn ListeNs
#eval zip ListeNn ([] : List Int)
/-Write a polymorphic function take that returns the first n entries in a list, where n is a Nat.
If the list contains fewer than n entries then the resulting list should be the entire input list.-/
def take {α : Type} (n : Nat) (xs : List α) : List α := match n with
  | 0 => List.nil
  | k + 1 =>
    match xs with
    | [] => List.nil
    | y::ys => y::take k ys
