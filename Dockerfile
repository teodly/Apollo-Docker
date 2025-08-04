FROM rocm/dev-ubuntu-24.04

RUN apt update && apt --yes install libjpeg-dev python3-dev python3-pip && pip3 install --break-system-packages wheel setuptools
RUN pip3 install --break-system-packages torch torchaudio --index-url https://download.pytorch.org/whl/nightly/rocm6.4/
RUN pip3 install --break-system-packages huggingface_hub numpy omegaconf soundfile librosa ml_collections
RUN apt --yes install git

COPY Apollo /Apollo
RUN cd /Apollo && \
    mkdir -p JusperLee && ln -s ../model/pytorch_model.bin JusperLee/Apollo

    

WORKDIR /Apollo

