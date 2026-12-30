// RESULT OF JOIN (node "list_expression", preset default)
let list1 = [ 1; [ 2; 3 ]; 4 ]

// RESULT OF SPLIT (node "list_expression", preset default)
let list1 = [
  1
  [ 2; 3 ]
  4
]

// RESULT OF JOIN (node "array_expression", preset default)
let arr1 = [| 1; [| 2; 3 |]; 4 |]

// RESULT OF SPLIT (node "array_expression", preset default)
let arr1 = [|
  1
  [| 2; 3 |]
  4
|]

// RESULT OF JOIN (node "brace_expression", preset default)
let rec1 = { Name = "Alice"; Age = 30; Nested = { X = 1; Y = 2 } }

// RESULT OF SPLIT (node "brace_expression", preset default)
let rec1 = {
  Name = "Alice"
  Age = 30
  Nested = { X = 1; Y = 2 }
}

// RESULT OF JOIN (node "anon_record_expression", preset default)
let anon1 = {| Name = "Alice"; Age = 30 |}

// RESULT OF SPLIT (node "anon_record_expression", preset default)
let anon1 = {|
  Name = "Alice"
  Age = 30
|}

// RESULT OF JOIN (node "record_type_defn", preset default)
type Person = { Name: string; Age: int }

// RESULT OF SPLIT (node "record_type_defn", preset default)
type Person = {
  Name: string
  Age: int
}

// RESULT OF JOIN (node "paren_expression", preset default)
let tup1 = (1, "hi", true)

// RESULT OF SPLIT (node "paren_expression", preset default)
let tup1 = (
  1,
  "hi",
  true
)

// RESULT OF JOIN (node "application_expression", preset default)
let call1 = foo(1, bar(2, 3), 4)

// RESULT OF SPLIT (node "application_expression", preset default)
let call1 = foo(
  1,
  bar(2, 3),
  4
)

// RESULT OF JOIN (node "generic_type", preset default)
let map1: Map<string, Result<int, string>> = Map.empty

// RESULT OF SPLIT (node "generic_type", preset default)
let map1: Map<
  string,
  Result<int, string>
> = Map.empty

// RESULT OF JOIN (node "list_pattern", preset default)
let f1 x =
  match x with
  | [ a; b; c ] -> a + b + c
  | _ -> 0

// RESULT OF SPLIT (node "list_pattern", preset default)
let f1 x =
  match x with
  | [
    a
    b
    c
  ] -> a + b + c
  | _ -> 0

// RESULT OF JOIN (node "array_pattern", preset default)
let f2 x =
  match x with
  | [| a; b; c |] -> a + b + c
  | _ -> 0

// RESULT OF SPLIT (node "array_pattern", preset default)
let f2 x =
  match x with
  | [|
    a
    b
    c
  |] -> a + b + c
  | _ -> 0

// RESULT OF JOIN (node "record_pattern", preset default)
let f3 x =
  match x with
  | { Name = n; Age = a } -> n

// RESULT OF SPLIT (node "record_pattern", preset default)
let f3 x =
  match x with
  | {
    Name = n
    Age = a
  } -> n
