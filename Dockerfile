FROM nginx:alpine
ARG BUILD_INFO=local
COPY index.html /usr/share/nginx/html/index.html
RUN echo "Built by Jenkins: $BUILD_INFO" > /usr/share/nginx/html/version.txt
