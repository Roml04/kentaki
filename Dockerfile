FROM cm2network/steamcmd:steam-bookworm

RUN /home/steam/steamcmd/steamcmd.sh \
    +force_install_dir /home/steam/pz-dedicated \
    +login anonymous \
    +app_update 380870 validate \
    +quit

COPY --chown=steam:steam entrypoint.sh /home/steam/entrypoint.sh
RUN sed -i '1s/^\xEF\xBB\xBF//; s/\r$//' /home/steam/entrypoint.sh && chmod +x /home/steam/entrypoint.sh

EXPOSE 16261/udp 16262/udp
ENTRYPOINT ["/home/steam/entrypoint.sh"]