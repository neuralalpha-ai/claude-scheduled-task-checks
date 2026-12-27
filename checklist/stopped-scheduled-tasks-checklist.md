# Checklist for Finding Stopped Scheduled Tasks (6 weekly items, 13 monthly items)

A checklist for people who run their own recurring jobs with Claude scheduled tasks, Claude Code, GitHub Actions, and similar tools. For any item that looks wrong, do just the one "next step" listed in the table. Screen names can change when a service updates, so locations are described as "… or similar."

Time estimates (if nothing is wrong): initial inventory about 15 minutes (once only) / weekly about 10 minutes for 5 tasks / monthly 20–30 minutes. If something is wrong, it will take longer.

## 0. Do once at the start: list your scheduled tasks

Some items apply only to some of your tasks. Listing them first lets you skip the tasks an item doesn't apply to. Writing down where each task's run history lives means you can open it without searching during the weekly check.

| ID | Task name | Where it runs (cloud / your computer / GitHub, etc.) | Frequency | Notifications | API keys and services it uses | Where to see run history (URL, etc.) |
|---|---|---|---|---|---|---|
| A | | | | | | |
| B | | | | | | |
| C | | | | | | |
| D | | | | | | |
| E | | | | | | |

## 1. Six items to check every week

Mark each task in columns A–E. OK = ✓; something wrong = × (write the item number and task in the "Check log" below); does not apply = –.

| Item | Where to look | Next step if something is wrong | A | B | C | D | E |
|---|---|---|---|---|---|---|---|
| 1. Last run time | The scheduled task list or run history, the modified time of output files, or similar | If the gap is twice the scheduled interval or more, run it once manually and check the result (if it can't be run manually, check after the next scheduled time) | ☐ | ☐ | ☐ | ☐ | ☐ |
| 2. Next scheduled run (recurring tasks) | The "Next run" column in the task list or similar (if there is none, the time in the settings; read GitHub Actions cron in your local time — see item 10 for how) | If it's blank or in the past, check whether the task was disabled or ended, and turn it back on. A one-time task that has already run is normal with a blank | ☐ | ☐ | ☐ | ☐ | ☐ |
| 3. Repeated failures | The last 3 or so runs in the history, and the error messages | If the same failure happens twice in a row, read the error. If it mentions "authentication," "sign-in," or "permission," fix the sign-in or API key. If it's an error type you haven't seen before, suspect a change on the provider's side and check their official announcements | ☐ | ☐ | ☐ | ☐ | ☐ |
| 4. Waiting for approval / notifications | The run status in the history ("Needs approval," "Waiting for confirmation," or similar) and notifications on your phone or email | If a run ended waiting for approval, run it once manually and approve it on the spot. If it stops every time, review the approval settings. If a task that should notify you hasn't, check notification permissions on both the task side and the app side. For tasks with no approval step (GitHub Actions, etc.), check notifications only | ☐ | ☐ | ☐ | ☐ | ☐ |
| 5. Ran, but the output is empty | The contents of the report or output files | If it says "success" but the output is empty, check whether the source it reads (folder, sheet, URL) has changed | ☐ | ☐ | ☐ | ☐ | ☐ |
| 6. Missed runs for tasks on your own computer | That task's run history: is there a record at each scheduled time? | If any runs are missing, check whether they were scheduled while the computer was asleep. If so, move the run time to when it's awake, or review the sleep settings. Whether missed runs catch up later depends on the system, so check each service's documentation | ☐ | ☐ | ☐ | ☐ | ☐ |

## 2. Thirteen items to check once a month

| Done | Item | Where to look | Next step if something is wrong |
|---|---|---|---|
| ☐ | 7. Device not switched over | The device name, or similar, in the settings of tasks that run on your computer | If it still points to an old device you replaced or renamed, switch it to your current device |
| ☐ | 8. Folder and connection permissions | The folders the task reads and writes, and the services it connects to | If a permission was removed, grant it again and run the task once manually to confirm |
| ☐ | 9. API key and token expiration | The admin pages of the services listed under "API keys and services it uses" in table 0 | If expiration is near, put a renewal date on your calendar. If expired, renew it and run the task once manually |
| ☐ | 10. Time zone offsets | Whether the time in the settings is UTC or your local time (GitHub Actions cron uses UTC by default) | If it doesn't run at the time you expected, set it again with the time zone specified. If the system doesn't let you specify one, add or subtract your offset from UTC when writing the time |
| ☐ | 11. Upcoming one-time tasks | One-time tasks in the list that haven't run yet | Reread the date, time, time zone, and prompt to confirm they're still correct |
| ☐ | 12. Completed one-time tasks | One-time tasks in the list that have finished | Check the result, then clean them up |
| ☐ | 13. "Not retrieved" vs. "0" in your records | Logs or spreadsheets the tasks write numbers into | Write "not retrieved" for values that couldn't be fetched, and don't mix them with 0. For columns that keep showing 0, check whether the data source has changed |
| ☐ | 14. Tasks you no longer need | Task names and prompts | If a task is still doing work you've stopped or finished, pause it first (delete it a week later) |
| ☐ | 15. Two tasks doing the same thing | The task list | If two overlap, pause one, watch for a week, then delete one |
| ☐ | 16. Paused tasks you forgot to resume | Paused tasks and the note from the day you paused them | If the reason for pausing is resolved, turn it back on. If not, leave a note with the reason it's paused |
| ☐ | 17. Outdated information in prompts | Dates, numbers, and file names in the prompt | Fix what's out of date, and write the date you fixed it at the end of the prompt |
| ☐ | 18. How each system stops tasks | The documentation for the system running the task (GitHub Actions, etc.) | Some systems have rules such as automatically disabling scheduled runs after a period with no updates. Check the rules for the systems you use once, and if one applies, put a check date on your calendar |
| ☐ | 19. Usage limits and billing | Each service's usage and billing pages | If you're close to a limit or a payment failed, check your plan and payment method |

## 3. Check log

When the log rows are full, add more rows (or copy this table again).

| Date | Weekly / Monthly | Items that were wrong (number and task) | Next step taken |
|---|---|---|---|
| | | | |
| | | | |
| | | | |
| | | | |

---

This checklist collects clues for noticing tasks that have stopped. It does not promise that your tasks will be fixed.

Created with AI (Claude) assistance and checked by the author.
