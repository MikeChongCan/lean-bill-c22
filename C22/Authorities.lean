namespace C22

inductive Check where
  | judgment | secondary | unchecked
  deriving DecidableEq

inductive Role where
  | settled | analogy | background
  deriving DecidableEq

inductive Authority where
  | spencer | bykovets | reeves | laroche | collins | hunter | goodwin | chehil | tse
  | montreal | cbc2011 | firearms | ford | wittwer
  | irwinToy | oakes | genetic | lacombe | bedford | wigglesworth | guindon
  | vavilov | auer | dore | schachter | ontarioG | edwards | grant
  | downtown | disabilities | marriage | impact

structure Source where
  citation : String
  pinpoint : Option String
  checked : Check
  role : Role

/-- Judgment checks cover the relevant passages. Charterpedia and later
judgments also supply pinpoints where reproductions lack page numbers.
For Wigglesworth the available judgment excerpt omits the test.
Reeves and Laroche supply analogies only. Tse also has a settled, narrow use. -/
def Authority.source : Authority → Source
  | .montreal => ⟨"Montréal v 2952-1366 Québec, 2005 SCC 62", some "72", .judgment, .settled⟩
  | .cbc2011 => ⟨"CBC v Canada, 2011 SCC 2", some "33-37", .judgment, .settled⟩
  | .firearms => ⟨"Reference re Firearms Act, 2000 SCC 31", some "27", .judgment, .settled⟩
  | .ford => ⟨"Ford v Quebec, [1988] 2 SCR 712", some "pp 744-45", .judgment, .settled⟩
  | .wittwer => ⟨"R v Wittwer, [2008] 2 SCR 235", some "21", .judgment, .settled⟩
  | .spencer => ⟨"R v Spencer, 2014 SCC 43", some "66", .judgment, .settled⟩
  | .bykovets => ⟨"R v Bykovets, 2024 SCC 6", some "92", .judgment, .settled⟩
  | .reeves => ⟨"R v Reeves, 2018 SCC 56", some "29-31", .judgment, .analogy⟩
  | .laroche => ⟨"Quebec v Laroche, [2002] 3 SCR 708", some "53-54", .judgment, .analogy⟩
  | .collins => ⟨"R v Collins, [1987] 1 SCR 265", some "23", .judgment, .settled⟩
  | .hunter => ⟨"Hunter v Southam, [1984] 2 SCR 145", some "pp 161, 166", .judgment, .settled⟩
  | .goodwin => ⟨"Goodwin v BC, 2015 SCC 46", some "56-57, 67, 70", .judgment, .settled⟩
  | .chehil => ⟨"R v Chehil, [2013] 3 SCR 220", some "51", .judgment, .settled⟩
  | .tse => ⟨"R v Tse, 2012 SCC 16", some "82-84", .judgment, .settled⟩
  | .irwinToy => ⟨"Irwin Toy v Quebec, [1989] 1 SCR 927",
      some "pp 967, 971, 976", .judgment, .settled⟩
  | .oakes => ⟨"R v Oakes, [1986] 1 SCR 103", some "pp 138-40", .judgment, .settled⟩
  | .genetic => ⟨"Genetic Non-Discrimination Act Reference, 2020 SCC 17",
      some "66-67 (plurality)", .judgment, .background⟩
  | .lacombe => ⟨"Quebec v Lacombe, 2010 SCC 38", some "42-43", .judgment, .settled⟩
  | .bedford => ⟨"Canada v Bedford, [2013] 3 SCR 1101",
      some "76, 111-113, 120, 123", .judgment, .settled⟩
  | .wigglesworth => ⟨"R v Wigglesworth, [1987] 2 SCR 541", some "pp 560-561", .secondary, .settled⟩
  | .guindon => ⟨"Guindon v Canada, [2015] 3 SCR 3", some "45, 52, 64, 76", .judgment, .settled⟩
  | .vavilov => ⟨"Canada v Vavilov, 2019 SCC 65", some "85", .judgment, .settled⟩
  | .auer => ⟨"Auer v Auer, 2024 SCC 36", some "3", .judgment, .settled⟩
  | .dore => ⟨"Doré v Barreau du Québec, 2012 SCC 12", some "57", .judgment, .settled⟩
  | .schachter => ⟨"Schachter v Canada, [1992] 2 SCR 679", some "p 697", .judgment, .settled⟩
  | .ontarioG => ⟨"Ontario v G, 2020 SCC 38", some "111-114, 133, 135", .judgment, .settled⟩
  | .edwards => ⟨"R v Edwards, [1996] 1 SCR 128", some "43, 45-47", .judgment, .settled⟩
  | .grant => ⟨"R v Grant, [2009] 2 SCR 353", some "71", .judgment, .settled⟩
  | .downtown => ⟨"Downtown Eastside, 2012 SCC 45", some "37", .judgment, .background⟩
  | .disabilities => ⟨"Council of Canadians with Disabilities, 2022 SCC 27",
      some "28", .judgment, .background⟩
  | .marriage => ⟨"Same-Sex Marriage Reference, 2004 SCC 79", none, .judgment, .background⟩
  | .impact => ⟨"Impact Assessment Act Reference, 2023 SCC 23", some "50", .judgment, .background⟩

theorem settled_checked (a : Authority) (h : a.source.role = .settled) :
    a.source.checked ≠ .unchecked ∧ a.source.pinpoint ≠ none ∧ a.source.citation ≠ "" := by
  cases a <;> first | exact absurd h (by decide) | decide

end C22
