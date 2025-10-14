FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY DevOpsAssignment1.1/*.csproj ./DevOpsAssignment1.1/
RUN dotnet restore ./DevOpsAssignment1.1/DevOpsAssignment1.1.csproj
COPY DevOpsAssignment1.1/ ./DevOpsAssignment1.1/
WORKDIR /src/DevOpsAssignment1.1
RUN dotnet publish -c Release -o /app/publish
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 80
ENTRYPOINT ["dotnet", "DevOpsAssignment1.1.dll"]
