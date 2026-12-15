default:
    @just --list

cv:
    rendercv render data/resumes/one.yaml
    rendercv render data/resumes/two.yaml
    rendercv render data/resumes/full.yaml

build:
    hugo build --minify --panicOnWarning

serve:
    hugo server
