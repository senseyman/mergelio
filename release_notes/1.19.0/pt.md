# Novidades

- **Veja os conflitos antes do merge.** O Mergelio agora descobre se um merge teria conflitos, sem mexer na sua árvore de trabalho nem no índice.
  - Na barra lateral, um branch local que teria conflitos ao ser mesclado no atual mostra um ícone de merge. Passe o cursor sobre ele para ver os arquivos em conflito (até cinco e depois quantos mais).
  - Quando o seu branch e o upstream dele avançaram, o botão **Pull** mostra um aviso se o pull teria conflitos. Passe o cursor sobre o botão para ver quais arquivos. Não há aviso quando o pull faria rebase, seja porque você escolheu **Rebase** no Mergelio ou porque `pull.rebase` ou `branch.<nome>.rebase` mandam o git fazer isso. Uma mudança nessa configuração vale a partir da próxima atualização.
  - Uma pull request aberta para revisão mostra se faz merge sem conflitos no destino ou quais arquivos teriam conflito. A verificação é local, com os commits que a revisão já baixou.
  - Até 50 branches são verificados de uma vez, e de novo só quando algum branch se move. É preciso git 2.40 ou mais recente. Com um git mais antigo, nada é mostrado.
- **Verificações de CI nos detalhes do commit.** No GitHub e no GitLab, os detalhes de um commit selecionado agora têm uma seção **Verificações** com as execuções de CI e seus jobs, o estado de cada job e quanto tempo levou. Clique em um job para ler o log no Mergelio: com cores, ao vivo enquanto o job roda, ou o fim de um log muito longo com um link para o completo. Um job de outro serviço abre a página dele no navegador. O GitHub só mostra logs de jobs para uma conta conectada, então, sem token, o Mergelio pede para conectar uma em **Preferências → Credenciais**. Os jobs são ordenados pelo nome, então `Tests (2/4)` vem antes de `Tests (10/12)`.
- **Execute a CI novamente pelo Mergelio.** Com **Permitir ações no forge** ativado e um token que permita, o cabeçalho de **Verificações** tem **Executar novamente as falhas** quando a CI do próprio forge falhou, e um log aberto tem **Executar job novamente** quando o job terminou. Nenhum dos dois pede confirmação, já que nada se perde. Depois de executar de novo, o Mergelio verifica a CI do commit a cada poucos segundos durante um minuto, e um log aberto acompanha a nova tentativa do job. Enquanto as ações estão desativadas, os botões ficam desabilitados e a dica explica o motivo.
- **Selos de CI no grafo.** Um pequeno ícone ao lado da mensagem de um commit mostra se a CI passou, falhou, está em andamento ou terminou com resultados mistos. Passe o cursor sobre ele para ler o resultado por extenso. Os selos vêm da CI que o Mergelio já leu: commits cujas verificações você abriu e pull requests abertas. Com token, o Mergelio também lê até 20 pontas de branch no `origin`. Sem token, não pede nada a mais.
- **A revisão de uma pull request lista a CI como a seção Verificações**, agrupada por execução, e os jobs também abrem o log no Mergelio.
- **Clique em uma tag para encontrar o commit.** Clicar em uma tag na barra lateral seleciona no grafo o commit que ela marca, e a tag fica destacada enquanto esse commit estiver selecionado. Um clique duplo faz checkout da tag como HEAD desanexado.

# Alterações

- **Mais rápido com históricos grandes.** Medido no repositório do SDK do Flutter, cerca de 100.000 commits:
  - Rolar até a próxima página do histórico não relê mais todas as páginas anteriores, então cada página leva mais ou menos o mesmo tempo, não importa o quanto você desceu.
  - O grafo não lê mais a descrição completa de cada commit. As descrições carregam quando você seleciona um commit, e **Editar mensagem…** lê a descrição antes de abrir. Se a mensagem não puder ser lida, ele avisa em vez de abrir com a descrição vazia. A primeira página agora carrega em cerca de dois terços do tempo.
  - Histórico, diffs e blame não são mais processados na thread que desenha a janela, então os grandes não a fazem travar.
  - No macOS e no Windows, salvar um arquivo no editor atualiza só a lista de alterações: um comando git em vez de mais de uma dúzia. O foco da janela, o atalho de atualizar, suas próprias ações e os comandos do terminal continuam atualizando tudo.

# Correções

- No GitHub, um commit com muitas verificações agora lista todas, não só a primeira página.
