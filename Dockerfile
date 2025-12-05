FROM ghcr.io/project-osrm/osrm-backend:latest
WORKDIR /data

# Download PBF file
RUN wget https://download.geofabrik.de/asia/india/southern-zone-latest.osm.pbf -O map.pbf

# Build OSRM files
RUN osrm-extract -p /opt/car.lua map.pbf && \
    osrm-partition map.osrm && \
    osrm-customize map.osrm

EXPOSE 5000
CMD ["osrm-routed", "--algorithm", "mld", "/data/map.osrm"]
