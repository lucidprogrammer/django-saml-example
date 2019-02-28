

Configuration done using the url: https://localhost:9999/pingfederate/app
Base Url: https://localhost:9031
Etity Id: pingsample
Enable Role: Identity Provider
Primary Administrator:
Administrator
71dELWX1gcQn


lucid/G3N0XmVsx2zD


docker run -it --net=host \
-v $(pwd)/in:/opt/in \
-v $(pwd)/out:/opt/out \
pingidentity/pingfederate
