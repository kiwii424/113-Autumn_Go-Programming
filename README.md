# Go Programming, NYCU Fall 2024

Weekly labs, two bonus exercises and a final project (LiveBuddy, a LINE bot) for NYCU's Go Programming course. All 8 folders that ship Go tests pass `go test` (20 tests and 2 examples, Go 1.27.5).

Run every Go test: `./test.sh`

**Final project, LiveBuddy:** how a LINE message reaches the bot, which external API each command calls, and the two goroutines that push messages on their own.

![LiveBuddy message flow](Final/docs/livebuddy_flow.svg)

| Folder | Topic | What it implements | Check (`go test`, Go 1.27.5) |
|---|---|---|---|
| [lab0](lab0) | Setup | Hello World and the per-lab GitHub Actions workflow | no tests, builds |
| [lab1](lab1) | Functions | `Add`, `Sub`, `Mul`, `Div` on int64 behind a console calculator | 5/5 pass |
| [lab2](lab2) | Loops | `Sum(n)`: sum of 1..n skipping multiples of 7, returned as the full expression `1+2+...=total` | 2/2 pass |
| [lab3](lab3) | net/http | Calculator at `/<op>/<a>/<b>` on :8083 (add, sub, mul, div with remainder), `Error!` on bad input | 1/1 pass |
| [lab4](lab4) | html/template | Calculator at `?op=&num1=&num2=` on :8084, adds gcd and lcm, renders a result page or an error page | 1/1 pass |
| [lab5](lab5) | WebAssembly | `CheckPrime` written in Go, compiled to WebAssembly and called from the page (`math/big` `ProbablyPrime(0)`) | graded by the course `validate.py` (Selenium), not run here; wasm build ok |
| [lab6](lab6) | Gin REST API | Bookshelf API on `/bookshelf`: list, get, add, update, delete; IDs keep increasing after a delete; duplicate names return 409 | 1/1 pass |
| [lab7](lab7) | Goroutines, `sync.Mutex` | `door()` and `hand()` goroutines share a mutex so the door never closes on the hand in 50 rounds | 1/1 pass (about 30 s) |
| [lab8](lab8) | Web crawler (Colly) | Prints push comments (user, text, time) from one PTT post; `-max` limits the count (default 10), an unknown flag prints usage | graded by `validate.py`, not run here; builds |
| [lab9](lab9) | WebSocket, RxGo | Chat room: messages containing a listed swear word are dropped, listed names get their second character replaced by `*` | graded by `validate.py`, not run here; builds |
| [bonus1](bonus1) | UTF-8 | `reverse([]byte)`: reverses the characters of a UTF-8 byte slice in place | 1/1 pass |
| [bonus2](bonus2) | Bit-vector set | `IntSet` on `[]uint64`: `Len`, `Remove`, `Clear`, `Copy`, `AddAll`, intersection, difference, symmetric difference | 8/8 tests, 2/2 examples pass |
| [Final](Final) | LINE bot | LiveBuddy: weather, exchange rate, news, translation and task reminders ([README](Final/README.md)) | no tests, builds |

## What I wrote vs what was provided

Each lab started from the course template (lab handouts in `labN/*.pdf`). The course provided the lab test files, the `validate.py` scripts, the HTML pages, `lab5/server.go` and `wasm_exec.js`, and the chat-room server in `lab9/lab9.go` with its word lists. I wrote the parts each handout asks for, mostly the functions marked `TODO`: for example `Calculator()` in lab4, `wasm/main.go` in lab5 (the only file the handout allows changing), and `InitObservable()` with its helper functions in lab9. LiveBuddy is a group project of four students.

## Course info

- Course: Go程式設計 (Go Programming), 113-1 (Fall 2024)
- Instructor: 黃世昆
- Offered by: Information Technology Service Center
- Course code: 574003
- Permanent course No.: GEIT00001
- Credits: 3.00
