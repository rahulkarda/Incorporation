# Process Management
1. Check running processes
ps aux
htop
ps gives a one-time snapshot of processes, while top provides real-time dynamic monitoring of CPU and memory usage

2. Kill a process
Kill gracefully (SIGTERM) : kill <PID>
Force kill (SIGKILL) : kill -9 <PID>
Kill by name: pkill nginx
Kill process using a specific port : lsof -i :8080 kill -9 <PID>

3. Check which service is running on a port
lsof -i :8080

4. Test connectivity
ping google.com

5. View logs
cat file.log

6. Service Management (Systemd)
Check service status
systemctl status nginx

Start / Stop / Restart
systemctl start nginx
systemctl stop nginx
systemctl restart nginx

7. Check permissions:
ls -l

## Process vs Service
Process - A running instance of a program (node app.js)
Service - A managed background application that the OS controls (On Linux → managed by systemd)

8. man – Read Documentation 
man ls
man grep

9. traceroute – Trace Network Path
traceroute google.com

10. url – API / HTTP Debugging 
Check response:
curl http://localhost:8080

11. nslookup – Simple DNS Check
nslookup google.com