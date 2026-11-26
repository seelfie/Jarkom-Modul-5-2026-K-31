ping -c 3 -W 2 8.8.8.8;      echo $?
ping -c 3 -W 2 10.79.4.82;   echo $?
ping -c 3 -W 2 10.79.4.74;   echo $?
ping -c 3 -W 2 10.79.4.81;   echo $?
nc -w 3 -z 8.8.8.8 53;       echo $?
nc -w 3 -z 10.79.4.82 9000;  echo $?