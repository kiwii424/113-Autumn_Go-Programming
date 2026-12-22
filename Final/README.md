# LiveBuddy

A LINE chatbot in Go (one file, `LiveBuddy.go`), built as the final project of NYCU Go Programming (Fall 2024) by a group of four students. It answers weather, exchange-rate, news and translation queries, keeps a per-user task list with reminder pushes, and pushes the Hsinchu weather to every known user once an hour.

**Message flow:** LINE posts each message to `/callback`; the handler matches the text and calls one external API; two goroutines push messages without a user request.

![LiveBuddy message flow](docs/livebuddy_flow.svg)

**Demo screenshots (from the group's slides):** left, `天氣` then `城市：新竹` returns the Hsinchu forecast; right, `任務：` adds a task with a reminder 1 hour before the deadline, and a task whose reminder time has already passed is rejected.

<p>
<img src="docs/demo_weather.png" alt="Weather query in LINE" width="430">
<img src="docs/demo_task.jpg" alt="Adding a task in LINE" width="430">
</p>

Task format: `任務：YYYY/MM/DD HH:MM <name> <N>小時前` (deadline, task name, remind N hours before).

## Run

```
cd Final && go run .
```

The server listens on :8080; set the LINE channel's webhook URL to `https://<your-host>/callback`. The bot reads keys from environment variables, or from a `.env` file in this folder (loaded with godotenv, ignored by git).

| Variable | Used for |
|---|---|
| `CHANNEL_SECRET` | LINE channel secret (webhook signature check) |
| `CHANNEL_ACCESS_TOKEN` | LINE channel access token (reply and push) |
| `API_WEATHER` | OpenWeatherMap key |
| `API_RATE` | ExchangeRate-API key |
| `API_NEWS` | NewsAPI key |
| `TRANSLATE_KEY` | Microsoft Translator key |
| `TRANSLATE_REGION` | Microsoft Translator resource region |

## Authorship

Group 7: 黃淯琪, 林芷卉, 廖鉑涵, 賴柏諺. The code in this folder is the group's submission.

## Course info

Go程式設計 (Go Programming), NYCU, 113-1 (Fall 2024), instructor 黃世昆. Back to the [course overview](../README.md).
