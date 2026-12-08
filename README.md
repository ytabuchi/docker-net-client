# Alpine client image


## What's this

Alpine client with below tools for network and sql operation to other docker containers.

- ping, ifconfig, ip
- curl
- mysql-client
- postgresql-client



## Run

```sh
$ docker run -it --rm --network YOURNETWORK ytabuchi/net-client
```

For example, you can run some commands below in the container:

### publish http request to `httpbin.org`

```sh
$ curl -H "X-Token: 123" http://httpbin.org/anything

{
  "args": {},
  "data": "",
  "files": {},
  "form": {},
  "headers": {
    "Accept": "*/*",
    "Host": "httpbin.org",
    "User-Agent": "curl/X.X.X",
    "X-Amzn-Trace-Id": "Root=X-XXXXXXXX-XXXXXXXXXXXXXXXXXXXXXXXX",
    "X-Token": "123"
  },
  "json": null,
  "method": "GET",
  "origin": "XXX.XXX.XXX.XXX",
  "url": "http://httpbin.org/anything"
}
```

### publish SQL query

```sh
$ mysql -h HOSTNAME -D DATABASE -u USER -p

mysql> select * from TABLE where id=1;
+----+---------+---------+
| ID | Column1 | Column2 |
+----+---------+---------+
|  1 | data1   | value2  |
+----+---------+---------+
1 row in set (0.01 sec)
```

```sh
$ psql -h HOSTNAME -d DATABASE -U USER

postgres-# select * from TABLE where id=1;
 id | column1 | column2 
----+---------+---------
  1 | data1   | value2
(1 row)
```
