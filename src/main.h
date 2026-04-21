#define LSH_RL_BUFSIZE 1024

void lsh_loop();
char* lsh_read_line();
char** lsh_split_line(char *line);
int lsh_execute(char** args);
