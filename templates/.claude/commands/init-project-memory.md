# Initialize Project Memory

Initialize the complete AI agent memory system for a new project based on established requirements.

## Prerequisites

**IMPORTANT**: Before running this command, you MUST have:
1. A completed `memory/requirements.md` file with your project's functional and non-functional requirements
2. Project name and basic configuration in place

This command will NOT work if requirements are not defined first!

## What This Command Does

Based on your requirements, this command will:
1. Analyze the requirements to understand project scope
2. Generate a comprehensive `architecture.md` with technology recommendations
3. Create a prioritized `roadmap.md` breaking down implementation phases
4. Initialize `changelog.md` with project start entry
5. Set up `feature-flows.md` index for future documentation
6. Create `project_index.json` for tracking implementation state
7. Generate a customized `claude.md` file with project-specific guidelines

## Usage

```
/init-project-memory
```

## Process

1. **Requirements Analysis**: I'll read your requirements.md to understand:
   - Core functionality needed
   - Technical constraints
   - Performance requirements
   - Security needs
   - External integrations

2. **Architecture Design**: Based on requirements, I'll recommend:
   - Technology stack (frontend, backend, database)
   - System architecture pattern
   - API design approach
   - Security architecture
   - Development environment setup

3. **Roadmap Creation**: I'll break down implementation into phases:
   - Phase 1: Foundation (auth, database, core structure)
   - Phase 2: Core Features (from requirements)
   - Phase 3: Enhancements
   - Each phase with specific, actionable tasks

4. **Documentation Setup**: Initialize all tracking documents:
   - Changelog with project start
   - Feature flows index
   - Project state tracker

## Example Workflow

1. First, work with me to define requirements:
   ```
   "Let's define the requirements for my SaaS application that helps teams track project progress"
   ```

2. Once requirements.md is complete, run:
   ```
   /init-project-memory
   ```

3. I'll analyze requirements and create the complete memory system

4. Start implementing from the roadmap:
   ```
   "Let's start with the first item in the roadmap"
   ```

## Important Notes

- Requirements are the SINGLE SOURCE OF TRUTH
- All other documents derive from requirements
- Architecture reflects what will be built, not what exists
- Roadmap items must trace back to requirements
- This is a one-time initialization - use update commands after

## Error Cases

If you try to run this without requirements:
- I'll explain that requirements must be defined first
- I'll offer to help you create requirements.md
- Once requirements are ready, you can run the command again
