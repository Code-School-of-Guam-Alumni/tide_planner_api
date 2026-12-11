#!/usr/bin/env bash
# Prepare the API before Render starts it.
set -o errexit

bundle install
bin/rails db:migrate
