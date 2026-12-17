# Quiz de Natal

Site estático (GitHub Pages) com banco gratuito no Supabase para as reservas e para as suas edições.

## 1. Banco de dados (Supabase, uns 10 min)

1. Crie uma conta em supabase.com e um projeto novo (região São Paulo). Guarde a senha do banco.
2. Abra **SQL Editor**, cole o conteúdo de `supabase.sql`, **troque o e-mail** na linha marcada pelo seu e clique em **Run**.
3. Em **Authentication > Users**, clique em **Add user** e crie seu login com o mesmo e-mail e uma senha (marque para confirmar o e-mail automaticamente).
4. Em **Authentication > Sign In / Providers**, desligue a opção que permite novas pessoas se cadastrarem.
5. Em **Project Settings > API Keys** (e **Data API**), copie a **URL do projeto** e a chave **anon** (ou **publishable**) e cole em `config.js`.

## 2. Publicar (GitHub Pages)

1. Faça commit e push do `config.js` preenchido.
2. No GitHub: **Settings > Pages > Branch: main / (root) > Save**.
3. Em 1 ou 2 minutos o site fica em: https://gabrielleqserrano.github.io/QuizNatal/

## 3. Usar

- **Editar presentes, textos e favoritos:** link "área da dona" no rodapé, entre com seu e-mail e senha, edite e toque em **Salvar**.
- **Mandar pras pessoas:** aba **Enviar** (aparece depois do login). Gera um link com o nome de cada pessoa e mensagem pronta pro WhatsApp.
- **Reservas:** qualquer pessoa com o link reserva sem criar conta. A reserva não guarda nome. Quem reservou pode desfazer no mesmo aparelho; você pode liberar qualquer uma no painel.

## Observações

- A chave anon é pública por natureza; as regras do `supabase.sql` impedem que outras pessoas editem o site ou desfaçam reservas alheias.
- Projetos gratuitos do Supabase pausam após uma semana sem nenhum acesso. Se isso acontecer, é só entrar no painel do Supabase e reativar.
