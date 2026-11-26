echo | nc -q 2 10.79.3.194 80      # Pen-Pen
echo | nc -q 2 10.79.4.106 80      # Tokyo3-Core
echo | nc -q 2 10.79.4.106 8080    # Tokyo3-Core

echo "===port tidak dikenal==="
nc -v -w 2 10.79.3.194 22
nc -v -w 2 10.79.4.106 22