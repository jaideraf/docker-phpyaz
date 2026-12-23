# docker-phpyaz
[![Docker Pulls](https://img.shields.io/docker/pulls/jaideraf/phpyaz.svg)](https://hub.docker.com/r/jaideraf/phpyaz)

[Dockerfile](https://github.com/jaideraf/docker-phpyaz) for [jaideraf/phpyaz](https://hub.docker.com/r/jaideraf/phpyaz)

PHP 8.6 with Apache, [phpyaz](https://www.indexdata.com/resources/software/phpyaz/) and [intl](https://www.php.net/manual/en/book.intl.php) extensions (timezone from America/Sao_Paulo).

The phpyaz extension is installed with [PIE](https://github.com/php/pie).

Includes the following PHP modules/extensions:

```
# php -m
[PHP Modules]
Core
ctype
curl
date
dom
fileinfo
filter
hash
iconv
intl
json
lexbor
libxml
mysqlnd
openssl
pcre
PDO
pdo_sqlite
Phar
posix
random
readline
Reflection
session
SimpleXML
sodium
SPL
sqlite3
standard
tokenizer
uri
xml
xmlreader
xmlwriter
yaz
Zend OPcache
zlib
```
