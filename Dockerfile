FROM ruby:3.3

RUN apt-get update -qq && apt-get install -y \
  curl gnupg build-essential libpq-dev nodejs npm

RUN npm install --global yarn

WORKDIR /app
COPY Gemfile Gemfile.lock ./
RUN bundle install
COPY . .

# aceptar secretos como build args y exportarlos como env antes de precompile
ARG RAILS_MASTER_KEY
ARG SECRET_KEY_BASE
ENV RAILS_MASTER_KEY=${RAILS_MASTER_KEY}
ENV SECRET_KEY_BASE=${SECRET_KEY_BASE}

RUN RAILS_ENV=production bundle exec rails assets:precompile

EXPOSE 3000
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]

