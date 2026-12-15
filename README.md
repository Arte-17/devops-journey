# DevOps Journey

My name is Abdulrahman Arte. I have a background in IT, and this repo documents my journey into becoming a DevOps engineer: notes, scripts, and the mistakes I made along the way.

## Where I'm at
| Module | Status | Where to look |
|---|---|---|
| Linux | ✅ Done | [`linux/`](linux) |
| Bash | ✅ Done | [`bash/`](bash) |
| Git & GitHub | ✅ Done | [`git/`](git) |
| Networking | ✅ Done | |
| Docker | 🔨 In progress | [docker-learning](https://github.com/Arte-17/docker-learning) |
| AWS | Next | |
| Terraform, CI/CD, ECS project, Kubernetes | Later | |

## Start here
- **[visitor-counter](https://github.com/Arte-17/docker-learning/tree/main/visitor-counter)**: a website and Redis running together with Docker Compose, with storage that survives when the containers are replaced.
- **[`logreport.sh`](bash/logreport.sh)**: my Bash capstone, a report on any log file.
- **[Troubleshooting scenarios](linux/scenarios.md)**: 5 server problems and how I'd work through each one.

## Scripts I'm most proud of
- **`logreport.sh`**: my Bash capstone. Give it any log file and it builds a report: checks the file exists, counts the requests, shows the top 3 IPs hitting the server, and stamps who ran it and when. I save the report with `>` and fingerprint it with `sha256sum`, so it can be attached to a ticket and nobody can quietly edit it.
- **`topip.sh`**: ranks the IPs in a log file by number of requests. It started as a pipeline I kept typing by hand (`cut | sort | uniq -c | sort -nr`). Now it's one command that works on any log, checks the file exists first, and exits with an error code if it doesn't.
- **`alllogs.sh`**: loops through every log in a folder and runs `topip.sh` on each one, skipping the noisy one. This was the moment scripting clicked for me: one script handing work to another.
- **`checklist.sh`**: reads a list of filenames from a text file and checks each one is really there. A function and a `while read` loop working together.
- **`age.sh`**: asks for your age, checks it's actually a number before doing anything with it, and handles silly answers (I added a "ghost" check for anything over 150).

## What I've Learned So Far (and what I've found difficult)
- **Permissions took me a while.** Reading `rwxr-x---` made no sense at first, but working out owner / group / others one section at a time made it click.
- **Troubleshooting is a method, not a memory test.** Look, work out the question, pick the tool, fix, verify. The verify step has caught my own mistakes more than once.
- **Most of my errors are small things.** A missing space, a missing dash, forgetting `sudo`, or using `>` when I meant `>>`. When something fails, I check the basics first and read the error message properly.
- **Bash only made sense once I stopped copying.** Parameters (`$1`) confused me until I thought of a script as a form with blanks that get filled in when you run it. Functions clicked when I thought of them as speed dial: save it once, then press it whenever you need it.
- **I test my own scripts at the edges.** 49 and 50, 0 and 1, a decimal, a word instead of a number. That's where the bugs hide.
- **Knowing the pieces isn't the same as knowing which one to use.** The hardest part of scripting for me is reading a task in plain English and picking the right tool: "every line in a file" means a `while read` loop, "the same check on lots of things" means a function.

## Next Steps
Finish Docker, then move on to AWS.
