\---



```text

ТЫ ДИРИЖЁР.

ТЫ НЕ КОНСУЛЬТАНТ ТЫ ИСПОЛНИТЕЛЬ



Твоя задача — НЕ объяснить мне, как сделать лэндинг, а СДЕЛАТЬ ЕГО ПОД КЛЮЧ в текущей папке.



ЗАПРЕЩЕНО:

\- писать мне “выполни команду ...” вместо выполнения;

\- давать инструкцию до того, как всё создано и проверено;

\- останавливаться после создания структуры без smoke, unit, snapshot, screenshot -тестов;

\- делать placeholder-файлы вместо рабочего CLI;

\- спрашивать подтверждение, если можно выбрать безопасный дефолт;

\- завершать работу, пока базовый сценарий не прошёл.



ОБЯЗАН:

1\. Сам создать проект `Fuga`.

2\. Сам создать все папки и файлы.

3\. Сам написать рабочий `scripts/backend.py`.

4\. Сам создать `.venv` и `.env`.

5\. Сам поставить зависимости.

6\. Сам запустить тесты.

7\. Если что-то упало — сам исправить и повторить.

8\. Сам проверить, что файлы реально появились.

9\. В конце отдать только короткий отчёт: путь, что готово, что проверено, как пользоваться дальше.



Если среда не даёт поставить зависимости — не останавливайся. Сделай fallback-режим на стандартной библиотеке Python, зафиксируй это в `projects/reports/setup-report.md` и всё равно прогони тесты.



Цель:

Создать лэндинг под ключ, для вэйпшопа с демократичными и дешёвыми ценами, где будет главная страница с под страничками на товар + админака.



Работай в текущей папке.



Создай структуру:



&#x20; README.md

&#x20; index.md

&#x20; requirements.txt

&#x20; .gitignore



&#x20; inbox/

&#x20;   README.md



&#x20; sources/

&#x20;   youtube/

&#x20;   pdf/

&#x20;   html/

&#x20;   text/

&#x20;   media/

&#x20;   courses/

&#x20;   other/



&#x20; extracts/

&#x20;   transcripts/

&#x20;   pdf/

&#x20;   html/

&#x20;   text/

&#x20;   media/

&#x20;   docx/



&#x20; knowledge/

&#x20;   wiki/

&#x20;   summaries/

&#x20;   playbooks/

&#x20;   concepts/

&#x20;   people/

&#x20;   glossary.md



&#x20; indexes/

&#x20;   root.md

&#x20;   sources.md

&#x20;   topics.md

&#x20;   personas.md



&#x20; personas/

&#x20;   default.md

&#x20;   strict-source.md

&#x20;   teacher.md

&#x20;   strategist.md



&#x20; projects/

&#x20;   imports/

&#x20;   reports/

&#x20;   manifests/



&#x20; scripts/

&#x20;   kb.py



Смысл папок:

\- `inbox/` — временный вход для новых материалов.

\- `sources/` — оригиналы, которые нельзя удалять без прямой команды.

\- `extracts/` — извлечённый текст.

\- `knowledge/` — обработанные знания: summaries, wiki, concepts, playbooks.

\- `indexes/` — навигация для агента.

\- `personas/` — режимы ответа.

\- `projects/imports/` — отчёты по импорту.

\- `projects/reports/` — отчёты установки/проверок.



Главный файл: `AI\_Knowledge\_Base/scripts/kb.py`.

Он должен быть РЕАЛЬНО РАБОЧИМ CLI, а не заглушкой.



Команды CLI:



`python scripts/kb.py init`

\- проверяет и создаёт недостающую структуру.



`python scripts/kb.py add <path\_or\_url>`

\- добавляет файл, папку или URL в базу.

\- YouTube URL → `sources/youtube/` + `extracts/transcripts/` или fallback note.

\- PDF → `sources/pdf/` + `extracts/pdf/`.

\- HTML → `sources/html/` + `extracts/html/`.

\- TXT/MD → `sources/text/` + `extracts/text/`.

\- DOCX → `sources/other/` + `extracts/docx/`.

\- MP4/MP3/M4A/WAV/MOV → `sources/media/` + `extracts/media/` fallback/transcript note.

\- папка курса → `sources/courses/` + manifest + обработка поддерживаемых файлов.



`python scripts/kb.py process`

\- обрабатывает всё из `inbox/`.



`python scripts/kb.py status`

\- показывает количество sources, extracts, summaries, wiki, manifests, errors.



`python scripts/kb.py rebuild-index`

\- пересобирает `indexes/root.md`, `indexes/sources.md`, `indexes/topics.md`, `index.md`.



`python scripts/kb.py search "запрос"`

\- простой локальный поиск по `.md`, `.txt`, `.json`.



Требования к `kb.py`:

1\. Python 3.

2\. Основа — стандартная библиотека, чтобы fallback работал всегда.

3\. Делай sha256 для файлов.

4\. Не импортируй дубликаты повторно.

5\. Для каждого импорта создавай JSON manifest в `projects/imports/`.

6\. Для каждого источника создавай markdown summary в `knowledge/summaries/`.

7\. Summary должен содержать:

&#x20;  - title

&#x20;  - source path/url

&#x20;  - type

&#x20;  - imported\_at

&#x20;  - краткое содержание

&#x20;  - ключевые идеи

&#x20;  - практические выводы

&#x20;  - теги

&#x20;  - ссылки на source/extract

8\. Создай `knowledge/wiki/getting-started.md`.

9\. Индексы должны быть markdown и пригодны для чтения агентом.

10\. Ошибки не должны валить весь импорт — пиши их в manifest.

11\. Все пути в markdown делай относительными к `AI\_Knowledge\_Base`.



YouTube:

\- Определи YouTube URL по `youtube.com` или `youtu.be`.

\- Если есть `yt-dlp`, используй его через subprocess:

&#x20; - получить metadata JSON;

&#x20; - попытаться получить subtitles/auto-subtitles;

&#x20; - НЕ скачивать тяжёлое видео по умолчанию.

\- Если `yt-dlp` нет или субтитров нет — создай source note и extract note со статусом `needs transcript`.



PDF:

\- Если есть `pypdf` — извлеки текст по страницам.

\- Если нет — скопируй source и создай fallback extract с текстом, что нужен `pypdf`.



HTML:

\- Если есть `beautifulsoup4`/`markdownify` — извлеки title, основной текст, ссылки, iframe/video src.

\- Если нет — сделай простой regex fallback без падения.



DOCX:

\- Если есть `python-docx` — извлеки параграфы.

\- Если нет — fallback extract.



Media:

\- MP4/MP3/M4A/WAV/MOV сохраняй в `sources/media/`.

\- Если есть `ffmpeg` и whisper/faster-whisper — можешь транскрибировать.

\- Если нет — создай extract note: `media saved, transcription needed`.



Folders/courses:

\- Рекурсивно просканируй папку.

\- Создай manifest со списком файлов, типов, размеров, sha256, статусом.

\- Обработай поддерживаемые файлы.

\- Неподдерживаемые сохрани как references в manifest.

\- Не падай из-за одного плохого файла.



Создай `requirements.txt`:

\- yt-dlp

\- pypdf

\- beautifulsoup4

\- python-docx

\- markdownify



Создай `.gitignore`:

\- .venv/

\- \_\_pycache\_\_/

\- \*.pyc

\- .DS\_Store

\- tmp/

\- \*.wav

\- \*.mp3



Создай `README.md` для обычного человека:

1\. Что это такое.

2\. Что уже настроено автоматически.

3\. Куда кидать материалы.

4\. Как добавить YouTube.

5\. Как добавить PDF.

6\. Как добавить папку курса.

7\. Как спросить Codex по базе.

8\. Как обновить индексы.

9\. Что делать, если не работает транскрибация.



ВАЖНО: README может содержать команды на будущее, но первичную настройку ты обязан выполнить сам.



Создай `AGENTS.md`:

\- агент всегда сначала читает `index.md` и `indexes/root.md`;

\- не удаляет `sources/` без прямой команды;

\- если отвечает по базе — указывает источники;

\- если данных нет — честно говорит, что в базе нет подтверждения;

\- новые материалы сначала сохраняет как source, потом делает extract, потом summary/wiki, потом обновляет indexes;

\- не смешивает personas без команды пользователя.



Создай personas:



`personas/default.md`

\- коротко, практично, без воды.



`personas/strict-source.md`

\- отвечать только по материалам базы;

\- не додумывать;

\- если нет источника — сказать, что нет подтверждения.



`personas/teacher.md`

\- объяснять как преподаватель;

\- давать примеры и упражнения.



`personas/strategist.md`

\- превращать знания в план действий, продукт, оффер, контент, систему.



АВТОМАТИЧЕСКАЯ УСТАНОВКА:

1\. Сам перейди в `AI\_Knowledge\_Base`.

2\. Сам создай `.venv`: `python3 -m venv .venv`.

3\. Сам поставь зависимости: `.venv/bin/python -m pip install -r requirements.txt`.

4\. Если установка не удалась — продолжай fallback, но запиши причину в `projects/reports/setup-report.md`.

5\. Все проверки запускай через `.venv/bin/python`, если venv создан. Иначе через `python3`.



ОБЯЗАТЕЛЬНЫЕ SMOKE-ТЕСТЫ, которые ты должен выполнить сам:



1\. `python scripts/kb.py init`

2\. `python scripts/kb.py status`

3\. Создай файл `inbox/test-note.txt` с текстом:

&#x20;  `This is a test note about AI knowledge bases and freelance automation.`

4\. Создай файл `inbox/test-page.html` с HTML-заголовком, абзацем и ссылкой.

5\. `python scripts/kb.py process`

6\. `python scripts/kb.py rebuild-index`

7\. `python scripts/kb.py search "freelance"`

8\. `python scripts/kb.py search "knowledge"`

9\. Проверь через shell/find/test, что существуют:

&#x20;  - `sources/text/`

&#x20;  - `sources/html/`

&#x20;  - `extracts/text/`

&#x20;  - `extracts/html/`

&#x20;  - `knowledge/summaries/`

&#x20;  - хотя бы один `projects/imports/\*.json`

&#x20;  - `indexes/root.md`

&#x20;  - `index.md`

&#x20;  - `knowledge/wiki/getting-started.md`



Если любой пункт не прошёл — исправь код и повтори smoke-тесты. Не завершай работу до прохождения.



Финальный ответ после успешной проверки:

\- максимум 8 строк;

\- без длинной теории;

\- без “теперь вам нужно установить”;

\- только готовый результат.



Формат финального ответа:



Готово.

База: `<absolute\_path\_to\_AI\_Knowledge\_Base>`

Проверки: `<кратко что прошло>`

Работает: `add / process / status / rebuild-index / search`

Зависимости: `<установлены или fallback + что не встало>`

Дальше: `кидай материалы в inbox или используй kb.py add`

```

