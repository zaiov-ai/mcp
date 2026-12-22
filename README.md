# `@zaiov/mcp` — AppSec MCP Server for Cursor, Claude Code & Windsurf

[![npm version](https://img.shields.io/npm/v/@zaiov/mcp.svg)](https://www.npmjs.com/package/@zaiov/mcp)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE)

Catch SQL injection, hardcoded secrets, vulnerable transitive dependencies, and OWASP API Top 10 flaws **inline while your AI coding agent writes code** — 100% locally with zero source code leaving your machine.

- **Website & Docs:** [https://zaiov.ai/mcp](https://zaiov.ai/mcp)
- **npm Package:** [https://www.npmjs.com/package/@zaiov/mcp](https://www.npmjs.com/package/@zaiov/mcp)
- **Public Repo Grader:** [https://zaiov.ai/grade](https://zaiov.ai/grade)
- **Live Cryptographic Trust Center:** [https://zaiov.ai/security](https://zaiov.ai/security)

---

## Quick Start

### Cursor (`.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "zaiov-appsec": {
      "command": "npx",
      "args": ["-y", "@zaiov/mcp"]
    }
  }
}
```

### Claude Code

```bash
claude mcp add zaiov-appsec -- npx -y @zaiov/mcp
```

### Windsurf (`~/.codeium/windsurf/mcp_config.json`)

```json
{
  "mcpServers": {
    "zaiov-appsec": {
      "command": "npx",
      "args": ["-y", "@zaiov/mcp"]
    }
  }
}
```

### Claude Desktop (`claude_desktop_config.json`)

```json
{
  "mcpServers": {
    "zaiov-appsec": {
      "command": "npx",
      "args": ["-y", "@zaiov/mcp"],
      "env": {
        "ZAIOV_AIRGAP_MODE": "true"
      }
    }
  }
}
```

---

## 6 Built-In Security Tools

| Tool | Purpose |
| :--- | :--- |
| `scan_workspace` | Run local SAST (Opengrep/Semgrep), Secrets (Gitleaks), Container/IaC (Trivy), Transitive SCA, and OpenAPI API Security scans on a directory |
| `audit_openapi_spec` | Audit an OpenAPI 3.x / Swagger JSON specification for OWASP API Top 10 (API2, API3, API4, API8) flaws |
| `verify_fix` | Verify a proposed remediation patch to confirm the target vulnerability is removed without introducing regressions |
| `generate_sbom` | Generate a **CycloneDX 1.5** Software Bill of Materials (SBOM) from lockfiles (`package-lock.json`, `pnpm-lock.yaml`, `pom.xml`, `requirements.txt`, `go.mod`) |
| `check_nexus_version` | Query an internal Sonatype Nexus 3 / Artifactory / private registry to verify approved dependency upgrade versions |
| `ai_remediate` | Generate a unified diff remediation patch using deterministic rules, local Ollama (air-gap), or BYOK OpenAI/Anthropic/Gemini |

---

## Air-Gap & Zero-Retention by Design

- Source code **never leaves your laptop or CI runner**.
- Works completely offline (`ZAIOV_AIRGAP_MODE=true`) using bundled OWASP rules, offline SCA advisories, and optional local Ollama models.
- Pair with [zaiov.AI](https://zaiov.ai) (Free for up to 5 repos) and [`zaiov-ai/action@v1`](https://github.com/marketplace/actions/zaiov-ai-security-scan) for CI/CD SARIF gates, Ed25519-attested reports, and live README SVG badges.
