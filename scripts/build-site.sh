#!/bin/sh
# Builds the site into _site. Vercel CI's machines have no Ruby, so there the
# build runs in a Ruby container. Anywhere else it uses the Ruby you have.
set -eu

if command -v vercel-ci-docker-run >/dev/null 2>&1; then
  exec vercel-ci-docker-run --rm -v "$PWD:/site" -w /site \
    public.ecr.aws/docker/library/ruby:3.3 \
    sh -c 'bundle install && bundle exec jekyll build'
fi

bundle install
bundle exec jekyll build
