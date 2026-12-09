/*
 * Experiment 5: Process creation using fork(), exec() and wait()
 * Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University
 */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main()
{
    int status;
    printf("Student: Jatin Khurana | Roll No: 2610990500 | Chitkara University\n");

    pid_t pid = fork();

    if (pid < 0)
    {
        perror("fork failed");
        exit(1);
    }
    else if (pid == 0)
    {
        // Child process
        printf("Child  : PID = %d, Parent PID = %d\n", getpid(), getppid());
        printf("Child  : Executing 'ls -l' using execlp()\n");
        execlp("ls", "ls", "-l", (char *)NULL);
        perror("exec failed");
        exit(1);
    }
    else
    {
        // Parent process
        printf("Parent : PID = %d, Child PID = %d\n", getpid(), pid);
        wait(&status);
        printf("Parent : Child terminated with exit status %d\n", WEXITSTATUS(status));
    }
    return 0;
}
