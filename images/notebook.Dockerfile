FROM quay.io/jupyter/minimal-notebook:lab-4.7.0@sha256:cea7aab92bb590ac91ada5ac69cac01dd8b34b1ab1c31b9efe54277ee4b1f735
COPY images/requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt \
    && jupyter labextension disable "@jupyterlab/apputils-extension:announcements"  # no news fetched
# New examples are copied to work/examples at start; existing files, and your edits, are kept.
COPY notebooks /opt/examples
USER root
RUN printf '%s\n' 'mkdir -p "$HOME/work/examples" && cp -r --update=none /opt/examples/. "$HOME/work/examples/"' \
    > /usr/local/bin/before-notebook.d/50-examples.sh
USER ${NB_UID}
