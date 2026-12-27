# claude-scheduled-task-checks

Small, free checks for noticing when a scheduled job (a Claude Code scheduled task, a routine, a cron job) **reported success but didn't do the work**, or stopped running.

A run's status tells you how the session ended, not whether the work happened. These files check from the outside instead.

| File | What it is |
|---|---|
| [`check_output.sh`](check_output.sh) | Bash script: checks that a job's output file exists, is recent, and ends with `DONE` or `NOTHING TO DO` |
| [`checklist/stopped-scheduled-tasks-checklist.md`](checklist/stopped-scheduled-tasks-checklist.md) | 6 weekly + 13 monthly checks for finding stopped or skipped scheduled tasks, with a next step for each |

## check_output.sh

### 1. Make the job say what it did

End your scheduled prompt (or script) with an instruction like:

> When you're finished, make the last line of the output file exactly one of: `DONE`, `NOTHING TO DO`, or `BLOCKED BY <what and where>`.

### 2. Run the check

```bash
curl -fsSLO https://raw.githubusercontent.com/neuralalpha-ai/claude-scheduled-task-checks/main/check_output.sh
chmod +x check_output.sh
./check_output.sh /absolute/path/reports/daily.md 60
```

Arguments: `FILE MAX_AGE_MIN [MIN_BYTES]` (`MIN_BYTES` defaults to 20 and applies only to `DONE`).

| Output | Exit code | Meaning |
|---|---|---|
| `OK: ... (DONE, ...)` / `OK: ... (NOTHING TO DO, ...)` | 0 | The file is there, recent, and ends with an end line |
| `MISSING: ...`, `NOT A FILE: ...`, `UNREADABLE: ...` | 1 | No usable output file |
| `STALE: ...`, `FUTURE TIMESTAMP: ...` | 1 | The file is older than `MAX_AGE_MIN` minutes, or its time is more than a minute in the future (check the clock) |
| `TOO SMALL: ...` | 1 | Says `DONE` but is smaller than `MIN_BYTES` |
| `BLOCKED: ...` | 1 | The job ended with `BLOCKED BY ...` and is telling you what it needs |
| `NO END LINE: ...` | 1 | The last line isn't an end line (for example, the run stopped at a question) |
| `usage: ...` (on stderr) | 2 | Bad arguments |

### 3. Schedule it after the job

```bash
30 7 * * * /absolute/path/check_output.sh /absolute/path/reports/daily.md 60 >/dev/null || echo "daily report needs a look"
```

Set `MAX_AGE_MIN` from the time the job finishes writing to the time of the check, plus some slack.

### Tested on

Linux (GNU bash 5.2, GNU coreutils 9.4), with the cases listed in [the write-up](#background). The `stat -f %m` fallback for macOS/BSD is **not tested**.

### Limits

- The end line is written by the run you're checking. It shows the run reached the end, not that the content is right.
- The checker is another scheduled job that can stop. Watch it like everything else.

## Checklist

[`checklist/stopped-scheduled-tasks-checklist.md`](checklist/stopped-scheduled-tasks-checklist.md) is the 19-item checklist as plain Markdown you can copy and edit.

## Newsletter

New checks like these go out in a free newsletter, about one practical post a week: https://neuralalphaai.substack.com/?utm_source=github&utm_medium=readme

## Background

Why "Succeeded" isn't "done", with the issue reports and the test cases: https://neuralalphaai.substack.com/p/claude-code-scheduled-task-says-succeeded

## More

If you'd rather have scheduled jobs watched for missed runs automatically, there's a paid Python kit that reads your cron schedules and heartbeats: [Claude Runtime Monitoring Kit](https://neuralalpha.gumroad.com/l/claude-runtime-monitoring-kit?utm_source=github&utm_medium=readme&utm_campaign=global-en). Nothing in this repository needs it.

## License and notes

- MIT for all files, including the checklist (see [LICENSE](LICENSE)).
- Written with help from AI (Claude) and checked by the author.
- Not affiliated with or endorsed by Anthropic.
