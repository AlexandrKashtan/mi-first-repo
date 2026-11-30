FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
LABEL org.opencontainers.image.source=https://github.com/AlexandrKashtan/mi-first-repo
WORKDIR /src
COPY HelloDevOps/ HelloDevOps/
RUN dotnet publish HelloDevOps -c Release -o /out

FROM mcr.microsoft.com/dotnet/runtime:10.0
WORKDIR /app
COPY --from=build /out .
ENTRYPOINT ["dotnet", "HelloDevOps.dll"]
