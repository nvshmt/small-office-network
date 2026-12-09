#!/bin/sh
# Author: Novi Sushmita
#
# The public website on INTERNET: tells each visitor the address it came from.
printf 'Content-Type: text/plain\r\n\r\n'
printf 'You came from %s\n' "$REMOTE_ADDR"
