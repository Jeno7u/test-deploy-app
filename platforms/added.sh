cd /srv/go-example/platforms

docker compose build
docker compose push

sky app remove -a custom -y
sky platform-remove my-platform -y
sky platform-add my-platform -i reg.hsd.tcinet.su/platform-custom:latest

sky app create custom my-platform -t admin
cd /srv/go-example/ && sky app deploy -a custom .