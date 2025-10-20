# Claude New Project Initialization Guide

When starting a NEW project (not analyzing existing code), follow this requirements-first approach:

---

## Step 1: Define Requirements (REQUIRED FIRST)

Before we can set up the project structure, we need to understand what we're building. Let's work together to create a comprehensive requirements document.

### Option A: Full Requirements Definition
```
I want to build [describe your project idea]. Let's work through the requirements systematically:
- What problem does this solve?
- Who are the users?
- What are the core features?
- Any technical constraints or preferences?
- External services needed?
- Performance/security requirements?
```

### Option B: Transform Existing Documentation
```
I have a design document/specification for my project. Here it is:
[paste your existing documentation]

Please help me transform this into a structured requirements.md following best practices.
```

### Option C: Quick Start with Refinement
```
I want to build a [type of application] that [core purpose].
Key features should include:
- [feature 1]
- [feature 2]
- [feature 3]

Help me expand this into proper requirements.
```

---

## Step 2: Initialize Project Memory (AFTER Requirements)

Once your requirements.md is complete and saved, run this command to initialize the full project structure:

```
/init-project-memory
```

This command will:
- Analyze your requirements
- Design appropriate architecture
- Create a phased roadmap
- Set up all documentation
- Prepare the project constitution (claude.md)

---

## Step 3: Start Building

After initialization is complete:
1. Review the generated architecture.md and roadmap.md
2. Start with the first item in the roadmap
3. Follow the established patterns and guidelines
4. Update documentation as you progress

---

## Important Notes

1. **Requirements come FIRST** - They are the single source of truth
2. **Don't skip requirements** - Even for "simple" projects, proper requirements prevent scope creep
3. **Be specific** - The more detailed your requirements, the better the generated architecture and roadmap
4. **Iterate** - Requirements can evolve, but changes should be deliberate and documented
5. **Follow the process** - This approach is based on production project best practices

## Why Requirements First?

- **Clear Scope**: Prevents feature creep and keeps development focused
- **Better Architecture**: Technology choices match actual needs, not assumptions  
- **Realistic Roadmap**: Tasks are based on real requirements, not generic templates
- **Faster Development**: Less refactoring when you know what you're building
- **Proper Documentation**: All docs trace back to actual project needs

## Common Mistakes to Avoid

1. ❌ Starting to code without requirements
2. ❌ Creating architecture before understanding needs
3. ❌ Generic requirements that could apply to any project
4. ❌ Skipping non-functional requirements (performance, security)
5. ❌ Not specifying external integrations upfront

## Next Steps

After your project is initialized:
- Always update requirements.md BEFORE adding new features
- Keep roadmap.md synchronized with requirements
- Update changelog.md after each work session
- Use feature flows for complex implementations
- Maintain the ~500 line changelog with progressive condensation

---

*This approach ensures your AI assistant has full context and can provide meaningful help throughout your project's lifecycle.*
