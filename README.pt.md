# 🏫 SAGE Education - Gestão Institucional / ERP

**Módulo:** SGA, SGE e SEI  
**Versão:** 2.0.x  
**Tryton:** 8.0.x


---


## 📘 Sobre o Projecto

O **SAGE Education** é um projecto ***gratuito e de código aberto*** para ***educadores, instituições de ensino e governos***.
Oferece as funcionalidades de um **Sistema de Gestão Académica (AMS), Sistema de Gestão Escolar (SMS) e Sistema de Informação Educativa (EIS)**.
A sua concepção ***modular, escalável e segura*** permite que seja implementado em cenários muito diversos: desde **pequenas escolas** e **centros de formação** até **grandes sistemas nacionais de ensino público**.

O SAGE Education conta com uma comunidade crescente, comprometida e amigável, que reúne o melhor das áreas das ***ciências da educação, pedagogia, tecnologia educativa e informática***.
Independentemente do local do mundo onde viva, partilhamos a paixão por defender a educação e a tecnologia educativa como um direito humano inegociável.

Esperamos que o **SAGE Education** o motive e inspire, e estamos ansiosos por tê-lo como parte da equipa.


Disponibilizamos um servidor de demonstração público onde pode experimentar o SAGE Education com diferentes perfis de acesso:
[app.sage-edu.comunidadedosaber.ao](https://app.sage-edu.comunidadedosaber.ao)


| Perfil        | Utilizador | Palavra-passe  |
|---------------|------------|----------------|
| Estudante     | student    | sage_education |
| Professor     | teacher    | sage_education |
| Secretaria    | secretary  | sage_education |
| Direcção      | direction  | sage_education |
| Administrador | admin      | sage_admin     |


---


## ⚙️ Módulos do SAGE Education

**🎓 SGA** - Sistema de Gestão Académica (*Academic Management System*)

**🏫 SGE** - Sistema de Gestão Escolar (*School Management System*)

**🏢 SIE** - Sistema de Informação Educativa (*Educational Information System*)

### 🎯 Objectivo Principal

O SAGE Education centraliza **todos os aspectos da gestão escolar**, incluindo:
- Organização institucional
- Estrutura académica e cursos
- Matrículas e transferências de estudantes
- Gestão de turmas, professores e assiduidade
- Avaliações e métricas
- Relatórios, painéis de controlo e interfaces de utilizador

### ✨ Visão Geral dos Módulos

#### 🏛️ Akademy Party – Gestão Base de Entidades
- [https://github.com/comunidade-do-saber/akademy-party](https://github.com/comunidade-do-saber/akademy-party)

#### 🏢 Akademy Company – Gestão Institucional
- [https://github.com/comunidade-do-saber/akademy-company](https://github.com/comunidade-do-saber/akademy-company)

#### 🏫 Akademy Class – Gestão Académica e de Turmas
- [https://github.com/comunidade-do-saber/akademy-classe](https://github.com/comunidade-do-saber/akademy-classe)
- [https://github.com/comunidade-do-saber/akademy-classe-evaluation](https://github.com/comunidade-do-saber/akademy-classe-evaluation)

#### 📝 Akademy Matriculation – Matrículas e Candidaturas
- [https://github.com/comunidade-do-saber/akademy-matriculation](https://github.com/comunidade-do-saber/akademy-matriculation)
- [https://github.com/comunidade-do-saber/akademy-matriculation_confirmation](https://github.com/comunidade-do-saber/akademy-matriculation_confirmation)


---


## 🌍 Público-Alvo

- Instituições de ensino
- Administradores de sistemas
- Contribuidores de código aberto
- Governos e ONG
- Integradores de software educativo


### 🌐 Página Principal

**Website:** [comunidadedosaber.ao](https://comunidadedosaber.ao)  
**Aplicação:** [app.sage-edu.comunidadedosaber.ao](https://app.sage-edu.comunidadedosaber.ao)  
**Documentação:** [docs.sage-edu.comunidadedosaber.ao](https://docs.sage-edu.comunidadedosaber.ao)  
**Equipa:** [comunidadedosaber.ao](https://comunidadedosaber.ao)  
**PyPI:** [SAGE Edu](https://pypi.org/user/comunidade_do_saber)


---


## 🤝 Contribuir

As contribuições são bem-vindas!
Por favor, abra uma *issue* ou submeta um *pull request* seguindo as directrizes de contribuição do SAGE Edu.

### 💬 Suporte Técnico

Se encontrar algum erro ou precisar de suporte técnico, contacte-nos através dos canais abaixo:

- 📧 **E-mail:**
    - [suporte@comunidadedosaber.ao](mailto:suporte@comunidadedosaber.ao)
    - [comercial@comunidadedosaber.ao](mailto:comercial@comunidadedosaber.ao)
- 💬 **WhatsApp:** [+244 955 868 110](https://wa.me/244955868110)


---


## 📋 Instalação (v2.0)


### 🐳 Início Rápido com Docker (Recomendado)

**Requisitos:** Docker e Docker Compose.

```bash
git clone https://github.com/comunidade-do-saber/sage-edu-docker.git
cd sage-edu-docker
docker compose up -d
```

Renomeie o ficheiro `.env.example` para `.env` e defina as suas próprias palavras-passe (apenas letras e números).

Construa e inicie:

```bash
docker compose up -d --build
```

O primeiro arranque demora alguns minutos (configuração da base de dados, activação dos módulos e
importação de países e moedas). Acompanhe o progresso com:

```bash
docker compose logs -f tryton
```

Quando vir `Running on http://...:8000`, abra **http://localhost:8000** e inicie sessão:

### 🔧 Comandos úteis

```bash
docker compose down        # parar (mantém os dados)
docker compose down -v     # parar e APAGAR todos os dados
docker compose logs -f     # ver os registos (logs)
```

### 🔒 Notas de segurança

- `Isto não foi concebido para ser executado em produção.`
- Altere as palavras-passe predefinidas antes de expor o sistema fora da sua máquina.
- Utilize HTTPS (por exemplo, através de um *proxy* inverso) em produção.