# CORS
CORS = Cross-Origin Resource Sharing
It is a browser security mechanism that controls whether a webpage can make requests to another origin
CORS protects users from malicious websites reading sensitive data from other sites
Origin = Scheme (http/https) + HOST + PORT

## Why CORS exists
Without CORS:
A malicious site could:
evil.com → fetch(bank.com/account)
And steal your private data using your logged-in cookies
So browsers block such cross-origin reads unless server explicitly allows them

## Origin
Origin = Scheme(https/http) + Host + Port

## How it works
Browser sends:
Origin: https://client.com

Server replies:
Access-Control-Allow-Origin: https://client.com

If allowed → browser exposes response
If not → browser blocks it

## Common Mistake
Access-Control-Allow-Origin: *
Access-Control-Allow-Credentials: true
Invalid and insecure

## Preflight (OPTIONS)
For unsafe methods (PUT, DELETE, custom headers), browser first sends:
OPTIONS /api
Server must approve it

## How SSL Certificate Works? - HTTPS
SSL / TLS Certificate
An SSL certificate is a digital document that proves:
This public key belongs to this domain

It contains:
Domain name
Public key
Issuer (CA like DigiCert, Let’s Encrypt)
Signature of CA

### How HTTPS Works (TLS Handshake)
Client connects to https://site.com
Server sends SSL certificate
Browser verifies CA signature
Browser trusts public key
Browser generates a symmetric session key
Session key encrypted with server public key
Server decrypts using private key
Now both use symmetric encryption for data

### Why both Asymmetric + Symmetric?
| Type       | Reason              |
| ---------- | ------------------- |
| Asymmetric | Secure key exchange |
| Symmetric  | Fast data transfer  |


### SSL certificates prevent:
Man-in-the-middle attacks
Fake websites
Data tampering
Because attacker cannot fake CA signature

### SSL vs TLS
SSL (Secure Sockets Layer)
Older protocol
Versions: SSL 2.0, 3.0
Now deprecated and insecure

TLS (Transport Layer Security)
Successor to SSL
Modern versions: TLS 1.2, TLS 1.3
What HTTPS actually uses today

People still say “SSL”, but technically it is TLS

### Let’s Encrypt
Let’s Encrypt is a free, automated Certificate Authority (CA)
It provides:
Free TLS certificates
Automated renewal
Domain validation
Short-lived certificates (90 days)
Used to make HTTPS free and universal

### How TLS works
A TLS certificate contains the server’s public key and a CA signature; the CA’s public key is already trusted by the browser and is not stored inside the certificate

## Forward Proxy vs Reverse Proxy vs Load Balancer
| Feature          | Forward Proxy                      | Reverse Proxy          | Load Balancer           |
| ---------------- | ---------------------------------- | ---------------------- | ----------------------- |
| Sits in front of | Client                             | Server                 | Servers                 |
| Represents       | Client                             | Server                 | Server pool             |
| Hides            | Client identity                    | Server identity        | Individual servers      |
| Used for         | Access control, caching, anonymity | Security, SSL, routing | Traffic distribution    |
| Example          | Corporate proxy                    | Nginx, Apache          | Nginx, HAProxy, AWS ELB |

## Antipatterns 
These are common solutions to common problems where the solution is ineffective and may result in undesired consequences
An antipattern is different from bad practice when:
1. It is a common practice that initially looks like an appropriate solution but ends up having bad consequences that outweigh any benefits
2. There’s another solution that is known, repeatable, and effective

