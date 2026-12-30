#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <time.h>
#include <sys/stat.h>

void show(const char *name)
{
    struct stat s;
    if (stat(name, &s) < 0) {
        perror("stat");
        exit(1);
    }
    printf("Inode       : %lu\n", (unsigned long)s.st_ino);
    printf("Size        : %ld bytes\n", (long)s.st_size);
    printf("Permissions : %o\n", s.st_mode & 0777);
    printf("Links       : %lu\n", (unsigned long)s.st_nlink);
    printf("Owner UID   : %d\n", s.st_uid);
    printf("Modified    : %s", ctime(&s.st_mtime));
}

int main(void)
{
    int fd = open("meta.txt", O_CREAT | O_WRONLY | O_TRUNC, 0644);
    write(fd, "metadata\n", 9);
    close(fd);

    printf("Before chmod\n");
    show("meta.txt");
    if (chmod("meta.txt", 0600) < 0) {
        perror("chmod");
        return 1;
    }
    printf("\nAfter chmod 600\n");
    show("meta.txt");
    unlink("meta.txt");
    return 0;
}
