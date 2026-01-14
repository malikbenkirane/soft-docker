#!/bin/sh
set -xe
if [ ! -d mkdir serve ]; then
	mkdir serve
	cp /soft/config.yaml /soft/serve
fi
/usr/local/bin/soft serve
