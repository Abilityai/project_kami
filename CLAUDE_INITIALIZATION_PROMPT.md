# Claude Project Initialization Prompt

Copy and paste this prompt into Claude after starting it in your project directory:

---

## Initialize AI Agent Memory for This Project

I need you to analyze this project and set up a comprehensive AI agent memory system. Please perform the following tasks:

### 1. Project Analysis
First, analyze the project structure:
- Detect the project type, programming languages, and frameworks
- Map the directory structure and identify key components
- Analyze dependencies and external integrations
- Understand the testing structure
- Identify API endpoints and database schema if applicable

### 2. Create Memory Structure
Create the following directory and files if they don't exist:
```
memory/
├── architecture.md      # System architecture and technical details
├── requirements.md      # Business/functional requirements (inferred from code)
├── roadmap.md          # Development tasks and priorities
├── changelog.md        # Initialize with current date
├── feature-flows.md    # Index of feature documentation
├── project_index.json  # Machine-readable project state
└── feature-flows/      # Directory for detailed feature docs
```

### 3. Generate Documentation
Based on your analysis, populate each file:

**architecture.md**: Document the technology stack, system design, API endpoints, database schema, external integrations, and development setup.

**requirements.md**: Infer the business requirements from the codebase. Document core features, user stories, and success metrics.

**roadmap.md**: Identify incomplete features, TODOs in code, and potential improvements. Organize into phases.

**changelog.md**: Start with today's date and note "Project AI agent memory initialized"

**project_index.json**: Create a structured summary of the project state

### 4. Create claude.md
Generate a `claude.md` file in the project root that serves as the AI agent constitution. Include:
- Project overview
- Technology stack details  
- Development workflow
- Coding standards observed in the project
- Rules for maintaining the memory system
- Common commands specific to this project

### 5. Identify Key Features
For the main user-facing features you identify:
- Create initial entries in `feature-flows.md`
- Note which features would benefit from detailed flow documentation
- Suggest the order for analyzing feature flows

### 6. Summary Report
After completing the analysis, provide:
- Project type and complexity assessment
- Key technologies and patterns found
- Suggested next steps for development
- Any potential issues or technical debt observed
- Recommendations for project organization

Please proceed with the analysis and create all necessary files. Use the actual project structure and code to inform your documentation, not generic templates.

---

*Note: This prompt assumes Claude is running in a container with full file system access. Adjust if running in a different environment.*
