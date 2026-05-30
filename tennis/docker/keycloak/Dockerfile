FROM quay.io/keycloak/keycloak:25.0
COPY realm-tennis.json /opt/keycloak/data/import/realm-tennis.json
RUN /opt/keycloak/bin/kc.sh build
ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start-dev", "--import-realm"]
