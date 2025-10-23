FROM docker.elastic.co/elasticsearch/elasticsearch:8.15.0

# Mode single-node pour éviter les erreurs de cluster
ENV discovery.type=single-node
ENV xpack.security.enabled=false
ENV ES_JAVA_OPTS="-Xms512m -Xmx512m"

# Render utilise souvent un port dynamique défini dans la variable $PORT
# On force Elasticsearch à écouter dessus
ENV PORT=10000
EXPOSE 10000

# Démarrage d'Elasticsearch avec le bon port HTTP
CMD ["elasticsearch", "-Ehttp.port=${PORT}"]
