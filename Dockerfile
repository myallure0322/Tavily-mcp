FROM node:22-alpine

LABEL org.opencontainers.image.source="https://github.com/<YOUR_GITHUB>/<YOUR_REPO>"
LABEL org.opencontainers.image.description="Self-hosted Tavily MCP over Streamable HTTP"
LABEL org.opencontainers.image.licenses="MIT"

RUN npm install -g supergateway tavily-mcp@latest

ENV PORT=8000
EXPOSE 8000

CMD ["sh", "-lc", "exec supergateway --stdio 'tavily-mcp' --outputTransport streamableHttp --streamableHttpPath /mcp --port ${PORT:-8000} --healthEndpoint /healthz --logLevel info"]