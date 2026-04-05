# /agent Skill

v1.0.0 | Autonomous Agent Control Center

## Usage

```
/agent status      - Show agent status
/agent goals       - List goals
/agent goals --add "your goal"  - Add a goal
/agent tasks       - List tasks
/agent schedule    - List scheduled tasks
/agent learnings    - List learnings
/agent events      - View recent events
/agent start       - Start the daemon
/agent stop        - Stop the daemon
/agent restart     - Restart the daemon
/agent logs        - Tail daemon logs
```

## Features

- **Network-aware**: Runs only when internet is available
- **Goal tracking**: SQLite-backed goal/task management
- **Scheduled tasks**: Daily standup, sync, cleanup
- **File change detection**: Watches ~/Developer and ~/.claude/projects
- **Learning capture**: Store patterns and outcomes
