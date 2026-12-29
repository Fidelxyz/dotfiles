FROM alpine:latest

ADD --checksum=sha256:395759c1f7449ef4cdef305a42e820f3c766d6090d142634ebdb049f113168b6 --chmod=644 \
  https://downloads.claude.ai/keys/claude-code.rsa.pub /etc/apk/keys/claude-code.rsa.pub

RUN echo "https://downloads.claude.ai/claude-code/apk/latest" >> /etc/apk/repositories \
  && apk add --no-cache bash claude-code

RUN adduser -D -u 1000 claude

ENV CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
ENV DISABLE_AUTOUPDATER=1
ENV DISABLE_ERROR_REPORTING=1
ENV DISABLE_GROWTHBOOK=1
ENV DISABLE_TELEMETRY=1
ENV DO_NOT_TRACK=1

USER claude

ENTRYPOINT ["claude"]
