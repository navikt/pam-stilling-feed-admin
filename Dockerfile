FROM europe-north1-docker.pkg.dev/cgr-nav/pull-through/nav.no/jre:openjdk-27@sha256:96846ea498c7aa4de6d0baff0534addd3b97a7c6ac84cfd2d85e9de512030ca3

EXPOSE 3000

ENV LANG='nb_NO.UTF-8' LANGUAGE='nb_NO:nb' LC_ALL='nb:NO.UTF-8' TZ="Europe/Oslo"
ENV JDK_JAVA_OPTIONS="-XX:-OmitStackTraceInFastThrow -XX:InitialRAMPercentage=25 -XX:MaxRAMPercentage=70 -XX:+ExitOnOutOfMemoryError"

COPY build/install/*/lib /app/lib
CMD ["-cp", "/app/lib/*", "no.nav.pam.stilling.feed.admin.ApplicationKt"]
