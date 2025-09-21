FROM ruby:latest

RUN apt-get update && apt-get install -y curl build-essential

WORKDIR /app
COPY . /app
RUN mkdir -p tmp

# Installer Bundler
RUN gem install bundler

# Installer Puma 6 et Puma 7 avec Bundler dans deux dossiers séparés
COPY Gemfile.puma6 Gemfile.puma6.lock /app/
RUN BUNDLE_GEMFILE=Gemfile.puma6 bundle install --path vendor/bundle/puma6

COPY Gemfile.puma7 Gemfile.puma7.lock /app/
RUN BUNDLE_GEMFILE=Gemfile.puma7 bundle install --path vendor/bundle/puma7
