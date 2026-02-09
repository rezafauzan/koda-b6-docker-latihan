# membuat image untuk sshserver dengan password
FROM ubuntu:noble

RUN apt-get update && apt install openssh-server -y
RUN adduser reza
RUN echo "<USER>:<PASSWORD>" | chpasswd

RUN mkdir /home/reza/.ssh/
RUN echo "<SSH_PUBLIC_KEY>" > /home/reza/.ssh/authorized_keys
RUN sed -i "s/#PasswordAuthentication yes/PasswordAuthentication no/" /etc/ssh/sshd_config
RUN mkdir /run/sshd

CMD ["/usr/sbin/sshd", "-D"]