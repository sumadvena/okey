let all_words_list filename =
  String.split_on_char ' ' (String.trim (In_channel.with_open_text filename In_channel.input_all))

let wpm_count words_in_lesson seconds_elapsed =
  let time_minutes = seconds_elapsed /. 60. in
  float_of_int words_in_lesson /. time_minutes

let rec matched_words word_list unlocked_letters left_letters =
  match word_list with
  | [] -> []
  | hd :: tl ->
      if
        String.for_all (fun c -> String.contains unlocked_letters c) hd
        && not (String.for_all (fun c -> String.contains left_letters c) hd)
      then hd :: matched_words tl unlocked_letters left_letters
      else matched_words tl unlocked_letters left_letters
