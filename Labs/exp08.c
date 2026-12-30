#include <stdio.h>
#include <string.h>
#include <unistd.h>

int main(void)
{
    char line[256];
    printf("PID  : %d\n", getpid());
    printf("PPID : %d\n", getppid());
    printf("UID  : %d\n", getuid());
    printf("GID  : %d\n", getgid());

    FILE *f = fopen("/proc/self/status", "r");
    if (!f) {
        perror("fopen");
        return 1;
    }
    printf("\nFrom /proc/self/status:\n");
    while (fgets(line, sizeof(line), f))
        if (!strncmp(line, "Name:", 5) || !strncmp(line, "State:", 6) ||
            !strncmp(line, "VmSize:", 7) || !strncmp(line, "VmRSS:", 6) ||
            !strncmp(line, "Threads:", 8))
            fputs(line, stdout);
    fclose(f);
    return 0;
}
