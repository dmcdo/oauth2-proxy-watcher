This Docker image compiles the [oauth2-proxy](https://github.com/oauth2-proxy/oauth2-proxy)
binary with [a patch](https://github.com/oauth2-proxy/oauth2-proxy) that allows for certificate
rotation. In this patched version of oauth2-proxy, the TLS certificates can be reloaded
by sending a SIGHUP signal to the proxy process.

The `oauth2-proxy-watcher` script provides a wrapper that performs this automatically.
