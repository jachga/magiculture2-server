FROM eclipse-temurin:17

ENV SERVERDIR="${HOMEDIR}/magiculture2/"
ENV SERVERPORT=23456
ENV SERVERZIP="https://mediafiles.forgecdn.net/files/3840/660/MC2+Server+Files+-+0.8.6.3.zip"
	
COPY ["start_server.sh", "${SERVERDIR}"]

WORKDIR ${HOMEDIR}

RUN set -x \
	&& apt-get update -y \
	&& apt-get -y autoremove \
	&& apt-get clean \
	&& apt-get install -y unzip

RUN set -x \
	&& chmod +x "${SERVERDIR}/start_server.sh" \
	&& chown -R "${USER}:${USER}" "${SERVERDIR}" \
	&& wget "${SERVERZIP}" -P "${HOMEDIR}/" \
	&& unzip "${HOMEDIR}"/*.zip -d "${SERVERDIR}/" \
	&& rm "${HOMEDIR}"/*.zip \
	&& echo "eula=true" > "${SERVERDIR}/eula.txt"

USER ${USER}
	
EXPOSE ${SERVERPORT}

VOLUME ${SERVERDIR}

CMD ["bash"]
