FROM docker.elastic.co/elasticsearch/elasticsearch:8.15.0

# Mode single-node pour éviter les erreurs de cluster
ENV discovery.type=single-node
ENV xpack.security.enabled=false
ENV ES_JAVA_OPTS="-Xms512m -Xmx512m"

# Render définit automatiquement $PORT (ex: 10000)
EXPOSE 10000

# Démarrage d'Elasticsearch avec le port dynamique
CMD ["sh", "-c", "elasticsearch -Ehttp.port=${PORT} -Etransport.port=9300"]
