# Docker For Open Source Contributors - Part 2

## Docker Network Drivers
Docker containers communicate over networks, and Docker provides different network drivers for various use-cases

1. bridge (default)
Containers on same host communicate via a private network
Suitable for single-host apps
docker network create my-bridge --driver bridge

2. host
Container shares host network stack
No isolation, high performance

3. overlay
Connects containers across multiple Docker hosts
Used in Docker Swarm

4. macvlan
Assigns MAC address to container
Container appears as a physical device on the network

5. none
No networking. Container is isolated

## docker network inspect
Purpose: View detailed information about a Docker network

Command
docker network inspect <network_name_or_id>

Example
docker network inspect bridge

