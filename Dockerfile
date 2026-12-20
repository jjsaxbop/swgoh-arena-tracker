FROM iprobedroid/swgoh-arena-tracker:beta-24
RUN apk add --no-cache python3
EXPOSE 8080
ENTRYPOINT ["/bin/sh", "-c", "python3 -u -m http.server 8080 --bind 0.0.0.0 & exec dotnet ./SimpleTracker.dll"]
