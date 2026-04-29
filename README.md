# Scala + SBT + GoCD

## Prerequisites
- JDK 17
- sbt 1.9.9

## Local development
- Run tests: `sbt test`
- Run app: `sbt run`
- Build jar: `sbt package`
- Format code: `sbt scalafmtAll`
- Check formatting: `sbt scalafmtCheckAll`

## GoCD pipeline
- Pipeline config: `gocd.yaml` (config repo style)
- CI command: `sbt -batch scalafmtCheckAll clean test package`
- Test reports: `target/test-reports/**/*.xml`

## Docker (GoCD server + agent)
- Start: `docker compose up -d`
- Open: http://localhost:8153
- Add config repo in GoCD Admin and point to `gocd.yaml`

## Notes
- SBT caches are stored in `.sbt/` and `.ivy2/` for faster CI on shared agents.
