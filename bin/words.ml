let all_words_list filename =
  String.split_on_char ' ' (String.trim (In_channel.with_open_text filename In_channel.input_all))

let wpm_count words_in_lesson seconds_elapsed =
  let time_minutes = seconds_elapsed /. 60. in
  float_of_int words_in_lesson /. time_minutes

let matched_words word_list left_letters current_learning_letter =
  List.filter
    (fun str ->
      not (List.exists (String.contains str) left_letters)
      && String.contains str current_learning_letter)
    word_list
