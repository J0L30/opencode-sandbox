FROM ghcr.io/anomalyco/opencode:2.6.4

USER root
RUN apk add --no-cache git curl openssh-client \
 && adduser -D -u 1001 -h /home/opencode opencode \
 && mkdir -p /workspace /home/opencode/.local/share/opencode /home/opencode/.config/opencode \
 && chown -R 1001:0 /home/opencode /workspace \
 && chmod -R g=u /home/opencode /workspace

COPY opencode.json /home/opencode/.config/opencode/opencode.json
RUN chown 1001:0 /home/opencode/.config/opencode/opencode.json && chmod g=u /home/opencode/.config/opencode/opencode.json

ENV HOME=/home/opencode
USER 1001
WORKDIR /workspace
EXPOSE 4096

CMD ["serve", "--hostname", "0.0.0.0", "--port", "4096"]
