let usage_msg = "okey [-l] <layout_file> [-s] <style>"
let layout_filename = ref "layouts/colemak-dh.txt"
let style_str = ref "ansi"
let words_per_lesson = ref 30
let anon_fun filename = layout_filename := filename

let speclist =
  [
    ( "-l",
      Arg.Set_string layout_filename,
      "File that contains a keyboard layout to learn (default "
      ^ !layout_filename ^ ")" );
    ( "-w",
      Arg.Set_int words_per_lesson,
      "Words per lesson (default "
      ^ Stdlib.string_of_int !words_per_lesson
      ^ ")" );
    ( "-s",
      Arg.Set_string style_str,
      "Style: ansi, matrix (default" ^ !style_str ^ ")" );
  ]

let get_whole_file file =
  String.uppercase_ascii @@ String.trim
  @@ In_channel.with_open_text file In_channel.input_all

let replace_placeholder_with_letter layout idx =
  let new_char = layout.[!idx] in
  idx := !idx + 1;
  new_char

let layout_in_style style layout =
  let layout_index_counter = ref 0 in
  String.map
    (fun c ->
      if c = '#' then
        replace_placeholder_with_letter layout layout_index_counter
      else c)
    style

let match_style s = match s with "matrix" -> Styles.matrix | _ -> Styles.ansi

(* let rec input_word =  *)
let input_word word_letter =
  match In_channel.(input_char stdin) with
  | None -> failwith "ah"
  | Some c ->
      match c with
      | c when c = word_letter -> print_char c
      | ' ' -> print_endline "jol"
      | _ -> print_char '\r'





(* let rec excercise word = *)
(*   match word with *)
(*   | [] -> [] *)
(*   | h :: t -> input_word h; excercise t *)



let () =
  Arg.parse speclist anon_fun usage_msg;
  print_endline !layout_filename;
  print_endline !style_str;
  (* let layout_chars = get_chars_from_file !layout_filename in List.map String.trim layout_chars; *)
  let chl = get_whole_file !layout_filename in
  let style = match_style !style_str in
  print_string @@ layout_in_style style chl;
  (* let () = excercise ['h'; 'a'; 'h'; 'a']; *)
  input_word 'h';

(* (get_chars_from_file !layout_filename); *)
(* List.iter print_string (get_chars_from_file !layout_filename); *)
(* let fifth = List.nth layout_chars 5; *)
