#!/bin/bash
groupadd labgroup && echo "Group labgroup created"
useradd -m student1 && echo "User student1 created"
usermod -aG labgroup student1 && echo "student1 added to labgroup"
id student1
grep labgroup /etc/group
userdel -r student1 2>/dev/null && echo "User student1 deleted"
groupdel labgroup && echo "Group labgroup deleted"
