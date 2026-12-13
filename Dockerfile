FROM node:22-alpine

LABEL io.modelcontextprotocol.server.name="io.github.dijkstralabsact/email-preflight-mcp"
LABEL org.opencontainers.image.source="https://github.com/dijkstralabsact/mailpreflight"
LABEL org.opencontainers.image.description="MailPreflight MCP server: audit HTML emails for Outlook, Gmail 102KB clipping, dark mode, VML buttons, and MSO-safe minification."
LABEL org.opencontainers.image.licenses="MIT"

WORKDIR /app
COPY package.json ./
COPY dist/mcp-server.mjs ./dist/mcp-server.mjs

USER node
ENTRYPOINT ["node", "/app/dist/mcp-server.mjs"]
