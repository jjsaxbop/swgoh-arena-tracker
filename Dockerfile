FROM iprobedroid/swgoh-arena-tracker:beta-24
RUN apk add --no-cache python3
EXPOSE 8080
ENTRYPOINT ["/bin/sh", "-c", "python3 -m http.server 8080 >/dev/null 2>&1 & exec dotnet ./SimpleTracker.dll"]
