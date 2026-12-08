FROM tomcat:9.0-jdk11-temurin

LABEL maintainer="bone <2969623505@qq.com>"
LABEL version="1.0"

# 清理默认应用，减小镜像体积
RUN rm -rf /usr/local/tomcat/webapps/*

COPY maven-docker.war /usr/local/tomcat/webapps/ROOT.war

WORKDIR /usr/local/tomcat/bin
ENV PATH /usr/local/tomcat/bin:$PATH

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD wget -qO- http://localhost:8080/ || exit 1

CMD ["catalina.sh", "run"]
