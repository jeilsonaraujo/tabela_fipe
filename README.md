# Tabela Fipe - Flutter App

Um aplicativo Flutter para consulta da Tabela Fipe de veículos, permitindo aos usuários pesquisar preços de carros por marca, modelo e ano.

## 📱 Sobre o Projeto

Este aplicativo consome a API da Tabela Fipe para fornecer informações atualizadas sobre preços de veículos no mercado brasileiro. O usuário pode navegar através de uma interface intuitiva para encontrar o valor de referência de qualquer carro.

### Funcionalidades

- ✅ Listagem de marcas de veículos
- ✅ Visualização de modelos por marca
- ✅ Consulta de anos disponíveis por modelo
- ✅ Detalhes completos do veículo incluindo preço Fipe
- ✅ Navegação hierárquica (Marca → Modelo → Ano → Detalhes)
- ✅ Interface moderna e responsiva
- ✅ Splash screen personalizada

## 🏗️ Arquitetura

O projeto segue uma arquitetura limpa e organizada baseada em MVVM (Model-View-ViewModel):

```
lib/
│
├── app.dart                # Configuração principal do app
│
├── main.dart               # Ponto de entrada da aplicação
│
├── core/                   # Funcionalidades centrais
│   │
│   ├── inject.dart         # Injeção de dependências (GetIt)
│   ├── router.dart         # Configuração de rotas (GoRouter)
│   ├── view_status.dart    # Estados da view
│   └── http_service.dart   # Serviço HTTP (Dio)
│
├── data/                   # Camada de dados
│   │
│   ├── dto/                # Data Transfer Objects
│   │   │
│   │   ├── marca_dto.dart
│   │   ├── model_dto.dart
│   │   ├── ano_modelo_dto.dart
│   │   └── dados_veiculo_dto.dart
│   │
│   └── repository/
│       │
│       └── repository.dart # Repositório para API calls
│
├── features/               # Funcionalidades por feature
│   │
│   ├── marcas/             # Listagem de marcas
│   ├── marca_detail/       # Detalhes da marca (modelos)
│   ├── modelo_detail/      # Detalhes do modelo (anos)
│   └── veiculo_detalhes/   # Detalhes finais do veículo
│
└── widgets/                # Widgets reutilizáveis
    │
    └── splashscreen.dart
```

## 🛠️ Tecnologias Utilizadas

- **Flutter** - Framework principal
- **Dart** - Linguagem de programação
- **Provider** - Gerenciamento de estado
- **GoRouter** - Navegação e roteamento
- **Dio** - Cliente HTTP para requisições
- **GetIt** - Injeção de dependências

### Dependências Principais

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5+1      # Gerenciamento de estado
  go_router: ^16.2.1      # Roteamento
  dio: ^5.9.0             # Cliente HTTP
  get_it: ^8.2.0          # Injeção de dependências
```

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK (3.29.0)
- Android Studio / VS Code
- Emulador Android ou dispositivo físico

### Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd tabela_fipe
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o aplicativo:
```bash
flutter run
```

## 📡 API

O aplicativo utiliza a API pública da Tabela Fipe:

**Base URL:** `https://parallelum.com.br/fipe/api/v1`

### Endpoints Utilizados:

- `GET /carros/marcas` - Lista todas as marcas
- `GET /carros/marcas/{marca}/modelos` - Lista modelos de uma marca
- `GET /carros/marcas/{marca}/modelos/{modelo}/anos` - Lista anos de um modelo
- `GET /carros/marcas/{marca}/modelos/{modelo}/anos/{ano}` - Detalhes do veículo

**Documentação completa:** https://deividfortuna.github.io/fipe/

## 🎯 Fluxo de Navegação

1. **Splash Screen** - Tela inicial com carregamento
2. **Marcas** (`/marcas`) - Lista de todas as marcas disponíveis
3. **Modelos** (`/marcas/marca_detail/{codigo}`) - Modelos da marca selecionada
4. **Anos** (`/marcas/marca_detail/{marca}/modelo_detail/{modelo}`) - Anos disponíveis
5. **Detalhes** (`/marcas/marca_detail/{marca}/modelo_detail/{modelo}/ano/{ano}`) - Informações completas e preço

## 🎨 Padrões de Código

O projeto segue as boas práticas do Flutter e Dart:

- **Effective Dart** - Guia de estilo oficial
- **UpperCamelCase** para classes e widgets
- **snake_case** para arquivos
- **Imutabilidade** com `final` e `const`
- **Separação de responsabilidades** entre UI, lógica e dados
- **DTOs tipados** para serialização segura

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.


---

**Desenvolvido com ❤️ usando Flutter**
