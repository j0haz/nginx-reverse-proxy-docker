rm -f /var/log/nginx/*.log      # don't use symbolic links to /dev/stdout /dev/stderr for logs
rm -f /home/nginx/nginx.pid     # remove old pid file if existent (path must be same as pid-file path specified in nginx.conf)

id                              # for debugging