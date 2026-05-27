# Kiro-BugHunter

> Adaptação do [Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) (por **Sachin Sharma**) para o sistema de agentes do **Kiro CLI**. 51 skills · 6-phase workflow · 681 disclosed-report patterns · 24 vulnerability classes.

---

## O que é

Kiro-BugHunter é um agente customizado para o Kiro CLI que transforma a IA em um operador de bug hunting e red-team externo. Ele carrega automaticamente skills especializados por tópico — basta descrever o que você está testando e o conhecimento relevante é injetado no contexto.

**Baseado em:** [Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) por [Sachin Sharma](https://www.linkedin.com/in/sachinsharma8080/) — Bug Hunting & GenAI Security Research.

---

## Instalação

### Pré-requisitos

- **Kiro CLI** instalado e configurado
- **Python 3.9+** (opcional, para scripts auxiliares)

### Instalação rápida

```bash
# 1. Clone o repositório original (se ainda não tiver)
git clone https://github.com/elementalsouls/Claude-BugHunter.git ~/github/Claude-BugHunter

# 2. Crie os diretórios do Kiro
mkdir -p ~/.kiro/agents ~/.kiro/skills/bughunter ~/.kiro/prompts

# 3. Copie os skills
cd ~/github/Claude-BugHunter/skills
for skill_dir in */; do
  skill_name="${skill_dir%/}"
  mkdir -p "$HOME/.kiro/skills/bughunter/$skill_name"
  cp "$skill_dir/SKILL.md" "$HOME/.kiro/skills/bughunter/$skill_name/SKILL.md"
done

# 4. Copie o agente e prompt (do repositório Kiro-BugHunter)
cp bughunter.json ~/.kiro/agents/
cp bughunter.md ~/.kiro/prompts/
```

### Estrutura final

```
~/.kiro/
├── agents/
│   └── bughunter.json              ← Configuração do agente
├── prompts/
│   └── bughunter.md                ← System prompt
└── skills/
    └── bughunter/
        ├── hunt-xss/SKILL.md
        ├── hunt-sqli/SKILL.md
        ├── hunt-ssrf/SKILL.md
        ├── hunt-rce/SKILL.md
        ├── hunt-idor/SKILL.md
        ├── ... (51 skills)
        └── hunt-dispatch/SKILL.md
```

---

## Como usar

### Ativar o agente

```
Ctrl+Shift+B
```

Ou via comando:

```
/agent bughunter
```

### Iniciar um engagement

```
hunt target.com
```

O agente vai perguntar:
1. **Tipo**: Red Team Assessment ou WAPT/BugHunting?
2. **Modo** (se WAPT): Black Box ou Grey Box?

Depois carrega automaticamente os skills relevantes e imprime a taxonomia.

### Exemplos de uso

```
# Recon de subdomínios
Faça recon em target.com, enumere subdomínios e endpoints

# Testar XSS
Estou testando XSS neste endpoint: https://app.target.com/search?q=

# Testar SSRF
Encontrei um parâmetro url= em /api/fetch — teste para SSRF

# Validar um finding
Encontrei um IDOR em /api/users/{id} — valide com o 7-Question Gate

# Gerar relatório
Gere um relatório para HackerOne desta vulnerabilidade de RCE

# Red team em infraestrutura
O alvo usa Okta como IdP e tem VPN Fortinet exposta

# Auditar smart contract
Audite este contrato Solidity para vulnerabilidades
```

### Busca na Knowledge Base

Os 51 skills e docs estão indexados para busca semântica:

```
/knowledge search "SSRF bypass techniques cloud metadata"
/knowledge search "OAuth token theft chain"
```

---

## Skills disponíveis (51)

### Hunt — Vulnerabilidades Web (27)

| Skill | Reports | Foco |
|---|---|---|
| hunt-xss | 174 | Reflected, Stored, DOM, Blind XSS |
| hunt-rce | 67 | Command injection, deserialization, SSTI→RCE |
| hunt-idor | 26 | Broken object-level authorization |
| hunt-sqli | 8 | SQL injection (union, blind, OOB) |
| hunt-ssrf | 9 | Server-side request forgery + cloud metadata |
| hunt-csrf | 10 | Cross-site request forgery |
| hunt-oauth | 10 | OAuth/OIDC token theft, account linking |
| hunt-graphql | 3 | Introspection, batching, auth bypass |
| hunt-xxe | 4 | XML external entity injection |
| hunt-auth-bypass | 4 | Authentication bypass patterns |
| hunt-cache-poison | 4 | Web cache poisoning |
| hunt-race-condition | 3 | TOCTOU, single-packet attack |
| hunt-business-logic | 7 | Logic flaws, price manipulation |
| hunt-subdomain | 11 | Subdomain takeover |
| hunt-misc | 225 | Uncategorized patterns |
| hunt-ssti | — | Server-side template injection |
| hunt-http-smuggling | — | HTTP request smuggling |
| hunt-file-upload | — | Unrestricted file upload |
| hunt-api-misconfig | — | API misconfiguration |
| hunt-cloud-misconfig | — | Cloud service misconfiguration |
| hunt-saml | — | SAML authentication attacks |
| hunt-mfa-bypass | — | MFA bypass techniques |
| hunt-ato | — | Account takeover chains |
| hunt-llm-ai | — | LLM/AI security testing |
| hunt-aspnet | — | ASP.NET specific attacks |
| hunt-sharepoint | — | SharePoint Server attacks |
| hunt-ntlm-info | — | NTLM Type-2 info disclosure |

### Enterprise Platform Attack (7)

| Skill | Foco |
|---|---|
| m365-entra-attack | Microsoft 365 / Entra ID |
| okta-attack | Okta IdP exploitation |
| enterprise-vpn-attack | Cisco, Fortinet, Citrix, Palo Alto, Pulse, SonicWall |
| vmware-vcenter-attack | vSphere / vCenter / Workspace ONE |
| cloud-iam-deep | AWS/Azure/GCP IAM escalation |
| supply-chain-attack-recon | Dependency confusion, CI/CD |
| apk-redteam-pipeline | Android APK reverse + exploitation |

### Metodologia & Recon (7)

| Skill | Foco |
|---|---|
| bug-bounty | Master orchestrator — workflow completo |
| bb-methodology | 5-phase hunting workflow |
| redteam-mindset | Operator discipline (DO NOT STOP) |
| osint-methodology | 5-stage OSINT pipeline |
| offensive-osint | 15-reference probe arsenal |
| web2-recon | Subdomain + endpoint enumeration |
| bb-local-toolkit | Pipeline router para repos locais |

### Reporting & Validation (7)

| Skill | Foco |
|---|---|
| triage-validation | 7-Question Gate (PASS/KILL/CHAIN/DOWNGRADE) |
| report-writing | Templates H1, Intigriti, Immunefi |
| bugcrowd-reporting | VRT-aware reporting |
| redteam-report-template | Client-facing deliverable |
| evidence-hygiene | Cookie redaction, PII black-bar |
| mid-engagement-ir-detection | SOC-patch detection |
| security-arsenal | Payload library (XSS/SSRF/SQLi/SSTI) |

### Web3 (3)

| Skill | Foco |
|---|---|
| web3-audit | Smart contract audit (10 bug classes) |
| meme-coin-audit | Token rug-pull detection |
| hunt-dispatch | Skill-set loader/router |

---

## Workflow de 6 fases

```
1. SCOPE    → Intake do programa, scaffold de engagement
2. RECON    → Enumeração de assets, subdomínios, secrets
3. HUNT     → Teste ativo por classe de vulnerabilidade
4. VALIDATE → 7-Question Gate antes de qualquer report
5. CHAIN    → Escalação de impacto A→B
6. REPORT   → Deliverable apropriado à plataforma
```

### 7-Question Gate (Validação)

Antes de reportar qualquer finding:

1. Existe um HTTP request real provando o bug?
2. O impacto está na lista de impactos aceitos?
3. Está no escopo?
4. Não assume acesso admin?
5. Não é um bug já conhecido/documentado?
6. Impacto concreto (não "teoricamente possível")?
7. Não está na lista de "nunca submeter"?

**Verdicts:** PASS · KILL · CHAIN REQUIRED · DOWNGRADE

---

## Diferenças: Claude-BugHunter vs Kiro-BugHunter

| Aspecto | Claude-BugHunter | Kiro-BugHunter |
|---|---|---|
| Plataforma | Claude Code | Kiro CLI |
| Skills path | `~/.claude/skills/` | `~/.kiro/skills/bughunter/` |
| Slash commands | `/hunt`, `/recon`, `/triage` etc. | Linguagem natural (mesmos workflows) |
| Shell command | `hunt <target>` (via .zshrc) | Diga "hunt target.com" ao agente |
| Ativação | Automática no Claude Code | `Ctrl+Shift+B` ou `/agent bughunter` |
| Knowledge base | Não disponível | Busca semântica nos 51 skills + docs |
| Burp MCP | Suportado | Configurável via `mcpServers` no JSON |

---

## Configuração avançada

### Adicionar Burp MCP

Edite `~/.kiro/agents/bughunter.json` e adicione:

```json
{
  "mcpServers": {
    "burp": {
      "command": "java",
      "args": ["-jar", "~/.BurpSuite/mcp-proxy/mcp-proxy-all.jar"],
      "timeout": 120000
    }
  }
}
```

### Atualizar skills do upstream

```bash
cd ~/github/Claude-BugHunter && git pull
cd skills && for skill_dir in */; do
  skill_name="${skill_dir%/}"
  cp "$skill_dir/SKILL.md" "$HOME/.kiro/skills/bughunter/$skill_name/SKILL.md"
done
```

### Re-indexar knowledge base

No Kiro CLI com o agente bughunter ativo:

```
/knowledge update
```

---

## Escopo

### Coberto

- Bug bounty hunting (web apps, APIs, SaaS, GraphQL, OAuth, JWT)
- Web application pentesting (OWASP completo)
- External red-team (M365, Okta, SharePoint, VMware, VPNs, APK, supply-chain)
- Cloud misconfig + post-credential escalation
- Recon + OSINT
- Web3 / Smart contract audit

### Fora do escopo (por design)

- Active Directory interno (BloodHound, Kerberoasting, DCSync)
- C2 frameworks (Cobalt Strike, Sliver)
- Post-exploit / persistence / lateral movement
- Evasion (AMSI bypass, EDR bypass)
- iOS / hardware / RF / ICS
- Binary exploitation / kernel pwn

---

## Créditos

- **Projeto original:** [Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) por [Sachin Sharma](https://www.linkedin.com/in/sachinsharma8080/)
- **Adaptação Kiro CLI:** Kiro-BugHunter
- **Licença:** Segue a licença do projeto original

---

## Troubleshooting

| Problema | Solução |
|---|---|
| Agente não aparece | Verifique que `~/.kiro/agents/bughunter.json` existe e é JSON válido |
| Skills não carregam | Confirme que os SKILL.md têm frontmatter YAML com `name` e `description` |
| Knowledge base vazia | Execute `/knowledge add` apontando para `~/.kiro/skills/bughunter` |
| Prompt não carrega | Verifique o path absoluto no campo `prompt` do JSON |
| Atalho não funciona | Confirme que `ctrl+shift+b` não conflita com outro agente |
