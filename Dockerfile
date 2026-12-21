FROM nginx

RUN touch q1 q2 q3 && mkdir -p dir1/dir2

WORKDIR /dir1/dir2

RUN echo "welcome to nginx web on my system" > file123.txt
COPY file1 .

ENV username=CHIRU

:wq!
