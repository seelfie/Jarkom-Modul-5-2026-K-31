ping -c 3 8.8.8.8
ping -c 3 10.79.4.74
nc -w 3 -z 8.8.8.8 53;       echo $?
nc -w 3 -z 10.79.4.74 9000;  echo $?