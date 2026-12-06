# Agora Empréstimos — versão para hospedar

Aplicativo de empréstimo diário, pronto para colocar no ar com endereço
próprio, servidor e banco de dados. Tudo em português.

**O que o app faz**

- Login único (e-mail + CPF + senha) que reconhece administrador e cliente.
- Cadastro de cliente com CPF, e-mail, telefone, endereço completo com
  comprovante (foto ou PDF) e conta bancária com chave Pix.
- Solicitação de empréstimo de **R$ 10,00 a R$ 500,00, sob análise de
  crédito**. Parcela = (valor total ÷ nº de parcelas) + 7% do valor total.
  Exemplo: R$ 100,00 em 5x = R$ 27,00 por parcela, total R$ 135,00.
- O administrador pode aprovar um valor **diferente do solicitado**
  (maior ou menor, de R$ 10,00 a R$ 500,00) **e alterar a quantidade de
  parcelas**: só 5, 10, 13, 15, 20, 25 ou 30 parcelas (30 é o máximo). A
  prévia recalcula na hora com o valor e as parcelas escolhidos, com a
  mesma regra de 7%. O empréstimo é criado com o valor aprovado e as
  parcelas escolhidas, e o envio pelo Asaas usa o valor aprovado. O
  cliente vê o valor solicitado e o valor aprovado na área dele.
- **Aceite do cliente quando o valor aprovado é maior que o pedido:** o
  empréstimo **não** é criado na hora. O pedido fica "Aguardando aceite do
  cliente" e o cliente recebe uma notificação na aba Acompanhar (com
  contador), com os dois valores **e as parcelas de cada um** (valor
  aprovado com as parcelas escolhidas pelo administrador, valor pedido com
  as parcelas pedidas): "Aceitar R$ X em Nx (valor aprovado)" ou "Manter
  R$ Y em Nx (valor pedido)". Só depois da escolha dele o empréstimo é
  criado com o valor e as parcelas escolhidos e o envio é feito com esse
  valor. A escolha fica registrada na auditoria e o administrador vê
  o que o cliente escolheu no detalhe do pedido. Se o valor aprovado for
  igual ou menor que o pedido, nada muda: o empréstimo é criado na hora,
  sem aceite, com o valor aprovado e as parcelas escolhidas.
- Limite por cliente definido pelo administrador na análise (R$ 10 a R$ 500)
  ou marcação de não aprovado.
- Pedidos com atualização ao vivo (a cada 4 segundos), comprovante em
  foto/PDF, aprovação/recusa, envio do valor ao cliente.
- Empréstimos, parcelas (a vencer, atrasada, paga), Pix copia e cola ou
  boleto por parcela, recibos, pagamentos parciais e quitação automática.
- Caixa com entradas, saídas, resultado por período (hoje, 7, 30 dias,
  tudo), por forma de pagamento e resumo por dia.
- Integração Asaas nos dois sentidos: envio do valor ao cliente após a
  aprovação (Pix ou TED) e Pix real das parcelas para a conta do
  administrador, com sincronização de recebimentos e de clientes
  (cadastro do cliente criado/atualizado na área de clientes do Asaas).
- **Atendimento ao cliente (chat automático):** aba na área do cliente
  com botões de assuntos e texto livre; as respostas pré-definidas usam
  as regras do app (valores, juros de 7%, Pix, prazos, documentos) e a
  conversa fica salva. O administrador vê as conversas (só leitura) e
  edita as respostas na aba **Atendimento**, sem precisar publicar de
  novo.
- **Cancelar e excluir empréstimos (administrador):** na aba
  Empréstimos, cada empréstimo tem “Cancelar empréstimo” (para as
  cobranças futuras, mantendo o histórico) e “Excluir empréstimo”
  (apaga para sempre o empréstimo e todos os dados dele: parcelas,
  cobranças, pagamentos, envios e lançamentos de caixa, além do pedido
  aprovado ligado a ele), com confirmação digitando EXCLUIR. Há também
  a opção de excluir de uma vez todos os empréstimos cancelados. Tudo
  fica registrado no histórico de auditoria da aba Empréstimos.
- **Cadastro consolidado do cliente na aba Asaas:** no detalhe de um
  pedido, o botão **“Ver cadastro no Asaas”** leva direto ao cadastro
  do cliente na aba Asaas. Lá, cada cliente mostra tudo num só lugar:
  cadastro completo do Agora (nome, CPF, e-mail, telefone, endereço,
  conta/Pix), registro no Asaas (id do cliente, status da sincronização
  e última sincronização, com “Sincronizar agora”), selo **Adimplente**
  ou **Inadimplente** calculado pelas parcelas em atraso no app e
  pelas cobranças OVERDUE do Asaas (com a lista das parcelas vencidas,
  valores, vencimento mais antigo e status no Asaas), todo o histórico
  (pedidos, empréstimos, total emprestado, total pago e ainda deve) e
  o limite de crédito, que pode ser alterado nessa mesma tela. Sem o
  Asaas conectado, o app mostra os dados dele e marca o Asaas como
  “não conectado”.

**Tecnologia**

- Node.js 24, só a biblioteca padrão (sem dependências npm).
- Banco SQLite em `data/agora.db`, criado automaticamente com as tabelas.
- Comprovantes guardados em `data/uploads/`.
- Senhas com scrypt + salt. Sessões de 30 dias.

## 1. Colocar no ar no Render (recomendado, plano gratuito)

1. Crie uma conta em [render.com](https://render.com) e suba esta pasta
   para um repositório no GitHub (ou GitLab/Bitbucket).
2. No painel do Render, clique em **New → Web Service** e escolha o
   repositório. O arquivo `render.yaml` já deixa tudo configurado:
   plano gratuito e disco persistente de 1 GB em `/app/data` (é onde
   ficam o banco de dados e os comprovantes).
   - Alternativa: use o botão **Deploy to Render** do repositório, se o
     seu GitHub estiver conectado ao Render.
3. Aguarde o deploy terminar. O endereço será algo como
   `https://agora-emprestimos.onrender.com`.
   - No plano gratuito o serviço dorme após inatividade e demora alguns
     segundos para acordar no primeiro acesso. Isso é normal.
4. Abra o endereço no navegador. Como ainda não existe administrador,
   aparece a tela **“Primeiro acesso — criar o administrador”**:
   informe nome, e-mail, CPF e crie a senha do administrador.
   Guarde essa senha: só ela autoriza a conexão com o Asaas.
5. Entre como administrador, vá na aba **Asaas** e conecte o Asaas
   (veja o passo 3 abaixo). Comece pelo ambiente de **Testes**.

## 2. Colocar no ar numa VPS ou computador próprio

Pré-requisito: Node.js 24 instalado.

```bash
node server.js
# O app sobe em http://localhost:3000
```

Para rodar sempre (com `systemd`, por exemplo), crie o serviço
apontando para esta pasta e para `node server.js`. A porta é definida
pela variável `PORT` (padrão 3000). Para expor com um endereço e HTTPS,
use um proxy reverso (Nginx/Caddy) apontando para a porta do app.

Com Docker:

```bash
docker build -t agora-emprestimos .
docker run -p 3000:3000 -v agora-data:/app/data agora-emprestimos
```

## 3. Conectar o Asaas (primeiro Testes, depois Produção)

1. Crie a conta no Asaas e, dentro do Asaas, vá em
   **Integrações → API** e gere uma chave de API.
2. **Primeiro, em Testes (Sandbox):** gere a chave de testes. Para o
   envio do valor ao cliente funcionar, a chave precisa ter a permissão
   de **saque via API** marcada na criação. Sem ela, o Asaas recusa a
   transferência.
3. No Agora Empréstimos, entre como administrador → aba **Asaas** →
   informe o CPF do titular, escolha **Testes (Sandbox)**, cole a chave
   e autorize com a sua senha de administrador. O app testa a chave
   antes de salvar.
4. Teste o fluxo com um pedido pequeno: aprove o pedido e veja o envio
   na aba Asaas; gere o Pix de uma parcela na área do cliente.
5. **Depois, em Produção:** gere a chave de produção no Asaas (também
   com permissão de saque), volte na aba Asaas, escolha **Produção** e
   cole a nova chave. A partir daí o dinheiro é de verdade.
6. A chave pode ser pré-configurada por variável de ambiente, sem
   precisar colar na tela (nunca commite uma chave real no código):
   `ASAAS_API_KEY`, `ASAAS_ENV` (`sandbox` ou `production`) e
   `ASAAS_ACCOUNT_CPF`.

Sem o Asaas conectado, o app continua funcionando: os códigos Pix são
gerados pelo próprio app e os envios ficam pendentes com aviso, sem
travar a aprovação.

## 4. Backup

O banco e os comprovantes ficam na pasta `data/`:

- `data/agora.db` — todos os cadastros, pedidos, empréstimos, caixa e
  configurações (inclusive a chave do Asaas, guardada só no servidor).
- `data/uploads/` — os comprovantes de endereço enviados.

Faça cópia dessa pasta com regularidade. Para restaurar, basta colocar
a pasta `data/` de volta antes de iniciar o servidor.

## 5. Estrutura dos arquivos

```
server.js                  Servidor (API + páginas) — Node 24, sem dependências
public/index.html          O aplicativo (uma só página, pt-BR)
public/manifest.webmanifest  Instalação como app ("Adicionar à tela inicial")
public/icon.svg            Logotipo
Dockerfile                 Imagem Docker (node:24)
render.yaml                Configuração do deploy no Render
README.md                  Este guia
data/                      Criado na primeira execução (banco + uploads)
```
