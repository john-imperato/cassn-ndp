# cassn-ndp-workflows BirdNET image

FROM quay.io/jupyter/datascience-notebook:python-3.11

WORKDIR /home/jovyan/work

USER root

RUN apt-get update && apt-get install -y libsndfile1 ffmpeg \
    && rm -rf /var/lib/apt/lists/*

RUN pip install birdnet[and-cuda]

RUN chown -R jovyan:users /home/jovyan/work

USER jovyan