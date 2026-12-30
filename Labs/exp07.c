#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>

int main(void)
{
    char buf[100];
    int fd = open("file.txt", O_CREAT | O_WRONLY | O_TRUNC, 0644);
    if (fd < 0) {
        perror("open");
        exit(1);
    }
    printf("File created\n");
    write(fd, "Operating Systems Lab\n", 22);
    printf("Data written\n");
    close(fd);

    fd = open("file.txt", O_RDONLY);
    ssize_t n = read(fd, buf, sizeof(buf));
    printf("Data read: ");
    fflush(stdout);
    write(STDOUT_FILENO, buf, n);
    close(fd);

    if (unlink("file.txt") == 0)
        printf("File deleted\n");
    else
        perror("unlink");
    return 0;
}
