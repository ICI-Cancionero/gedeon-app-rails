# README

[![Github Actions][actions_badge]][actions]
[![Coverage][coverage_badge]][coverage]

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version: 3.4.5

* System dependencies:
  - Docker (Compose v2)

* Configuration
  ```bash
  docker compose build
  ```

* Database creation
  ```bash
  docker compose run --rm web bundle exec rails db:create
  ```


* Database initialization
    ```bash
  docker compose run --rm web bundle exec rails db:migrate
  docker compose run --rm web bundle exec rails db:seed
  ```

* Running on local
    ```bash
  docker compose up
  ```

Open [HolyMusic](http://localhost:3000/app) or [Admin](http://localhost:3000/admin).
The development seed creates `admin@example.com` with password `password`.
Run `db:seed` only once on a fresh database.

Compose defaults to `ici-santiago.localhost` for admin sessions. No `.env` is required.
To use another existing account, set `LOCAL_ADMIN_SUBDOMAIN` in a local `.env` and
run `docker compose up -d`. Keep `TLD_LENGTH=0` for `*.localhost`.

Rebuild with `docker compose up -d --build` after code or asset changes.
Uploads persist in the `uploads` volume. PostgreSQL is internal to Compose.
Use `docker compose exec db psql -U postgres -d holymusic_app_rails_development` to connect.

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions
  ```git push origin master```

## Notes

* Postgres version: 17 (via Docker image `postgres:17`).
* If you need a clean local database (destructive):
  ```bash
  docker compose down
  docker volume rm -f gedeon-app-rails_postgres-data
  docker compose up -d
  docker compose run --rm web bundle exec rails db:prepare
  docker compose run --rm web bundle exec rails db:seed
  ```

[actions_badge]: https://github.com/ICI-Cancionero/gedeon-app-rails/actions/workflows/ruby.yml/badge.svg?branch=master
[actions]: https://github.com/ICI-Cancionero/gedeon-app-rails/actions/workflows/ruby.yml

[coverage_badge]: https://codecov.io/gh/ICI-Cancionero/gedeon-app-rails/branch/master/graph/badge.svg
[coverage]: https://codecov.io/gh/ICI-Cancionero/gedeon-app-rails
