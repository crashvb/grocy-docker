# grocy-docker

[![version)](https://img.shields.io/docker/v/crashvb/grocy/latest)](https://hub.docker.com/repository/docker/crashvb/grocy)
[![image size](https://img.shields.io/docker/image-size/crashvb/grocy/latest)](https://hub.docker.com/repository/docker/crashvb/grocy)
[![linting](https://img.shields.io/badge/linting-hadolint-yellow)](https://github.com/hadolint/hadolint)
[![license](https://img.shields.io/github/license/crashvb/grocy-docker.svg)](https://github.com/crashvb/grocy-docker/blob/master/LICENSE.md)

## Overview

This docker image contains [grocy](https://grocy.info/).

## Entrypoint Scripts

### grocy

On first start, `/etc/entrypoint.d/30grocy` copies `config-dist.php` to
`/var/www/data/config.php` if missing, creates the plugin and view cache directories,
and assigns the data tree to `www-data`. Existing configuration is preserved.

## Standard Configuration

### Container Layout

```
/
├─ etc/
│  ├─ entrypoint.d/
│  │  ├─ 00ca-certificates
│  │  ├─ 30grocy
│  │  └─ nginx
│  ├─ healthcheck.d/
│  │  ├─ fcgi
│  │  ├─ grocy
│  │  ├─ nginx
│  │  ├─ php
│  │  └─ supervisord
│  ├─ nginx/
│  │  └─ sites-available/
│  │     └─ default
│  ├─ php/
│  │  └─ 8.5/fpm/pool.d/
│  │     └─ zz-grocy.conf
│  └─ supervisor/
│     └─ conf.d/
│        ├─ 10supervisord.conf
│        ├─ fcgi.conf
│        ├─ nginx.conf
│        └─ php.conf
├─ run/
│  └─ secrets/
│     ├─ nginx.crt
│     ├─ nginx.key
│     └─ nginxca.crt
└─ var/
   └─ www/
      ├─ config-dist.php
      ├─ data/
      │  ├─ config.php
      │  ├─ grocy.db
      │  ├─ plugins/
      │  └─ viewcache/
      ├─ packages/
      └─ public/
         ├─ index.php
         └─ packages/
```

### Exposed Ports

* `443/tcp` - HTTPS using the parent [nginx image](https://github.com/crashvb/nginx-docker) certificate handling.

### Volumes

* `/var/www/data` - SQLite database, configuration, uploads, plugins and view cache.

## Development

[Source Control](https://github.com/crashvb/grocy-docker)
