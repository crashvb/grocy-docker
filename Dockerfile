FROM crashvb/nginx:202612232240@sha256:349f65f107fce48de0cecbc7eb6abfbd204d647d094d8bf372b905e908d232ef
ARG org_opencontainers_image_created=undefined
ARG org_opencontainers_image_revision=undefined
LABEL \
	org.opencontainers.image.authors="Richard Davis <crashvb@gmail.com>" \
	org.opencontainers.image.base.digest="sha256:349f65f107fce48de0cecbc7eb6abfbd204d647d094d8bf372b905e908d232ef" \
	org.opencontainers.image.base.name="crashvb/nginx:202612232240" \
	org.opencontainers.image.created="${org_opencontainers_image_created}" \
	org.opencontainers.image.description="Image containing grocy." \
	org.opencontainers.image.licenses="Apache-2.0" \
	org.opencontainers.image.source="https://github.com/crashvb/grocy-docker" \
	org.opencontainers.image.revision="${org_opencontainers_image_revision}" \
	org.opencontainers.image.title="crashvb/grocy" \
	org.opencontainers.image.url="https://github.com/crashvb/grocy-docker"

# Install packages, download files ...
ENV GROCY_HOME=/var/www GROCY_VERSION=4.8.1
ENV GROCY_DATA="${GROCY_HOME}/data"
ARG GROCY_SHA256=5fa8724ae2441f327c319c9b21ff2e583f09d9458f77f44cc78ff980d6e938e0
RUN APT_ALL_REPOS=1 docker-apt php-curl php-gd php-intl php-ldap php-mbstring php-sqlite3 php-xml php-zip unzip && \
	curl --fail --location --show-error --silent --output /tmp/grocy.zip \
		"https://github.com/grocy/grocy/releases/download/v${GROCY_VERSION}/grocy_${GROCY_VERSION}.zip" && \
	echo "${GROCY_SHA256}  /tmp/grocy.zip" | sha256sum --check && \
	rm --force --recursive "${GROCY_HOME}/html" && \
	unzip -q /tmp/grocy.zip -d "${GROCY_HOME}" && \
	rm --force /tmp/grocy.zip

# Configure: nginx
COPY default.nginx /etc/nginx/sites-available/default

# Configure: php-fpm
COPY grocy.php-fpm.conf /etc/php/8.5/fpm/pool.d/zz-grocy.conf

# Configure: entrypoint
COPY entrypoint.grocy /etc/entrypoint.d/30grocy

# Configure: healthcheck
COPY healthcheck.grocy /etc/healthcheck.d/grocy

VOLUME ${GROCY_DATA}
