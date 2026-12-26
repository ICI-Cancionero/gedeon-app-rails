FROM node:22.17.0-bookworm-slim AS frontend
WORKDIR /frontend
COPY package.json yarn.lock .puppeteerrc.cjs ./
COPY vendor/charter ./vendor/charter
RUN yarn install --frozen-lockfile
COPY tailwindcss.config.js ./
COPY app ./app
COPY public ./public
RUN yarn build

# Usa una imagen de Ruby 3.4.5 y establece el directorio de trabajo
FROM --platform=linux/amd64 ruby:3.4.5-bookworm
RUN mkdir /holymusic-app-rails
WORKDIR /holymusic-app-rails

# Instala las dependencias necesarias
RUN apt-get update -qq && apt-get install -y --no-install-recommends \
  nodejs \
  postgresql-client \
  libpq-dev \
  build-essential \
  libxrender1 \
  libxext6 \
  libfontconfig1 \
  libfreetype6 \
  libjpeg62-turbo \
  wkhtmltopdf \
  xfonts-base \
  && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

# Copia los archivos necesarios al contenedor
COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .
COPY --from=frontend /frontend/app/assets/builds ./app/assets/builds

# Establece las variables de entorno necesarias para ejecutar la aplicación
ENV RAILS_ENV=development \
    WKHTMLTOPDF_PATH=/usr/bin/wkhtmltopdf

# Expone el puerto en el que se ejecutará la aplicación
EXPOSE 3000

# Inicia la aplicación
CMD ["rails", "server", "-b", "0.0.0.0"]
