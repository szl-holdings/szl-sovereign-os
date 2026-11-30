# SPDX-License-Identifier: Apache-2.0
# GCR pin — Docker Hub python: and public.ecr.aws are factory exit 128.
# CPython 3.12 matches the passing local and CI test baseline.
# Digest = the multi-arch OCI index mirror.gcr.io served for 3.12-slim on
# 2026-11-06; Dependabot refreshes it (tag bumps past 3.12 are ignored there).
FROM mirror.gcr.io/library/python:3.12-slim@sha256:5b5fe805d367f8f5a359ded6ab2652b7f9a206453ee6ee789c0045ba6ec15016
WORKDIR /app
COPY szl_os ./szl_os
COPY app.py index.html szl-holo-v2.css szl-holo-v2.js ./
EXPOSE 7860
ENV PORT=7860
CMD ["python", "app.py"]
