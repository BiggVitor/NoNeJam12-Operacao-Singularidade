
var game_path = working_directory;

var file_path = game_path + "10tando.txt";

var file = file_text_open_write(file_path);
file_text_write_string(file, "testola");
file_text_writeln(file);
file_text_write_string(file, "t3stand0 t3stand0 t3stand0 t3stand0");
file_text_close(file);

show_message(file_path);