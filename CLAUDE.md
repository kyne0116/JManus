# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run Commands

**Using Make (requires mvnd - Maven Daemon):**
```bash
make build              # Build: mvnd package -DskipTests=true
make test               # Run all tests: mvnd test
make format-fix         # Format code: mvnd spring-javaformat:apply
make format-check       # Check formatting: mvnd spring-javaformat:validate
make spotless-apply     # Remove unused imports: mvnd spotless:apply
make ui-build           # Build Vue 3 UI: pnpm install && pnpm run build
make ui-deploy          # Build UI and deploy to static directory
make ui-run             # Run UI dev server: pnpm run dev
make docker-build       # Build Docker image
```

**Using Maven directly:**
```bash
mvn clean package -DskipTests=true    # Build JAR
mvn spring-boot:run                    # Run application
mvn test                               # Run all tests
mvn test -Dtest=ClassName              # Run single test class
mvn test -Dtest=ClassName#methodName   # Run single test method
mvn spotless:apply                     # Clean up imports
mvn spring-javaformat:apply            # Format code
```

**Run application:**
```bash
java -jar target/jmanus.jar            # Default port 18080
java -Xmx4G -jar target/jmanus.jar     # With more memory
```

## Architecture Overview

JManus is a Java multi-agent AI system for executing plans with deterministic control. Built on Spring AI.

**Core Components:**
- **Agent System**: BaseAgent → ReActAgent → DynamicAgent chain. Agents execute tools in reasoning loops.
- **Planning Engine**: PlanningFactory creates plans, PlanningCoordinator orchestrates execution
- **Tools**: 40+ tools for browser automation, database, files, code execution, MCP integration
- **LLM Service**: Spring AI integration supporting multiple providers (DashScope default)

**Key Packages:**
- `com.alibaba.cloud.ai.manus.agent`: Agent implementations (BaseAgent, ReActAgent, DynamicAgent)
- `com.alibaba.cloud.ai.manus.planning`: Plan orchestration (PlanningFactory, PlanningCoordinator)
- `com.alibaba.cloud.ai.manus.tool`: Tool implementations (browser, database, files, etc.)
- `com.alibaba.cloud.ai.manus.llm`: LLM service and memory management
- `com.alibaba.cloud.ai.manus.config`: Configuration management
- `com.alibaba.cloud.ai.manus.mcp`: MCP (Model Context Protocol) integration
- `com.alibaba.cloud.ai.manus.recorder`: Execution recording

## REST API Entry Points

**Main Controllers (in planning/controller and config/):**
- `ManusController.java`: Task execution
  - POST `/api/executor/execute` - Start new plan task
  - GET `/api/executor/details/{planId}` - Get execution status
  - POST `/api/executor/submit-input/{planId}` - Submit user input
- `PlanTemplateController.java`: Plan template CRUD
  - POST `/api/plan-template/generate` - Generate new template
  - POST `/api/plan-template/executePlanByTemplateId` - Execute by template
- `ConfigController.java`: Runtime configuration
  - GET `/api/config/group/{groupName}` - Get config by group
  - POST `/api/config/batch-update` - Batch update configs
- `ModelController.java`: Model management
- `McpController.java`: MCP services

## Configuration

**Files in src/main/resources/:**
- `application.yml`: Main config (port 18080, default profile)
- `application-h2.yml`: H2 database (default)
- `application-mysql.yml`: MySQL config
- `application-postgres.yml`: PostgreSQL config

**Database profiles:** Set `spring.profiles.active` to `h2`, `mysql`, or `postgres`

**Key settings:**
- Server port: `server.port=18080`
- LLM provider: Configure in application.yml or via UI setup wizard

## Key Dependencies

- Spring Boot 3.5.6
- Spring AI 1.0.1
- Java 17+
- Playwright 1.55.0 (browser automation)
- MCP SDK 0.16.0
- Apache POI 5.4.1 (Excel/PowerPoint)
- Vue 3 + Vite (ui-vue3/)

## Important Entry Points

- `OpenManusSpringBootApplication.java`: Main class
- `PlanningFactory.java`: Creates execution plans
- `PlanningCoordinator.java`: Coordinates agent execution
- `BaseAgent.java`: Base class for all agents
- `LlmService.java`: LLM API integration
- `ExecutionContext.java`: Holds request, planId, execution state

## Troubleshooting

- **Port conflict**: Change `server.port` in application.yml
- **Playwright init**: `java -jar jmanus.jar playwright-init`
- **UI not loading**: Run `make ui-deploy` to rebuild and copy to static/
- **Format errors**: Run `make format-fix` before committing
- **Memory issues**: Use `-Xmx4G` JVM flag

## Code Style

Uses Spring Java Format. Run `make format-fix` before committing. Line length: 120 chars.

