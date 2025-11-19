# Terraform GitHub Repository Module

Un semplice modulino Terraform che crea un repository GitHub con **nome casuale**, autenticato via PAT (Personal Access Token).

## 📋 Contenuti

- `main.tf` - Configurazione principale con provider GitHub e resource repository
- `variables.tf` - Variabili di input (token e visibility)
- `terraform.tfvars.example` - Template di configurazione

## 🚀 Quick Start

### 1. Preparare l'autenticazione

Hai **due opzioni**:

**Opzione A: Environment variable (consigliato)**
```bash
export GITHUB_TOKEN="ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
```

**Opzione B: terraform.tfvars**
```bash
cp terraform.tfvars.example terraform.tfvars
# Edita terraform.tfvars e aggiungi il token
```

### 2. Inizializzare Terraform

```bash
cd /tmp
terraform init
```

### 3. Pianificare le modifiche

```bash
terraform plan
```

Oppure specifica il token inline:
```bash
terraform plan -var="token=$GITHUB_TOKEN"
```

### 4. Creare il repository

```bash
terraform apply
```

## 📝 Variabili

| Variabile | Tipo | Default | Descrizione |
|-----------|------|---------|-------------|
| `token` | string | (required) | GitHub PAT per l'autenticazione |
| `visibility` | string | `public` | Visibilità: `public` o `private` |

## 📤 Output

Lo script produce questi output:

- `repository_name` - Nome del repository generato casualmente
- `repository_url` - URL HTTPS del repository (es. https://github.com/user/repo-name)
- `repository_clone_url` - URL di clone Git
- `repository_owner` - Proprietario del repository

## 🔍 Esempio output

```bash
$ terraform apply
...

Outputs:

repository_clone_url = "https://github.com/davide/elegant-mink.git"
repository_name = "elegant-mink"
repository_owner = "davide"
repository_url = "https://github.com/davide/elegant-mink"
```

## 🎲 Nome casuale

Il nome del repository viene generato usando `random_pet`:
- Formato: `{aggettivo}-{animale}` (es. `elegant-mink`, `spotted-eagle`)
- Completamente casuale ogni run
- Se `terraform apply` fallisce, il nome verrà generato di nuovo

## 🧹 Cleanup

Per eliminare il repository:

```bash
terraform destroy
```

Conferma il destroy quando richiesto. **Attenzione**: questo eliminerà il repository GitHub!

## 🔐 Sicurezza

- La variabile `token` è marcata come `sensitive` - non sarà stampata negli output
- Si consiglia di usare `export GITHUB_TOKEN=...` anziché hardcodare il token in file
- Non committare `terraform.tfvars` con il token reale in un repository pubblico

## 🛠️ Creazione manuale del PAT

1. Vai su GitHub → Settings → Developer settings → Personal access tokens
2. Genera un nuovo token con scopi:
   - `repo` (accesso completo ai repository)
   - `delete_repo` (se vuoi poter cancellare via Terraform)
3. Copia il token e salvalo in un posto sicuro

## 📚 Provider utilizzati

- **GitHub Provider** v6.0+ - Per gestire le risorse GitHub
- **Random Provider** v3.0+ - Per generare il nome casuale

## 🚨 Troubleshooting

### Errore: "token" variable required
```
Error: Missing required arguments
...
Error: The argument "token" is required, but was not set.
```
**Soluzione**: Usa `export GITHUB_TOKEN=...` oppure aggiungi il token in terraform.tfvars

### Errore: Invalid authentication
```
Error: GET https://api.github.com/user: 401 Unauthorized
```
**Soluzione**: Controlla che il token sia corretto e non scaduto

### Errore: Repository name already exists
```
Error: POST https://api.github.com/user/repos: 422 Unprocessable Entity
```
**Soluzione**: Il nome casuale generato esiste già. Esegui `terraform apply` di nuovo per generare un nome diverso

## 📖 Documentazione

- [Terraform GitHub Provider](https://registry.terraform.io/providers/integrations/github/latest/docs)
- [github_repository Resource](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository)
- [random_pet Resource](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/pet)
