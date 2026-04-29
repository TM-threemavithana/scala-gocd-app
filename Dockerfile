FROM gocd/gocd-agent-ubuntu-22.04:v23.5.0

USER root

ARG SBT_VERSION=1.9.9

RUN apt-get update \
  && apt-get install -y --no-install-recommends curl ca-certificates \
  && curl -fsSL "https://github.com/sbt/sbt/releases/download/v${SBT_VERSION}/sbt-${SBT_VERSION}.tgz" -o /tmp/sbt.tgz \
  && tar -xzf /tmp/sbt.tgz -C /opt \
  && ln -s /opt/sbt/bin/sbt /usr/local/bin/sbt \
  && rm /tmp/sbt.tgz \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

USER go
