default:
    @just --list

cv:
    python3 scripts/render_cv.py

build:
    hugo build --minify --panicOnWarning

serve:
    hugo server
