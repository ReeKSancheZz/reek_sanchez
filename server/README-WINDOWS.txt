DEAD SPACE 2 SERVER - WINDOWS BUILD PACKAGE

IMPORTANT
This is a build package for the current open-ds2-server source, not a
verified working multiplayer server. The source has incomplete matchmaking
and game-list responses. Successful compilation does not prove that a client
can host or join a match.

BUILD
The GitHub Actions workflow checks out the Asio and spdlog git submodules,
installs OpenSSL through vcpkg, builds with MSVC, and uploads an artifact named
ds2-server-windows-x64.

RUNTIME CONFIGURATION
1. Extract the artifact ZIP.
2. Create a certs folder next to ds2-server.exe.
3. Put server.crt and server.key in certs\.
4. Edit config.ini and set advertised_blaze_host to the host PC's LAN IPv4
   address (for example 192.168.1.100). Do not use 127.0.0.1 for a second PC.
5. Run START_SERVER.bat.

PORTS IN THIS SOURCE
TCP 42127 - Redirector SSL
TCP 10041 - Blaze SSL
TCP 17502 - QoS HTTP

Open these ports in Windows Firewall for Private networks before LAN testing.
The actual game traffic port and exact client redirect/hosts configuration
still need to be confirmed against the Dead Space 2 client build.

CERTIFICATE
The server requires a certificate and private key. The project contains a
certificate-generation script for Unix-like systems; this Windows package
intentionally does not fabricate certificate files. Generate a self-signed
certificate with an OpenSSL installation, for example:

  openssl req -x509 -newkey rsa:2048 -keyout server.key -out server.crt -days 3650 -nodes -subj "/CN=ds2-lan"

Move the resulting files into certs\ as server.key and server.crt.

KNOWN LIMITATIONS
- GameManager ListGames currently returns only a game count, not serialized
  game entries.
- Matchmaking is an acknowledgement stub, not a functioning queue.
- QoS response currently reports loopback (127.0.0.1), so LAN/NAT behavior
  is not correct yet.
- Create/join response formats and host game networking have not been
  validated against a real two-PC session.
