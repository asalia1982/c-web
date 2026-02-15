FROM gcc:13 AS build
WORKDIR /app
COPY . .
RUN g++ -O2 -std=c++17 -pthread src/main.cpp -o server

FROM debian:bookworm-slim
WORKDIR /app
COPY --from=build /app/server /app/server
ENV PORT=8080
EXPOSE 8080
CMD ["/app/server"]
