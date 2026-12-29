FROM ghcr.io/astral-sh/uv:python3.13-alpine@sha256:e7bf1edaf7135c675040863f5c6a42bf7322992c0169623455eef570d6a40a10

ENV VIRT_ENV=/opt/venv
RUN uv venv $VIRT_ENV --python 3.13
ENV PATH="$VIRT_ENV/bin:$PATH"

ADD requirements.txt requirements.txt
RUN uv pip install -r requirements.txt

ADD contrastverify contrastverify
ADD version.py version.py
ADD verify.py verify.py

ENTRYPOINT ["/usr/bin/env", "python3", "/verify.py"]
