# gcube-jupyterlab-tf

ARG BASE_IMAGE=ghcr.io/chaeyoon-08/gcube-base-cuda12.8-ubuntu24.04:runtime
FROM ${BASE_IMAGE}

ARG TF_PACKAGE=tensorflow==2.21.0

ENV PIP_BREAK_SYSTEM_PACKAGES=1

RUN pip install --no-cache-dir \
        "${TF_PACKAGE}" \
        tensorflow-model-optimization \
        jupyterlab \
        numpy \
        matplotlib \
        scikit-learn \
        opencv-python-headless

EXPOSE 8888
CMD ["sh", "-c", "exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --ServerApp.token=\"${JUPYTER_TOKEN:-}\" --ServerApp.root_dir=/workspace"]