FROM ghcr.io/berriai/litellm:v1.114.1

ARG LITELLM_UI_LANG=zh-TW
COPY zhtw/ /zhtw/
# v1.114.1 base image runs as non-root: cleanup of /zhtw may be denied,
# so preserve the patch exit code and ignore cleanup failure.
RUN LITELLM_UI_LANG="$LITELLM_UI_LANG" python /zhtw/patch_ui.py; ec=$?; rm -rf /zhtw 2>/dev/null; exit $ec
