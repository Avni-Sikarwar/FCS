/*
 * Experiment : Create and manage processes using fork(), exec(), and wait().
 *              Study parent-child relationships and process lifecycle behaviour.
 * Student    : Avni Sikarwar (Roll No: 2610990082, Section: G9)
 * Compile    : gcc process_management.c -o process_management
 * Run        : ./process_management
 */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

void demo_fork_and_wait(void) {
    printf("\n--- 1. DEMONSTRATING fork() AND wait() ---\n");
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        /* Child process */
        printf("[Child]  PID: %d | Parent PID (PPID): %d\n", getpid(), getppid());
        printf("[Child]  Performing work for 1 second...\n");
        sleep(1);
        printf("[Child]  Exiting with status code 42.\n");
        exit(42);
    } else {
        /* Parent process */
        int status;
        printf("[Parent] PID: %d | Created Child PID: %d\n", getpid(), pid);
        printf("[Parent] Waiting for child process to terminate...\n");

        pid_t terminated_pid = wait(&status);
        if (terminated_pid > 0 && WIFEXITED(status)) {
            printf("[Parent] Child %d terminated normally with exit status: %d\n",
                   terminated_pid, WEXITSTATUS(status));
        }
    }
}

void demo_fork_and_exec(void) {
    printf("\n--- 2. DEMONSTRATING fork() WITH execlp() ---\n");
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        /* Child replaces its process image with 'ls -l' */
        printf("[Child]  PID: %d | Replacing image with 'ls -l' command...\n", getpid());
        execlp("ls", "ls", "-l", (char *)NULL);

        /* execlp only returns if an error occurs */
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        int status;
        waitpid(pid, &status, 0);
        printf("[Parent] Command executed by child completed (Status: %d).\n",
               WEXITSTATUS(status));
    }
}

void demo_zombie_process(void) {
    printf("\n--- 3. DEMONSTRATING ZOMBIE PROCESS BEHAVIOUR ---\n");
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[Child]  PID: %d | Exiting immediately while parent sleeps...\n", getpid());
        exit(0);
    } else {
        printf("[Parent] PID: %d | Sleeping 2 seconds without calling wait() yet.\n", getpid());
        printf("[Parent] During this window, child %d is in Zombie (Z) state.\n", pid);
        sleep(2);

        /* Reap the zombie child so no defunct process remains */
        wait(NULL);
        printf("[Parent] Called wait() and reaped Zombie child %d.\n", pid);
    }
}

void demo_orphan_process(void) {
    printf("\n--- 4. DEMONSTRATING ORPHAN PROCESS BEHAVIOUR ---\n");
    pid_t pid = fork();

    if (pid < 0) {
        perror("fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[Child]  PID: %d | Initial PPID: %d\n", getpid(), getppid());
        sleep(2);
        printf("[Child]  PID: %d | After parent exit, new PPID (adopted): %d\n",
               getpid(), getppid());
        exit(0);
    } else {
        printf("[Parent] PID: %d | Exiting before child %d finishes.\n", getpid(), pid);
        /* Parent exits without waiting, leaving child as an orphan */
    }
}

int main(void) {
    printf("LINUX PROCESS MANAGEMENT & LIFECYCLE DEMONSTRATION\n");
    printf("Initial Main Process PID: %d | PPID: %d\n", getpid(), getppid());

    demo_fork_and_wait();
    demo_fork_and_exec();
    demo_zombie_process();
    demo_orphan_process();

    return 0;
}