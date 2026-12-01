
FROM thezake/poster:v1

WORKDIR /usr/src/app

ENV PATH="/zakevenv/bin:${PATH}"

COPY requirements.txt .

RUN uv pip install \
    --python /zakevenv/bin/python \
    --no-cache-dir \
    -r requirements.txt

RUN /zakevenv/bin/python -c "import pymongo; print('PyMongo:', pymongo.version)"

COPY . .

RUN chmod +x start.sh

ENTRYPOINT ["bash", "start.sh"]
