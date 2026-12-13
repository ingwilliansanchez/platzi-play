FROM eclipse-temurin:25-jdk AS build

WORKDIR /workspace
COPY . .
RUN bash ./mvnw -B -DskipTests package

FROM eclipse-temurin:25-jre AS app

WORKDIR /app
COPY --from=build /workspace/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]

FROM eclipse-temurin:25-jdk AS devcontainer

ARG APP_USER_UID=1000

RUN apt-get update \
    && apt-get install -y --no-install-recommends git git-flow maven \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --non-unique --uid "${APP_USER_UID}" --user-group --create-home --shell /bin/bash wsanchez \
    && mkdir -p /workspaces \
    && chown wsanchez:wsanchez /home/wsanchez /workspaces

USER wsanchez

RUN git config --global user.email "ing.williansanchez@gmail.com" \
    && git config --global user.name "Willian Sanchez 🐋"

WORKDIR /workspaces

CMD ["sleep", "infinity"]
