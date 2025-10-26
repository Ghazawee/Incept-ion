FROM alpine:3.21

RUN apk update && apk upgrade && apk add --no-cache nginx openssl

RUN mkdir -p /etc/nginx/ssl

COPY ./requirements/nginx/tools/nginx-ep.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/nginx-ep.sh

COPY requirements/nginx/conf/nginx.conf /etc/nginx/http.d/default.conf

EXPOSE 443

ENTRYPOINT ["/usr/local/bin/nginx-ep.sh"]


