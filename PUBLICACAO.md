# Guia de Publicação — Agora Empréstimos

Tudo o que você precisa para colocar o site no ar e operar normalmente.

## O que já está pronto

O pacote `agora-emprestimos-deploy.zip` contém o aplicativo completo, com
servidor e banco de dados:

- Login único (administrador e cliente na mesma tela)
- Cadastro de cliente com CPF, endereço, comprovante e conta/Pix
- Pedidos de R$ 10,00 a R$ 500,00, sob análise de crédito
- Juros: parcela = (valor total ÷ nº de parcelas) + 7% do valor total
  (exemplo: R$ 100,00 em 5x = R$ 27,00 por parcela, total R$ 135,00)
- Aprovação com valor diferente do pedido (maior ou menor)
- Aceite do cliente quando o valor aprovado é maior que o pedido
  (em finalização — o pacote será atualizado assim que terminar)
- Painel do administrador: Hoje, Pedidos, Empréstimos, Caixa, Clientes,
  Asaas, Atendimento
- Cadastro do cliente na aba Asaas, com selo Adimplente/Inadimplente
- Atendimento ao cliente: chat automático com respostas prontas
- Cancelar e excluir empréstimos (excluir apaga todos os dados do empréstimo)
- Integração Asaas nos dois sentidos: envio do valor na aprovação e Pix
  real das parcelas, com sincronização de clientes por CPF

O aplicativo começa vazio: nenhum cliente, pedido ou empréstimo do
aplicativo do Muse vem junto. É um banco de dados novo.

## Passo 1 — Colocar os arquivos no GitHub (grátis)

1. Crie uma conta no GitHub (github.com), se ainda não tiver.
2. Crie um repositório novo, chamado `agora-emprestimos`, privado.
3. Descompacte o arquivo `agora-emprestimos-deploy.zip` no seu computador.
4. Suba todos os arquivos da pasta para o repositório (botão
   "uploading an existing file" ou arraste os arquivos).

## Passo 2 — Publicar no Render (grátis)

1. Crie uma conta no Render (render.com), entrando com o GitHub.
2. Clique em **New +** → **Web Service** e escolha o repositório
   `agora-emprestimos`.
3. Configure:
   - **Runtime:** Docker
   - **Instance Type:** Free
   - **Disk:** o arquivo `render.yaml` já cria um disco de 1 GB para o
     banco de dados. Se criar o serviço à mão, adicione um disco
     persistente montado em `/app/data`.
4. Clique em **Create Web Service**. O Render vai publicar e te dar o
   endereço, parecido com `agora-emprestimos.onrender.com`.
5. No plano gratuito, o site "dorme" depois de um tempo sem uso: o
   primeiro acesso pode demorar cerca de 1 minuto para acordar. Depois
   disso, funciona normalmente.

## Passo 3 — Criar o administrador

1. Abra o endereço do site.
2. Na primeira tela, crie a conta do administrador com o seu e-mail,
   CPF e uma senha.
3. Guarde essa senha: ela é a chave do painel do administrador.

## Passo 4 — Conectar o Asaas (testar antes, produção depois)

1. No painel do administrador, abra a aba **Asaas**.
2. Primeiro, cole a chave de **Testes (Sandbox)** e faça um teste
   completo (passo 5). Assim nenhum dinheiro de verdade se move.
3. Depois do teste, troque para a chave de **Produção** (ambiente
   Produção), com permissão de saque.
4. Atenção: a chave de produção só foi mostrada uma vez, na janela do
   Asaas que ficou aberta. Se você não copiou, gere uma nova em
   asaas.com → Integrações → Chaves de API, com permissão de saque.
5. O cadastro da conta no Asaas ainda aparece como "Em análise". Isso
   não impediu gerar a chave, mas algumas operações de produção podem
   ter limite até a aprovação do cadastro.

## Passo 5 — Teste antes de abrir para os clientes

Com a chave de Testes conectada:

1. Crie uma conta de cliente de teste e faça um pedido de R$ 10,00.
2. Como administrador, aprove o pedido e confira se o empréstimo
   aparece com as parcelas certas.
3. Na área do cliente, confira se o Pix da parcela aparece.
4. Teste o chat de Atendimento e a aba Asaas.
5. Se tudo estiver certo, troque a chave para Produção e apague o
   cliente de teste.

## Passo 6 — Operação do dia a dia

- **Aprovar pedidos:** aba Pedidos → detalhe → Aprovar (com o valor
  que você quiser, de R$ 10,00 a R$ 500,00). Se aprovar por valor maior
  que o pedido, o cliente escolhe qual valor quer receber.
- **Receber parcelas:** o cliente paga o Pix na área dele; a baixa é
  automática quando o Asaas confirma.
- **Caixa:** aba Caixa mostra entradas, saídas e saldo por período.
- **Backup:** baixe uma cópia do arquivo `data/agora.db` de tempos em
  tempos (no Render, pelo disco persistente). Ele guarda tudo: clientes,
  pedidos, empréstimos e caixa.

## Avisos importantes

- Em Produção, aprovar um pedido envia **dinheiro de verdade** para o
  cliente e as parcelas geram **Pix de verdade**.
- Nunca compartilhe a chave de API do Asaas nem a senha do administrador.
- O endereço do Render pode mudar se você recriar o serviço. Para ter
  um endereço fixo com o seu domínio (ex.: agoraemprestimos.com.br),
  compre o domínio e aponte para o Render — isso pode ser feito depois,
  sem mexer no aplicativo.
