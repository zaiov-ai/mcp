FROM node:20-alpine
WORKDIR /app
RUN npm install -g @zaiov/mcp@0.2.0
ENV ZAIOV_AIRGAP_MODE=true
ENTRYPOINT ["zaiov-mcp"]
