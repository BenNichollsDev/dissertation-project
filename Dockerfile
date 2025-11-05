FROM mcr.microsoft.com/dotnet/sdk:8.0 as build
WORKDIR /app

COPY dissertation-project.sln ./
COPY ./dissertation-project/dissertation-project.csproj ./dissertation-project/

RUN dotnet restore
COPY . ./
RUN dotnet publish -c Release -o out

FROM nginx:1.29.3-alpine
WORKDIR /app
EXPOSE 7279
COPY nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/out/wwwroot /usr/share/nginx/html