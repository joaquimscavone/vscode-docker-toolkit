# VS Code Docker Toolkit

Repositório de configurações e scripts reutilizáveis do Visual
Studio Code para ambientes de desenvolvimento baseados em Docker.

O projeto tem como objetivo padronizar, simplificar e automatizar
a integração entre o ambiente de desenvolvimento e os serviços
executados em containers, proporcionando maior produtividade
e reduzindo a necessidade de configurações manuais.

## Funcionalidades

Atualmente, o projeto disponibiliza:

- Configuração automatizada do terminal integrado do VS Code;
- Integração do PowerShell com o Docker Compose;
- Execução de comandos PHP, Composer e npm diretamente nos containers;
- Personalização do serviço Docker Compose de destino;
- Reutilização das configurações em diferentes projetos.

## Requisitos

- Visual Studio Code;
- Windows com PowerShell;
- Docker Desktop instalado e em execução;
- Docker Compose;
- Projeto configurado para execução em containers.

## Estrutura dos arquivos

```text
.vscode/
├── settings.json
└── terminal-functions.ps1
```

| Arquivo | Descrição |
| --- | --- |
| `settings.json` | Configura o ambiente do VS Code e o carregamento automático dos scripts no terminal integrado. |
| `terminal-functions.ps1` | Define as funções responsáveis pelo encaminhamento dos comandos ao serviço Docker Compose configurado. |

## Instalação

1. Copie o diretório `.vscode` deste repositório para a raiz
   do seu projeto.
2. Verifique o nome do serviço de aplicação definido no
   arquivo `compose.yaml`.
3. Configure o serviço de destino, caso necessário.
4. Abra o projeto no Visual Studio Code.
5. Inicie os serviços do Docker Compose:

```bash
docker compose up -d
```

6. Abra um novo terminal integrado no VS Code.

As funções serão carregadas automaticamente.

Caso o projeto já possua um diretório `.vscode`, integre
as configurações existentes aos arquivos disponibilizados
por este repositório.

## Configuração do serviço Docker Compose

Por padrão, o script utiliza o serviço `web` como destino
para a execução dos comandos.

Caso o projeto utilize outro nome de serviço, altere a
variável `$script:ComposeService` no arquivo
`.vscode/terminal-functions.ps1`:

```powershell
$script:ComposeService = "web"
```

O valor deve corresponder ao nome do serviço definido na
seção `services` do arquivo `compose.yaml`, e não ao
atributo `container_name`.

Exemplo:

```yaml
services:
  web:
    container_name: application
```

Nesse caso, o valor utilizado deverá ser `web`.

## Utilização

### Execução de comandos no terminal integrado

Após a configuração e a inicialização dos containers,
os comandos podem ser executados diretamente no terminal
integrado do VS Code, sem a necessidade de informar
explicitamente o comando `docker compose exec`.

### PHP

```bash
php -v
php artisan migrate
```

### Composer

```bash
composer install
composer update
```

### npm

```bash
npm install
npm run dev
npm run build
```

Os comandos são encaminhados automaticamente ao serviço
Docker Compose configurado.

Por exemplo, ao executar:

```bash
php artisan migrate
```

O script encaminha a execução ao container, dispensando
a digitação do comando completo:

```bash
docker compose exec web php artisan migrate
```

### Carregamento manual

Caso o terminal já esteja aberto, as funções podem ser
carregadas manualmente por meio do comando:

```powershell
. .\.vscode\terminal-functions.ps1
```

## Benefícios

- Redução de comandos repetitivos;
- Padronização dos ambientes de desenvolvimento;
- Simplificação da integração entre VS Code e Docker;
- Reutilização das configurações em diferentes projetos;
- Redução da necessidade de instalação local das ferramentas
  executadas nos containers;
- Maior produtividade durante o desenvolvimento.

## Contribuições

Contribuições são bem-vindas, especialmente aquelas
relacionadas à integração de novas ferramentas, à automação
de tarefas e ao aprimoramento das configurações do VS Code
para ambientes de desenvolvimento baseados em Docker.