#!/bin/sh
getent group students >/dev/null || addgroup --gid 2000 students
id student1 >/dev/null 2>&1 || { useradd -m -u 2001 -s /bin/bash -G students student1; echo 'student1:student123' | chpasswd; }
id master >/dev/null 2>&1 || { useradd -m -u 2002 -s /bin/bash -G sudo,students master; echo 'master:master123' | chpasswd; }
mkdir -p /srv/shared; chgrp students /srv/shared; chmod 2770 /srv/shared
