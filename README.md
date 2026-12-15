# Nginx Log Analyser

A small command-line tool that summarizes an Nginx access log. It reports the five most frequent IP addresses, request paths, response status codes, and user agents.

- Repository: [bidyhandrianarison/Nginx-Log-Analyser](https://github.com/bidyhandrianarison/Nginx-Log-Analyser)
- Project brief: [roadmap.sh/nginx-log-analyser](https://roadmap.sh/projects/nginx-log-analyser)

## Requirements

The script uses a POSIX shell and the standard command-line tools `awk`, `sed`, `sort`, `uniq`, and `head`.

## Usage

Place the access log in the project directory as `nginx-access.log`, then run the script from that directory:

```sh
sh analyse.sh
```

## Output

Each section lists the value and its request count, for example:

```text
Top 5 IP addresses with the most requests:
45.76.135.253 - 1000 requests
142.93.143.8 - 600 requests
...
```

The script expects the log format used by the included sample. It reads `nginx-access.log` from the current directory.
