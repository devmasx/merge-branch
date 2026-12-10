FROM ruby:4.0.10-alpine3.23 AS base

WORKDIR /action
COPY Gemfile Gemfile.lock /action/
ENV BUNDLE_FROZEN=true

FROM base AS runtime-gems
RUN apk add --no-cache build-base
RUN BUNDLE_WITHOUT=test bundle install

FROM runtime-gems AS test
RUN bundle install

FROM base AS runtime
ENV BUNDLE_WITHOUT=test
ENV BUNDLE_GEMFILE=/action/Gemfile
COPY --from=runtime-gems /usr/local/bundle/ /usr/local/bundle/
COPY lib /action/lib

CMD ["bundle", "exec", "ruby", "/action/lib/index.rb"]
