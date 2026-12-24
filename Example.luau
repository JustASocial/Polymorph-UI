--!optimize 2
local Polymorph = assert(
    loadstring(game:HttpGet("https://raw.githubusercontent.com/JustASocial/Polymorph-UI/main/Polymorph.luau"))
)()
local window
local function fastSave()
    local ok, err = window:Save()
    if window.quick then
        window.quick:Set(if ok then "Saved" else "Retry", true)
        window.m:Give(
            task.delay(1.6, function()
                if window.quick then window.quick:Set("Save", true) end
            end),
            "restoreSave"
        )
    end
    window:Notify({ Title = if ok then "Profile saved" else tostring(err), Snackbar = true })
end
window = Polymorph:CreateWindow({
    configuration = {
        fileName = "Workspace",
        customFolder = "Showcase",
        autoLoad = true,
        autoSave = true,
        autoFlags = false,
        FireCallbacks = false,
    },
    Translations = {
        ru = (function()
            return {
                ["Close Polymorph UI?"] = "Закрыть Polymorph UI?",
                ["This ends the UI session. Use minimize to keep it running in the background."] = "Работа интерфейса завершится. Чтобы оставить его в фоне, сверните окно.",
                ["Save your changes?"] = "Сохранить изменения?",
                ["Save the active profile before closing this window."] = "Сохраните активный профиль перед закрытием окна.",
                ["Could not save. Your changes are still open."] = "Не удалось сохранить. Изменения остались в окне.",
                ["Save & close"] = "Сохранить и выйти",
                ["Close UI"] = "Закрыть",
                ["Discard"] = "Не сохранять",
                ["Show widget"] = "Показывать виджет",
                ["Sidebar widget"] = "Виджет боковой панели",
                ["Display below the side tabs"] = "Под списком вкладок",
                ["Cursor trail"] = "След курсора",
                ["Shaders"] = "Освещение",
                ["Random accent"] = "Случайный цвет",
                ["Restore game lighting"] = "Вернуть освещение игры",
                ["Grading and effects"] = "Цвет и эффекты",
                ["Show current shortcut"] = "Показать сочетание клавиш",
                ["Unlock cursor while open"] = "Свободный курсор",
                ["Release the mouse in FPS games"] = "Освобождать мышь при открытии меню",
                ["Holiday particles"] = "Праздничные частицы",
                ["Animate the title bar"] = "Анимация в заголовке окна",
                ["Theme"] = "Тема",
                ["Animations"] = "Анимации",
                ["Library   /   Animations"] = "Библиотека   /   Анимации",
                ["Accent color"] = "Акцент",
                ["Active navigation item"] = "Активная вкладка",
                ["Active profile"] = "Активный профиль",
                ["Add"] = "Добавить",
                ["Add 25"] = "Прибавить 25",
                ["Add a tag"] = "Добавить тег",
                ["Add your own icons"] = "Свои иконки",
                ["Animate the scale control"] = "Анимация шкалы масштаба",
                ["Animation speed"] = "Скорость анимаций",
                ["Appearance"] = "Оформление",
                ["Applies to the default theme"] = "Только для основной темы",
                ["Available"] = "Доступно",
                ["Avatar headshot"] = "Лицо аватара",
                ["Background and text"] = "Фон и текст",
                ["Backgrounds"] = "Фоны",
                ["Brushes"] = "Кисти",
                ["Buttons and switches"] = "Кнопки и переключатели",
                ["Cancel"] = "Отмена",
                ["Card background"] = "Фон карточек",
                ["Changing a shortcut"] = "Как изменить сочетание",
                ["Check structure"] = "Проверить структуру",
                ["Checkbox"] = "Флажок",
                ["Choose color"] = "Выбрать цвет",
                ["Clear"] = "Очистить",
                ["Clear background"] = "Убрать фон",
                ["Click a key, then press the new combination. Escape cancels. Backspace clears the binding. Drag the minimized button to move it."] = "Нажмите на клавишу и введите сочетание. Esc отменяет ввод, Backspace удаляет привязку. Свёрнутую кнопку можно перетаскивать.",
                ["Click the key to change"] = "Нажмите, чтобы изменить",
                ["Close"] = "Закрыть",
                ["Color presets"] = "Палитры",
                ["Colors"] = "Цвета",
                ["Components"] = "Компоненты",
                ["Confirm"] = "Подтвердить",
                ["Confirm selection"] = "Применить выбор",
                ["Connect"] = "Подключить",
                ["Copy"] = "Копировать",
                ["Copy profile JSON"] = "Скопировать JSON профиля",
                ["Counters"] = "Счётчики",
                ["Create playlist"] = "Создать плейлист",
                ["Ctrl + K"] = "Ctrl + K",
                ["Cursor"] = "Курсор",
                ["Delete"] = "Удалить",
                ["Delete profile?"] = "Удалить профиль?",
                ["Done"] = "Готово",
                ["Drag the point"] = "Переместите точку",
                ["Drag to bend the curve"] = "Потяните за кривую",
                ["Drag to rotate"] = "Поверните градиент",
                ["Edit"] = "Изменить",
                ["Edit colors"] = "Изменить цвета",
                ["Edit keyboard shortcuts"] = "Настроить клавиши",
                ["Effects"] = "Эффекты",
                ["Elapsed time"] = "Прошло времени",
                ["Enter POLY"] = "Введите POLY",
                ["Enter a code such as ru, es, ja or zh-CN. Translate sends predefined English labels to Google. Text you enter stays out of the translation requests."] = "Введите код языка. Для перевода в Google отправляются только стандартные подписи.",
                ["Esc to cancel  ·  Backspace to clear"] = "Esc — отменить  ·  Backspace — очистить",
                ["Example.luau"] = "Example.luau",
                ["Exporting"] = "Экспорт",
                ["FPS"] = "FPS",
                ["Filter options below"] = "Фильтр вариантов",
                ["Find a page"] = "Найти вкладку",
                ["Follow the calendar"] = "Праздники по календарю",
                ["Font"] = "Шрифт",
                ["Frame counter"] = "Счётчик кадров",
                ["Frame rate"] = "Частота кадров",
                ["Full avatar"] = "Аватар в полный рост",
                ["Go back"] = "Назад",
                ["Go to Profiles to create one."] = "Создайте профиль на вкладке «Профили».",
                ["Got it"] = "Понятно",
                ["Help"] = "Помощь",
                ["Hide window"] = "Скрыть окно",
                ["Hold"] = "Удержание",
                ["Home"] = "Главная",
                ["Hover for a hint"] = "Наведите для подсказки",
                ["How saving works"] = "Как работает сохранение",
                ["Import JSON"] = "Импорт JSON",
                ["In game"] = "В игре",
                ["Independent selection"] = "Независимый выбор",
                ["Interface"] = "Интерфейс",
                ["Interface events"] = "События интерфейса",
                ["Keep fades and disable movement"] = "Оставить только затухание",
                ["Keyboard shortcuts"] = "Сочетания клавиш",
                ["Language"] = "Язык",
                ["Language code"] = "Код языка",
                ["Lavender"] = "Лаванда",
                ["Library"] = "Библиотека",
                ["Library   /   All controls"] = "Библиотека   /   Компоненты",
                ["Library   /   Interactive tools"] = "Библиотека   /   Инструменты",
                ["Library   /   Motion previews"] = "Библиотека   /   Анимации",
                ["Library   /   Music"] = "Библиотека   /   Музыка",
                ["Like"] = "Нравится",
                ["Liked"] = "Избранное",
                ["Load"] = "Загрузить",
                ["Loading..."] = "Загрузка...",
                ["Locked"] = "Недоступно",
                ["Log my changes"] = "Записывать изменения",
                ["Log the current labels"] = "Записать подписи",
                ["Main"] = "Основное",
                ["Masked field"] = "Скрытое поле",
                ["Measure profile size"] = "Узнать размер профиля",
                ["Mint"] = "Мята",
                ["Motion"] = "Анимации",
                ["Multiple choices"] = "Несколько вариантов",
                ["Music"] = "Музыка",
                ["Name"] = "Имя",
                ["Navigation"] = "Навигация",
                ["New"] = "Новый",
                ["New name"] = "Новое имя",
                ["New playlist"] = "Новый плейлист",
                ["Next"] = "Далее",
                ["No matches"] = "Ничего не найдено",
                ["No profiles"] = "Нет профилей",
                ["Note revisions"] = "История заметки",
                ["Notes"] = "Заметки",
                ["Notification hotkey"] = "Клавиша уведомления",
                ["Numeric input"] = "Числовой ввод",
                ["Only events from these controls"] = "Только события этих элементов",
                ["Open"] = "Открыть",
                ["Open page wheel"] = "Открыть меню вкладок",
                ["Open profiles"] = "Открыть профили",
                ["Open search"] = "Открыть поиск",
                ["Open settings"] = "Открыть настройки",
                ["Open window"] = "Открыть окно",
                ["Paste a profile from the clipboard"] = "Вставьте профиль из буфера обмена",
                ["Pause"] = "Пауза",
                ["Pause previews"] = "Приостановить",
                ["Peach"] = "Персик",
                ["Pick a page from the sidebar."] = "Выберите вкладку слева.",
                ["Pick from screen"] = "Взять цвет с экрана",
                ["Play"] = "Играть",
                ["Players in this session"] = "Игроки на сервере",
                ["Playlist"] = "Плейлист",
                ["Polymorph UI"] = "Polymorph UI",
                ["Portrait"] = "Портрет",
                ["Press  ·  Click the key to change"] = "Нажатие  ·  Выберите клавишу для изменения",
                ["Press keys..."] = "Нажмите...",
                ["Preview transition"] = "Посмотреть переход",
                ["Previous"] = "Назад",
                ["Primary"] = "Основной",
                ["Profile name"] = "Имя профиля",
                ["Profile saved"] = "Профиль сохранён",
                ["Profiles"] = "Профили",
                ["Quick Save"] = "Сохранить",
                ["Rating"] = "Оценка",
                ["Read JSON"] = "Прочитать JSON",
                ["Read only"] = "Только чтение",
                ["Record"] = "Записать",
                ["Recorded actions"] = "Записано действий",
                ["Redo"] = "Повторить",
                ["Reduce motion"] = "Уменьшить движение",
                ["Rename"] = "Переименовать",
                ["Reorder the checklist"] = "Порядок пунктов",
                ["Replay all"] = "Повторить всё",
                ["Reset"] = "Сбросить",
                ["Reset background"] = "Сбросить фон",
                ["Reset preferences"] = "Сбросить настройки",
                ["Restore English"] = "Вернуть английский",
                ["Restore default shortcuts"] = "Вернуть исходные сочетания",
                ["Restore saved"] = "Восстановить",
                ["Restore tags"] = "Вернуть теги",
                ["Retry"] = "Повторить",
                ["RightShift"] = "RightShift",
                ["Roblox video"] = "Видео Roblox",
                ["Save"] = "Сохранить",
                ["Save active profile"] = "Сохранить активный профиль",
                ["Save as"] = "Сохранить как",
                ["Saved profiles"] = "Сохранённые профили",
                ["Search"] = "Поиск",
                ["Search music"] = "Поиск музыки",
                ["Search tabs and settings"] = "Поиск вкладок и настроек",
                ["Search..."] = "Поиск...",
                ["Seasonal themes"] = "Праздничные темы",
                ["Select"] = "Выбор",
                ["Select a saved profile"] = "Выберите профиль",
                ["Select a section title to collapse its contents."] = "Нажмите на название раздела, чтобы свернуть его.",
                ["Select a value"] = "Выберите значение",
                ["Select..."] = "Выбрать...",
                ["Selection"] = "Выделение",
                ["Settings"] = "Настройки",
                ["Settings   /   Appearance"] = "Настройки   /   Оформление",
                ["Settings   /   Colors"] = "Настройки   /   Цвета",
                ["Settings   /   Motion"] = "Настройки   /   Анимации",
                ["Settings   /   Profiles"] = "Настройки   /   Профили",
                ["Settings   /   Workspace"] = "Настройки   /   Рабочая область",
                ["Shortcuts"] = "Клавиши",
                ["Show a notification after confirming."] = "Показать уведомление после подтверждения.",
                ["Show hints on hover"] = "При наведении курсора",
                ["Show loading skeleton"] = "Показать макет загрузки",
                ["Show notification"] = "Показать уведомление",
                ["Show or hide the window"] = "Показать или скрыть окно",
                ["Show performance in the sidebar"] = "Показывать FPS сбоку",
                ["Show session HUD"] = "Показать панель сеанса",
                ["Show snackbar"] = "Всплывающее сообщение",
                ["Sky"] = "Небо",
                ["Slider track"] = "Шкала",
                ["Status"] = "Статус",
                ["Subtract 25"] = "Вычесть 25",
                ["Surfaces"] = "Поверхности",
                ["Switch"] = "Переключатель",
                ["Switching tabs"] = "Смена вкладок",
                ["Tab group"] = "Группа вкладок",
                ["Ten-second timer"] = "Таймер на 10 секунд",
                ["Text and pointer"] = "Текст и указатель",
                ["Today"] = "Сегодня",
                ["Toggle"] = "Переключить",
                ["Tools"] = "Инструменты",
                ["Tooltips"] = "Подсказки",
                ["Transfer settings"] = "Перенос настроек",
                ["Transitions"] = "Переходы",
                ["Translate with Google"] = "Перевести через Google",
                ["Translation is optional"] = "Перевод по запросу",
                ["Type a label and press Enter"] = "Введите метку и нажмите Enter",
                ["Type sample text"] = "Введите текст",
                ["Undo"] = "Отменить",
                ["Unload"] = "Выгрузить",
                ["Using the library"] = "Работа с библиотекой",
                ["Verify"] = "Проверить",
                ["Volume"] = "Громкость",
                ["Slider response"] = "Отклик шкалы",
                ["Window"] = "Окно",
                ["Window background"] = "Фон окна",
                ["Window position"] = "Положение окна",
                ["Window scale"] = "Масштаб окна",
                ["Side"] = "Сбоку",
                ["Top"] = "Сверху",
                ["Left"] = "Слева",
                ["Center"] = "Центр",
                ["Right"] = "Справа",
                ["System"] = "Системный",
                ["Arrow"] = "Стрелка",
                ["Crosshair"] = "Прицел",
                ["Ring"] = "Кольцо",
                ["Default"] = "Основная",
                ["None"] = "Нет",
                ["NewYear"] = "Новый год",
                ["Christmas"] = "Рождество",
                ["Halloween"] = "Хэллоуин",
                ["Valentine"] = "День влюблённых",
                ["StPatrick"] = "День святого Патрика",
                ["EarthDay"] = "День Земли",
                ["Easter"] = "Пасха",
                ["SummerSolstice"] = "Летнее солнцестояние",
                ["Nothing playing"] = "Ничего не играет",
                ["Filter"] = "Фильтр",
                ["Filter saved tracks"] = "Фильтр треков",
                ["Search Roblox audio or paste a track link"] = "Ищите музыку Roblox или вставьте ссылку",
                ["Song, link or audio ID"] = "Название, ссылка или ID",
                ["Apply language"] = "Применить язык",
                ["English and Russian work offline. For other codes, Google receives only preset labels."] = "Английский и русский доступны офлайн. Для других языков Google получает только готовые подписи.",
            }
        end)(),
    },
    TranslationKeys = (function()
        -- English labels eligible for opt-in translation.
        return {
            "Accent color",
            "Active navigation item",
            "Active profile",
            "Add",
            "Add a tag",
            "Animate the title bar",
            "Animation speed",
            "Appearance",
            "Appearance   /   Entire window",
            "Applies to the default theme",
            "Apply ",
            "Apply language",
            "Avatar",
            "Avatar headshot",
            "Background",
            "Background and text",
            "Background intensity",
            "Background speed offset",
            "Backgrounds",
            "Browse icon packs",
            "Button hover",
            "Buttons and switches",
            "Cancel",
            "Card background",
            "Center window",
            "Changing a shortcut",
            "Check structure",
            "Choose widget",
            "Clear",
            "Clear notes",
            "Clear pinned tab",
            "Click a key, then press the new combination. Escape cancels. Backspace clears the binding. Drag the minimized button to move it.",
            "Click effect",
            "Click the key to change",
            "Close",
            "Color presets",
            "Colors",
            "Confirm",
            "Confirm selection",
            "Connect",
            "Content columns",
            "Controls   /   ",
            "Copy",
            "Copy notes",
            "Copy profile JSON",
            "Copy project URL",
            "Create playlist",
            "Ctrl + K",
            "Current layout",
            "Cursor",
            "Cursor trail",
            "Custom",
            "Default",
            "Default button style",
            "Delete",
            "Delete profile?",
            "Disable click effects",
            "Display below the side tabs",
            "Done",
            "Drag the point",
            "Drag to rotate",
            "Edit",
            "Elapsed time",
            "Enable ripple clicks",
            "English and Russian work offline. For other codes, Google receives only preset labels.",
            "Esc to cancel  ·  Backspace to clear",
            "Exporting",
            "Filter sidebar",
            "Follow the calendar",
            "Font",
            "Frame rate",
            "Frame target",
            "Full avatar",
            "Go back",
            "Got it",
            "Grading and effects",
            "Header actions",
            "Help",
            "Hide window",
            "Hold",
            "Holiday particles",
            "Home",
            "Hover for a hint",
            "How saving works",
            "Import JSON",
            "In game",
            "Intensity",
            "Interface",
            "Interface events",
            "Keep fades and disable movement",
            "Keyboard shortcuts",
            "Language",
            "Language code",
            "Lavender",
            "Library",
            "Library   /   Music",
            "Like",
            "Liked",
            "Load",
            "Loading...",
            "Log my changes",
            "Log the current labels",
            "Marketplace",
            "Measure profile size",
            "Minimize window",
            "Mint",
            "Motion speed",
            "Music",
            "Navigation",
            "New",
            "New name",
            "New playlist",
            "Next",
            "Next background",
            "Next title effect",
            "No matches",
            "Note revisions",
            "Online players · ",
            "Only events from these controls",
            "Open",
            "Open search",
            "Override the game’s mouse lock",
            "Page titles",
            "Page transition",
            "Panel dividers",
            "Paste a profile from the clipboard",
            "Pause",
            "Peach",
            "Pick a page from the sidebar.",
            "Pick from screen",
            "Pin first tab",
            "Play",
            "Players in this session",
            "Playlist",
            "Polymorph UI",
            "Portrait",
            "Press  ·  Click the key to change",
            "Press keys...",
            "Preview transition",
            "Previous",
            "Profile copied",
            "Profile name",
            "Profile saved",
            "Profile size",
            "Profiles",
            "Quick Save",
            "Random accent",
            "Read JSON",
            "Record",
            "Recorded actions",
            "Redo",
            "Reduce motion",
            "Remove background",
            "Rename",
            "Reorder the checklist",
            "Replay current title",
            "Reset",
            "Reset background",
            "Reset preferences",
            "Reset scrolling",
            "Reset window size",
            "Restore English",
            "Restore animation speed",
            "Restore default colors",
            "Restore default hover",
            "Restore default shortcuts",
            "Restore game lighting",
            "Restore original styles",
            "Restore saved",
            "Retry",
            "RightShift",
            "Roblox   /   Avatar",
            "Roblox video",
            "Save",
            "Save active profile",
            "Save as",
            "Save current profile",
            "Save the current profile?",
            "Saved profiles",
            "Scroll sidebar to top",
            "Search",
            "Search music",
            "Search pages",
            "Search tabs",
            "Search tabs and settings",
            "Search...",
            "Select",
            "Select a saved profile",
            "Select a value",
            "Select...",
            "Selection",
            "Server capacity",
            "Session note shortcut",
            "Session notes",
            "Settings",
            "Settings   /   ",
            "Settings   /   Appearance",
            "Settings   /   Colors",
            "Settings   /   Motion",
            "Settings   /   Profiles",
            "Settings   /   Workspace",
            "Shaders",
            "Shortcuts",
            "Show current shortcut",
            "Show current theme",
            "Show hints on hover",
            "Show notification",
            "Show or hide the window",
            "Show server status",
            "Show session HUD",
            "Show sidebar widget",
            "Show snackbar",
            "Show widget",
            "Sidebar widget",
            "Sky",
            "Slider track",
            "Speed",
            "Surfaces",
            "Switching tabs",
            "Ten-second timer",
            "Text and pointer",
            "Theme",
            "Today",
            "Toggle",
            "Toggle reduced motion",
            "Toggle tabs",
            "Tools",
            "Tools   /   ",
            "Tooltips",
            "Transfer settings",
            "Transitions",
            "Type a label and press Enter",
            "Undo",
            "Unload",
            "Unlock cursor while open",
            "Use ",
            "Use custom colors",
            "Use liquid hover",
            "Use plain text",
            "Use the keys below to control this window.",
            "Verify",
            "Volume",
            "Widget wheel",
            "Window",
            "Window accent",
            "Window colors",
            "Window motion",
            "Window position",
            "Window scale",
            "Window scroll style",
            "Window settings",
            "World   /   Lighting",
            "Write a note",
        }
    end)(),
    Theme = "Default",
    AutoHolidays = true,
    KeepCurrentTab = true,
    UnlockCursorWhenOpen = true,
    Layout = "Side",
    Cursor = "System",
    Title = "Polymorph UI",
    TitleLogo = {
        Size = 40,
        RGBA = "0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008080800200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000559b8b632a7153ff589c89c3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000519083ff297151ff2c7154ff2c7152ff2c7253ff0d3734ff103c37ff2b6f53ff2c7353ff508e86ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005b959246529085ff529184ff2b7353ff2b7052ff297152ff2a7152ff2b7253ff2b7354ff2a7353ff2b7253ff2a7252ff2c7354ff2d7051ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000519184ff518f83ff2c7255ff2c7354ff2b7354ff2a7254ff2b7253ff2b7152ff2b7251ff2d7353ff2c7557ff0f3b36ff0d3a34ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f8e82ff519183ff297053ff2f7756ff0d3c36ff0e3936ff0f3b35ff2e7754ff2c7253ff287456ff9d7935ff0e3a37ff0e3b37ff0000000000000000247455ff093e3cff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d7354ff0d3a36ff0d3c36ff0e3b36ff0e3b36ff0d3a36ffa47b39ff094c44ff2d7153ff2c7353ff2c7254ff0d3833ff0f3c37ff00000000000000000000000080808002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d7555ff0e3b36ff0d3a34ff0c3935ff0c3b37ff0f3b36ff9e7936ff9f7936ff9e7936ff2d543eff175045ff2b7253ff2b7453ff0d3b36ff00000000000000000000000000000000165044ff175147ff2c7353ff2c7354ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d7454ff0d3936ff155146ff145146ff155248ff9d7736ff9f7936ff9e7737ff9f7936ff0a3d39ff0000000000000000000000002a6d4fff2b7554ff0d3935ff287456ff00000000000000000000000000000000155047ff135046ff2c7354ff2d7354ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144d43ff145045ff145045ff145045ffc29648ff9f7937ff9f7838ffa47a36ff0f3c37ff0000000000000000000000000000000000000000000000002c7555ff2c7452ff0000000000000000000000000000000000000000a27e39f7145045ff2c7253ff2b7253ff327757af00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000031755bbc155145ff145045ff145044ffa08a47ff9e7936ffa07937ff073a36ff0d3b36ff0e3b38ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000134f44ff2b7052ff2b7252ff144f48ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000002b7458ff155146ff155145ff145045ffc49947ff9d7636ff575b3bff145047ff155046ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a98039ff144f45ff2c7453ff2c7153ff80808002000000000000000000000000000000000000000000000000000000000000000000000000000000002c7457ff165246ff155045ffc49948ffc59949ffa17a37ff165045ff155046ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a17b38ff154f45ff2c7252ff2b7052ff000000000000000000000000000000000000000000000000000000000000000000000000000000002e745bff155045ff155146ffc39746ffc49948ff155046ff154f46ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a17c39ff2c7152ff2d7252ff145145ff00000000000000000000000000000000000000000000000000000000000000000000000031765fff155146ffc39748ffc39747ffa07836ff164e46ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009f7938ff2d7153ff2b7251ff2b7252ff000000000000000000000000000000000000000000000000000000000000000000000000144e44ff155046ffc39847ffc49847ff175146ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009e7b38ff2b7252ff2c7253ff165146ff0000000000000000000000000000000000000000000000000000000000000000145045ff165145ffc49946ffc39746ff164e44ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a07a37ff2c7153ff2b7252ff155246ff000000000000000000000000000000000000000000000000000000002a7251ff145046ff165246ffc59746ffc49845ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a07a37ff2a7251ff2a7153ff155146ff000000000000000000000000000000000000000000000000000000002c7252ff2c7254ff165145ffc39747ffc49847ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009f7b36ff2a7152ff2b7152ff165145ff000000000000000000000000000000000000000000000000000000002c7152ff2b7152ff1d5d49ffc49846ffc39746ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c19646ff2a7151ff2a7152ff145145ff155449ff0000000000000000000000000000000000000000000000002b7053ff2a7251ff2b7051ffc39746ffc39847ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c29748ff2a7353ff2c7053ff154f45ff145146ff000000000000000000000000000000000000000000000000297050ff2b7151ff2b7052ffc59747ffc49746ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39747ff2b7153ff2b7253ff155145ff27574f8a000000000000000000000000000000000000000000000000000000002b7352ff2c7251ffc39849ffc49847ff808080020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49848ff2c7252ff2c7354ff145045ff00000000000000000000000000000000000000000000000000000000000000002a7352ff2b7152ff4f8b7fffc49846ffc49845ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49647ffc39947ff2c7153ff154f44ff155145ff00000000000000000000000000000000000000000000000000000000000000002b7353ff2b7253ff2c7252ffc39746ffc29746ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49847ffca9b48ff2c7354ff155145ff145145ff0000000000000000000000000000000000000000000000000000000000000000155045ff2c7253ff2b7252ff4f8c82ffc39a46ffc39645ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49947ffc39748ff2c7354ff155246ff155046ff145146ff0000000000000000000000000000000000000000000000000000000000000000000000002b7254ff2c7252ff518e85ffc49847ffc49845ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49847ffc39846ff296a53ff154f46ff155047ff00000000000000000000000000000000000000000000000000000000000000000000000000000000155146ff2b7252ff2c7453ff4f8e81ffc49947ffc39747ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c49845ffc49848ff2a7353ff155146ff155146ff155145ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000165145ff2c7153ff29704fff4f8c81ffc39747ffc39747ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c39947ffc49749ff1a5848ff155046ff154f45ff155046ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000155045ff2d7353ff4e8c81ff4e8c81ff4c8b7fffc49847ffc69847ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c29746ffc49847ffc49847ff155045ff155046ff165046ff155046ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000155046ff155146ff2c7353ff4e8b81ff4e8d80ff4e8c81ffc39846ffc59946ffc99d4ac80000000000000000000000000000000000000000000000000000000000000000cd9d46f4c69a46ffc39847ff4f8c82ff155145ff145146ff155047ff145146ff155245ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000155048ff165147ff165046ff4e8c81ff4e8a81ff4e8c81ff4e8c81ff4e8b82ff4f8d81ffb39550ffc89645ff8d9063ff4e8c81ff4d8a81ff4e8b81ff4e8c82ff4e8d82ff4f8c81ff4f8b82ff145046ff155046ff145146ff155146ff155046ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000165147ff155046ff155045ff175347ff508b82ff508c82ff4e8c82ff4e8b81ff4f8c82ff4e8c81ff4f8a81ff4d8b81ff4d8b81ff4d8c82ff4e8c81ff4e8c81ff155246ff155146ff155146ff165046ff155145ff165349ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000145044ff154f45ff154f44ff145347ff155247ff1a584eff4e8c82ff4f8d82ff4e8d83ff508f83ff155247ff155146ff145146ff155247ff145146ff135146ff155146ff155046ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000155147ff144f45ff144f45ff155248ff155146ff155146ff155146ff145245ff135047ff145046ff145045ff145146ff145146ff145146ff155046ff165246c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000144f45ff144f45ff154e46ff165147ff155146ff144f46ff155246ff145147ff145046ff145047ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
    },
    Scale = 1.1,
    Size = UDim2.fromOffset(956, 584),
    SidebarWidth = 182,
    ToggleKey = "RightShift",
    Telemetry = true,
    SidebarWidget = "Server",
    MeterLabel = "144 FPS target",
    SearchPlaceholder = "Search...",
    QuickSave = fastSave,
    QuickActions = {
        {
            Title = "Profile size",
            Callback = function()
                window:Notify({ Title = #window.ConfigManager:Export() .. " bytes", Snackbar = true })
            end,
        },
        {
            Title = "Restore saved",
            Callback = function()
                local ok, err = window:Load()
                if not ok then window:Notify({ Title = tostring(err) }) end
            end,
        },
    },
})
local profiles = window.ConfigManager
local function toast(title, action)
    window:Notify({ Title = title, Snackbar = true, Action = action, Duration = 4 })
end
local function hint(title, text)
    window:Dialog({ Title = title, Desc = text, Buttons = { { Title = "Got it" } } })
end
local home =
    window:Tab({ Title = "Interface", Path = "Settings   /   Workspace", Icon = "gravity:layout-cells", Columns = 2 })
local personal
local colors =
    window:Tab({ Title = "Colors", Path = "Settings   /   Colors", Icon = "gravity:brush", Columns = 2 })
local configs = window:Tab({
    Title = "Profiles",
    Path = "Settings   /   Profiles",
    Icon = "gravity:folder-open",
    Columns = 2,
    Save = false,
})
local help = window:Tab({ Title = "Shortcuts", Path = "Help", Icon = "gravity:keyboard" })

local layout = home:Card({ Title = "Window", Icon = "gravity:display", Height = 306, Gap = 7 })
local widget = layout:Dropdown({
    Title = "Sidebar widget",
    Values = { "Server", "Profile", "Health", "Clock", "Session", "Performance" },
    Value = "Server",
    Flag = "widget",
    Callback = function(v)
        window:SetWidget(v)
    end,
})
local fps = layout:Toggle({
    Title = "Show widget",
    Desc = "Display below the side tabs",
    Value = true,
    Compact = true,
    Height = 54,
    Flag = "fps",
    Callback = function(on)
        window:SetTelemetry(on)
    end,
})
local tips = layout:Toggle({
    Title = "Tooltips",
    Desc = "Show hints on hover",
    Value = true,
    Compact = true,
    Height = 52,
    Flag = "tips",
    Callback = function(on)
        window:SetTooltips(on)
    end,
})
local scale = layout:Slider({
    Title = "Window scale",
    Min = 75,
    Max = 125,
    Step = 5,
    Value = 110,
    Suffix = "%",
    Variant = "Linear",
    Flag = "scale",
    Tooltip = "Scale all controls and text",
    Callback = function(v)
        window:SetScale(v / 100)
    end,
})
local location = home:Card({ Title = "Window position", Icon = "gravity:layout-columns", Height = 101, Gap = 6 })
local dock = location:SegmentedControl({
    Items = { "Left", "Center", "Right" },
    Value = "Center",
    Flag = "dock",
    Height = 46,
    Callback = function(v)
        window:Dock(({ ["Left"] = "Left", ["Right"] = "Right" })[v] or "Center")
    end,
})
local function restore()
    local before = profiles:Export()
    profiles:Reset()
    toast("Defaults restored", {
        Title = "Undo",
        Callback = function()
            profiles:Import(before)
        end,
    })
end
local custom = { Name = "Custom" }
local function applyCustom(activate)
    custom.Ink = Polymorph.Themes.ink(custom.Primary)
    Polymorph:AddTheme(custom)
    if activate then
        if personal.selectTheme:Get() ~= "Custom" then
            personal.selectTheme:Set("Custom")
        else
            window:SetTheme("Custom")
        end
    end
end
local pending = false
local function paintKey(key, value)
    if profiles.loading then return end
    custom[key] = value
    if pending then return end
    pending = true
    window.m:Give(
        task.defer(function()
            if not pending or window.dead then return end
            pending = false
            applyCustom(true)
        end),
        "palette"
    )
end
local accent = home:Card({ Column = 2, Title = "Accent color", Icon = "gravity:bucket-paint", Height = 222 })
local pick = accent:Colorpicker({
    Title = "Buttons and switches",
    Flag = "primary",
    Value = Color3.fromHex("CEC0ED"),
    Callback = function(v)
        paintKey("Primary", v)
    end,
})
local presets = home:Card({ Column = 2, Title = "Color presets", Icon = "gravity:layers", Height = 143, Gap = 7 })
local schemes = {
    ["Lavender"] = { "CEC0ED", "534379", "80CBC4" },
    ["Mint"] = { "93DCCA", "245950", "91DBBE" },
    ["Peach"] = { "FFBF9E", "784534", "EFC598" },
    ["Sky"] = { "AFCFFA", "375176", "85C5E7" },
}
local scheme = presets:Dropdown({
    Values = {
        { Title = "Lavender", Icon = "geist:sparkles", IconColor = Color3.fromHex("CEC0ED") },
        { Title = "Mint", Icon = "gravity:brush", IconColor = Color3.fromHex("93DCCA") },
        { Title = "Peach", Icon = "gravity:bucket-paint", IconColor = Color3.fromHex("FFBF9E") },
        { Title = "Sky", Icon = "gravity:layers", IconColor = Color3.fromHex("AFCFFA") },
    },
    Value = "Lavender",
    Flag = "scheme",
    Icon = "drop",
    Searchable = false,
})
local accentPanel = colors:Card({ Title = "Selection", Height = 260 })
local tone = accentPanel:Colorpicker({
    Title = "Active navigation item",
    Flag = "tone",
    Value = Color3.fromHex("534379"),
    Callback = function(v)
        paintKey("Tonal", v)
    end,
})
local surfacePanel = colors:Card({ Column = 2, Title = "Surfaces", Height = 158, Icon = "gravity:layers" })
local surfaces = surfacePanel:Colorpicker({
    Title = "Card background",
    Inline = false,
    Flag = "surface",
    Value = Color3.fromHex("1F1F1F"),
    Callback = function(v)
        paintKey("Card", v)
    end,
})
surfacePanel:Button({
    Title = "Reset background",
    Variant = "Elevated",
    Callback = function()
        surfaces:Set(Color3.fromHex("1F1F1F"))
    end,
})
local fields = { Primary = pick, Tonal = tone, Card = surfaces }
local more = colors:Card({ Column = 2, Title = "Window colors", Height = 246 })
for _, entry in { { "Surface", "Window" }, { "Rail", "Navigation" }, { "High", "Controls" }, { "Text", "Labels" } } do
    local key = entry[1]
    fields[key] = more:Colorpicker({
        Title = entry[2],
        Flag = "custom" .. key,
        Inline = false,
        Value = Polymorph.Themes.get("MD3Dark")[key],
        Callback = function(v)
            paintKey(key, v)
        end,
    })
end
local function rebuild()
    pending = false
    for key, h in fields do
        custom[key] = h:Get()
    end
    custom.Mint = Color3.fromHex((schemes[scheme:Get()] or schemes.Lavender)[3])
    applyCustom(false)
end
rebuild()
colors:Button({
    Title = "Use custom colors",
    Variant = "Tonal",
    Callback = function()
        rebuild()
        applyCustom(true)
    end,
})
colors:Button({
    Title = "Restore default colors",
    Callback = function()
        for _, h in fields do
            h:Set(h.initial, true)
        end
        scheme:Set("Lavender", true)
        rebuild()
        personal.selectTheme:Set("Default")
        profiles:MarkDirty("primary")
    end,
})
local function applyScheme(title)
    if profiles.loading then return end
    local values = schemes[title]
    if not values then return end
    pick:Set(Color3.fromHex(values[1]))
    tone:Set(Color3.fromHex(values[2]))
    paintKey("Mint", Color3.fromHex(values[3]))
end
scheme.Changed:Connect(applyScheme)
presets:LiquidButton({
    Title = "Random accent",
    Icon = "controls",
    Variant = "Filled",
    Radius = 14,
    Height = 42,
    Callback = function()
        pick:Set(Color3.fromHSV(math.random(), 0.32, 0.96))
    end,
})
home:RippleButton({
    Column = 2,
    Title = "Reset preferences",
    Icon = "gravity:arrow-rotate-left",
    Variant = "Elevated",
    Callback = restore,
    Height = 44,
    Radius = 14,
})

local motion =
    window:Tab({ Title = "Transitions", Path = "Settings   /   Motion", Icon = "geist:sparkles", Columns = 2 })
local transitions = motion:Card({ Title = "Transitions", Height = 246, Gap = 11 })
local reduced = transitions:Toggle({
    Title = "Reduce motion",
    Desc = "Keep fades and disable movement",
    Compact = true,
    Height = 55,
    Flag = "reduce",
    Value = Polymorph.Motion.reduced,
    Callback = function(on)
        Polymorph:SetMotion(on)
    end,
})
local speed = transitions:Slider({
    Title = "Animation speed",
    Suffix = "%",
    Value = 100,
    Min = 50,
    Max = 175,
    Step = 5,
    Variant = "Stepped",
    Flag = "speed",
    Callback = function(v)
        Polymorph:SetMotion(Polymorph.Motion.reduced, 100 / v)
    end,
})
transitions:FlipButton({
    Title = "Preview transition",
    Back = "Open dialog",
    Variant = "Tonal",
    Height = 42,
    Callback = function()
        hint("Animation preview", "Adjust the speed or enable reduced motion, then open this dialog again.")
    end,
})
local timing = motion:Card({ Column = 2, Title = "Window motion", Height = 170, Icon = "gravity:display-pulse" })
timing:Button({
    Title = "Toggle reduced motion",
    Callback = function()
        reduced:Set(not reduced:Get())
    end,
})
timing:Button({
    Title = "Restore animation speed",
    Variant = "Tonal",
    Callback = function()
        speed:Set(100)
    end,
})
personal = (function()
    --!optimize 2
    return function(w, UI)
        local tab =
            w:Tab({ Title = "Appearance", Path = "Settings   /   Appearance", Icon = "gravity:palette", Columns = 2 })
        local style = tab:Card({ Title = "Navigation", Icon = "gravity:layout-cells", Height = 111 })
        local layout = style:SegmentedControl({
            Items = { "Side", "Top", "Bottom" },
            Value = w.layout,
            Height = 50,
            Flag = "tabPosition",
            Callback = function(value)
                w:SetLayout(value)
            end,
        })
        local season = tab:Card({ Title = "Theme", Icon = "geist:sparkles", Height = 235, Gap = 9 })
        local themes = { "Default", "Custom" }
        local entries =
            { { Title = "Default", Icon = "gravity:display" }, { Title = "Custom", Icon = "gravity:brush" } }
        for _, v in UI.Themes.Presets do
            table.insert(themes, v)
            local p = UI.Themes.get(v)
            table.insert(
                entries,
                { Title = v, Icon = "gravity:bucket-paint", IconColor = p.Primary, Swatches = {
                    p.Primary,
                    p.Tonal,
                    p.Mint,
                } }
            )
        end
        for _, v in UI.Holidays.names do
            table.insert(themes, v)
            table.insert(
                entries,
                { Title = v, Icon = "geist:sparkles", IconColor = UI.Themes.get(v).Primary, Badge = "Holiday" }
            )
        end
        local selectTheme = season:Dropdown({
            Values = entries,
            Icon = "gravity:brush",
            Value = "Default",
            Flag = "season",
            Searchable = true,
            MaxRows = 6,
            Callback = function(v)
                w:SetTheme(v)
            end,
        })
        local automatic = season:Toggle({
            Title = "Follow the calendar",
            Desc = "Applies to the default theme",
            Height = 55,
            Compact = true,
            Value = w.AutoHolidays,
            Flag = "calendar",
            Callback = function(v)
                w:SetAutoHolidays(v)
            end,
        })
        local effects = season:Toggle({
            Title = "Holiday particles",
            Desc = "Animate the title bar",
            Compact = true,
            Height = 55,
            Value = true,
            Flag = "decorations",
            Callback = function(on)
                w:SetHolidayDecorations(on)
            end,
        })
        local scene = w:Tab({
            Title = "Backgrounds",
            Icon = "gravity:layers",
            Path = "Appearance   /   Entire window",
            Gap = 12,
        })

        local kinds =
            { "None", "Bubble", "Glyph", "Gradient", "GravityStars", "Hexagon", "Hole", "Stars", "Topography" }
        local intensity, speed, wallpaper
        local function draw()
            local v = wallpaper:Get()
            w:SetBackground(
                if table.find(kinds, v) then v else "None",
                { Intensity = intensity:Get() / 100, Speed = speed:Get() / 100 }
            )
        end
        wallpaper = scene:Dropdown({
            Title = "Background",
            Values = kinds,
            Icon = "gravity:layers",
            Value = "None",
            Flag = "wallpaper",
            Searchable = false,
            Callback = draw,
        })
        intensity = scene:Slider({
            Title = "Intensity",
            Min = 5,
            Max = 100,
            Value = 85,
            Step = 5,
            Suffix = "%",
            Flag = "wallStrength",
            Callback = function(v)
                w.wall.GroupTransparency = 1 - v / 100
            end,
        })
        speed = scene:Slider({
            Title = "Speed",
            Min = 0,
            Max = 175,
            Value = 100,
            Step = 5,
            Suffix = "%",
            Flag = "wallSpeed",
            Callback = function()
                w.m:Give(task.delay(0.14, draw), "wallUpdate")
            end,
        })
        scene:RippleButton({
            Title = "Next background",
            Callback = function()
                wallpaper:Set(kinds[(table.find(kinds, wallpaper:Get()) or 1) % #kinds + 1])
            end,
        })
        scene:Button({
            Title = "Remove background",
            Variant = "Tonal",
            Callback = function()
                wallpaper:Set("None")
            end,
        })
        local typeface =
            tab:Card({ Column = 2, Title = "Text and pointer", Icon = "gravity:display", Height = 346, Gap = 9 })
        local font = typeface:Dropdown({
            Title = "Font",
            Values = UI.Fonts,
            Value = "BuilderSans",
            Flag = "typeface",
            Callback = function(v)
                w:SetFont(v)
            end,
        })
        local cursor = typeface:Dropdown({
            Title = "Cursor",
            Values = {
                "System",
                "Arrow",
                "Crosshair",
                "Ring",
                "Diamond",
                "Orbit",
                "Compass",
                "Chevron",
                "Spark",
                "Pulse",
                "Focus",
                "Feather",
                "Prism",
            },
            Value = "System",
            Flag = "pointer",
            Searchable = false,
            Callback = function(v)
                w:SetCursor(v)
            end,
        })
        local trail = typeface:Dropdown({
            Title = "Cursor trail",
            Values = { "Off", "Ribbon", "Dots", "Fireflies" },
            Value = "Off",
            Flag = "trail",
            Searchable = false,
            Callback = function(v)
                w:SetCursorTrail(v)
            end,
        })
        local unlock = typeface:Toggle({
            Title = "Unlock cursor while open",
            Desc = "Override the game’s mouse lock",
            Compact = true,
            Height = 55,
            Value = w.UnlockCursorWhenOpen,
            Flag = "unlockWhileOpen",
            Callback = function(v)
                w:SetUnlockCursorWhenOpen(v)
            end,
        })
        local locale = tab:Card({ Column = 2, Title = "Language", Icon = "gravity:globe", Height = 208, Gap = 6 })
        local code = locale:Input({
            Placeholder = "Language code",
            Value = "en",
            Copy = false,
            MaxLength = 24,
            Tooltip = "Examples: en, ru, es, ja, zh-CN",
        })
        locale:Paragraph({
            Title = "",
            Content = "English and Russian work offline. For other codes, Google receives only preset labels.",
            Height = 52,
            Compact = true,
        })
        local function notice(msg)
            w:Notify({ Title = msg, Snackbar = true })
        end
        locale:Button({
            Title = "Apply language",
            Effect = "Shine",
            Variant = "Tonal",
            Callback = function()
                local value = code:Get():match("^%s*(.-)%s*$")
                local ok, err = w:SetLanguage(value, value ~= "en" and value ~= "ru")
                if not ok then notice(err) end
            end,
        })
        tab:Button({
            Column = 2,
            Title = "Restore English",
            Variant = "Text",
            Callback = function()
                code:Set("en")
                w:SetLanguage("en")
            end,
        })
        local function sync()
            if w.layout ~= layout:Get() then w:SetLayout(layout:Get()) end
            w.AutoHolidays = automatic:Get()
            w:SetHolidayDecorations(effects:Get())
            w:SetTheme(if table.find(themes, selectTheme:Get()) then selectTheme:Get() else "Default")
            w:SetFont(font:Get())
            w:SetCursorTrail(trail:Get())
            w:SetCursor(cursor:Get())
            w:SetUnlockCursorWhenOpen(unlock:Get())
            draw()
        end
        return {
            sync = sync,
            selectTheme = selectTheme,
            background = function(value)
                wallpaper:Set(value)
            end,
        }
    end
end)()(window, Polymorph)
function window:ApplyAppearance(palette, reduce)
    for key, h in fields do
        h:Set(palette[key], true)
    end
    reduced:Set(reduce)
    rebuild()
    applyCustom(true)
    profiles:MarkDirty("primary")
end
local function sync()
    window:SetScale(scale:Get() / 100)
    window:SetWidget(widget:Get())
    window:SetTelemetry(fps:Get())
    window:SetTooltips(tips:Get())
    dock.Options.Callback(dock:Get())
    Polymorph:SetMotion(reduced:Get(), 100 / speed:Get())
    rebuild()
    personal.sync()
end
profiles.Changed:Connect(function(action)
    if action == "import" or action == "reset" then sync() end
end)

local profileStatus = (function()
    --!optimize 2
    return function(w, UI, tab, toast)
        local profiles = w.ConfigManager
        local provider = profiles.options.Provider
            or game:GetService("ReplicatedStorage"):FindFirstChild("PolymorphProfiles")
        local status = tab:Paragraph({
            Title = "Active profile",
            Height = 88,
            Content = if provider
                then "Changes save automatically after five seconds."
                else "This session has no file provider.",
        })
        local function refreshStatus()
            local active = profiles.active
            local state = if not active
                then "Use Save as to create a profile."
                elseif profiles.dirty then "Unsaved changes"
                else "Ready"
            status:Set((active or "No profile") .. "   /   " .. state, true)
        end
        if provider then
            local saved =
                tab:Card({ Title = "Saved profiles", Height = 290, Gap = 9, Icon = "gravity:folder-open" })
            local dropdown = saved:Dropdown({
                Values = {},
                Icon = "gravity:folder-open",
                Placeholder = "Select a saved profile",
            })
            local function refresh(preferred)
                local names, reason = w:ListConfigs()
                if w.dead then return end
                if not names then
                    toast(tostring(reason))
                    return
                end
                dropdown.Options.Values = names
                if dropdown.control then dropdown:Refresh(names) end
                dropdown:Set(
                    if preferred and table.find(names, preferred) then preferred else names[1] or "",
                    true
                )
            end
            local function selected(fn)
                local value = dropdown:Get()
                if value == "" then
                    toast("Save a profile first")
                else
                    fn(value)
                end
            end
            local function report(ok, result)
                if not ok then toast(tostring(result)) end
            end
            saved:ConnectedButtonGroup({
                Items = {
                    {
                        Title = "Load",
                        Callback = function()
                            selected(function(name)
                                report(w:Load(name))
                            end)
                        end,
                    },
                    {
                        Title = "Delete",
                        Callback = function()
                            selected(function(name)
                                w:Dialog({
                                    Title = "Delete profile?",
                                    Desc = name,
                                    Buttons = {
                                        { Title = "Cancel" },
                                        {
                                            Title = "Delete",
                                            Variant = "Destructive",
                                            Callback = function()
                                                report(profiles:Delete(name))
                                            end,
                                        },
                                    },
                                })
                            end)
                        end,
                    },
                },
            })
            local name =
                saved:Input({ Title = "New name", Placeholder = "Profile name", MaxLength = 32, Copy = false })
            saved:ConnectedButtonGroup({
                Items = {
                    {
                        Title = "Save as",
                        Color = "Tonal",
                        Callback = function()
                            local names, err = w:ListConfigs()
                            if not names then
                                toast(tostring(err))
                                return
                            end
                            if table.find(names, name:Get()) then
                                toast("Name already exists. Use Save to update the active profile.")
                                return
                            end
                            report(w:Save(name:Get()))
                        end,
                    },
                    {
                        Title = "Rename",
                        Callback = function()
                            selected(function(from)
                                report(profiles:Rename(from, name:Get()))
                            end)
                        end,
                    },
                },
            })
            profiles.Changed:Connect(function(action, detail)
                refreshStatus()
                if action == "save" or action == "rename" or action == "delete" then
                    refresh(profiles.active)
                elseif action == "error" then
                    toast(tostring(detail))
                end
            end)
            refreshStatus()
            w.m:Give(task.defer(refresh, profiles.active))
        end
        local transfer = tab:Card({
            Column = 2,
            Title = "Transfer settings",
            Icon = "gravity:copy",
            Height = if UI:Capabilities().Clipboard then 190 else 132,
            Gap = 12,
        })
        if UI:Capabilities().Clipboard then
            transfer:Button({
                Title = "Copy profile JSON",
                Icon = "copy",
                Radius = 14,
                Effect = "Ripple",
                SuccessTitle = "Profile copied",
                Async = function()
                    local ok, body = pcall(profiles.Export, profiles)
                    if not ok then
                        toast(tostring(body))
                        return false
                    end
                    local success, why = UI:Copy(body)
                    if not success then toast(tostring(why)) end
                    return success
                end,
            })
        end
        transfer:FileDropzone({
            Title = "Import JSON",
            Hint = "Paste a profile from the clipboard",
            MaxBytes = 98304,
            Import = function(_, text)
                local ok, err = profiles:Import(text)
                assert(ok, err)
                toast("Profile applied. Use Save to keep it.")
            end,
        })
        tab:Paragraph({
            Column = 2,
            Title = "How saving works",
            Height = 119,
            Content = if provider
                then "Save updates the active profile. Save as creates a copy. Changes save after five seconds. Load a profile before renaming or deleting it."
                else "Use Import JSON to apply settings. Configure storage to save profiles between sessions.",
        })
        tab:Button({
            Column = 2,
            Title = "Show current shortcut",
            Variant = "Tonal",
            Icon = "gravity:keyboard",
            Callback = function()
                toast("Toggle window: " .. w:GetShortcut("Toggle"))
            end,
        })
        return status
    end
end)()(window, Polymorph, configs, toast)
if game:GetService("UserInputService").TouchEnabled then
    help:Button({
        Title = "Minimize window",
        Callback = function()
            window:Close()
        end,
    })
    help:Button({
        Title = "Search pages",
        Callback = function()
            window:Collapse(false)
            window.search:Focus()
        end,
    })
    help:Button({ Title = "Save active profile", Callback = fastSave })
end
help:Keybind({ Title = "Show or hide the window", Action = "Toggle", Flag = "hotkey" })
help:Keybind({ Title = "Search tabs and settings", Action = "Search", Flag = "searchKey" })
help:Keybind({ Title = "Save active profile", Value = "Ctrl+S", OnPress = fastSave, Flag = "saveKey" })
help:Paragraph({
    Title = "Changing a shortcut",
    Height = 93,
    Content = "Click a key, then press the new combination. Escape cancels. Backspace clears the binding. Drag the minimized button to move it.",
})
help:Button({
    Title = "Restore default shortcuts",
    Icon = "gravity:arrow-rotate-left",
    Variant = "Tonal",
    Callback = function()
        for _, h in help.nodes do
            if h.Kind == "Keybind" then h:Set("Unbound", true) end
        end
        for _, h in help.nodes do
            if h.Kind == "Keybind" then h:Reset() end
        end
    end,
})
local shaders = window:Tab({
    Title = "Shaders",
    Path = "World   /   Lighting",
    Icon = "gravity:sun",
    Columns = 2,
    Gap = 7,
    Save = false,
})
local grade
local buttons = {}
local function applyScene(name)
    local ok, err = window:SetShader(name, grade and grade:Get() / 100 or 1)
    if not ok then toast(tostring(err)) end
    for scene, button in buttons do
        button:Set(scene == window.Shader, true)
    end
end
for i, name in Polymorph.Shaders do
    buttons[name] = shaders:Toggle({
        Title = name,
        Swatch = Polymorph.ShaderColors[name],
        Column = if i <= 8 then 1 else 2,
        Compact = true,
        Height = 39,
        Value = false,
        Callback = function(on)
            applyScene(if on then name else "Off")
        end,
    })
end
shaders:Button({
    Title = "Restore game lighting",
    Variant = "Tonal",
    Icon = "gravity:arrow-rotate-left",
    Callback = function()
        applyScene("Off")
    end,
})
grade = shaders:Slider({
    Title = "Grading and effects",
    Column = 2,
    Min = 0,
    Max = 100,
    Value = 100,
    Step = 5,
    Suffix = "%",
    Callback = function()
        window.m:Give(
            task.delay(0.14, function()
                if window.Shader ~= "Off" then applyScene(window.Shader) end
            end),
            "adjustGrade"
        )
    end,
})
local avatar =
    window:Tab({ Title = "Avatar", Icon = "gravity:person", Path = "Roblox   /   Avatar", Save = false })
avatar:AvatarEditor({ Title = "Marketplace", Fit = true })
local audio = window:Tab({ Title = "Music", Icon = "music", Path = "Library   /   Music" })
local player = audio:MusicPlayer({ Title = "Music", Flag = "music", Value = "[]", Height = 425, Fit = true })

local buildEffects = (function()
    --!optimize 2
    return function(w, UI)
        local flags = w.ConfigManager.flags
        local function page(title, icon)
            return w:Tab({ Title = title, Icon = icon, Path = "Settings   /   " .. title, Columns = 2, Gap = 12 })
        end
        local function notify(title)
            w:Notify({ Title = title, Snackbar = true })
        end
        local function change(name, value)
            flags[name]:Set(value)
        end
        local bound = {}
        local function setting(tab, option)
            local h = tab:Dropdown(option)
            table.insert(bound, h)
            return h
        end
        local text = page("Typography", "gravity:brush")
        local names = { "Off" }
        for _, v in UI.Primitives.Texts do
            table.insert(names, (v:gsub(" Text", "")))
        end
        local titles = setting(text, {
            Title = "Page titles",
            Values = names,
            Flag = "titles",
            Value = "Off",
            Callback = function(v)
                w:SetTitleEffect(v)
            end,
        })
        text:Button({
            Title = "Next title effect",
            Callback = function()
                titles:Set(names[(table.find(names, titles:Get()) or 1) % #names + 1])
            end,
        })
        text:Button({
            Title = "Replay current title",
            Variant = "Tonal",
            Callback = function()
                w:SetTitleEffect(titles:Get())
            end,
        })
        text:Button({
            Title = "Use plain text",
            Variant = "Text",
            Callback = function()
                titles:Set("Off")
            end,
        })
        local counts = {}
        local players = game:GetService("Players")
        local function update()
            local value = #players:GetPlayers()
            for _, counter in counts do
                counter:Set(value)
            end
        end
        for _, name in UI.Primitives.Numbers do
            local key = name:gsub(" ", "")
            text:Paragraph({ Title = "", Content = "Online players · " .. name, Height = 20, Compact = true, Column = 2 })
            table.insert(
                counts,
                text[key](
                    text,
                    { Title = name, Column = 2, Value = #players:GetPlayers(), Height = 61, TextSize = 28, ReplayOnClick = true }
                )
            )
        end
        w.m:Connect(players.PlayerAdded, update)
        w.m:Connect(players.PlayerRemoving, function()
            task.defer(function()
                if not w.dead then update() end
            end)
        end)
        local buttons = page("Buttons", "gravity:layout-cells")
        local hover = setting(buttons, {
            Title = "Button hover",
            Values = { "Off", "Shine", "Liquid", "Magnetic", "Tilt" },
            Value = "Off",
            Flag = "btnHover",
            Callback = function(v)
                w:SetHoverEffect(v)
            end,
        })
        buttons:FlipButton({
            Title = "Show current theme",
            Back = "Theme",
            Variant = "Tonal",
            Callback = function()
                notify(w.ThemeName)
            end,
        })
        buttons:LiquidButton({
            Title = "Use liquid hover",
            Variant = "Elevated",
            Callback = function()
                hover:Set("Liquid")
            end,
        })
        buttons:RippleButton({
            Title = "Enable ripple clicks",
            Callback = function()
                change("pressFX", "Ripple")
            end,
        })
        buttons:CopyButton({
            Title = "Copy project URL",
            Variant = "Tonal",
            CopyValue = "https://github.com/JustASocial/Polymorph-UI",
        })
        setting(buttons, {
            Title = "Default button style",
            Column = 2,
            Flag = "buttonStyle",
            Values = { "Original", "Filled", "Tonal", "Elevated", "Outlined", "Text" },
            Value = "Original",
            Callback = function(v)
                w.screen:SetAttribute("ButtonVariant", v)
            end,
        })
        local function header(mode)
            local actions = {}
            if mode == "Music" then
                for _, command in { "Play", "Pause" } do
                    table.insert(actions, {
                        Title = command,
                        Width = 62,
                        Callback = function()
                            local h = w.names.Music.nodes[1]
                            h[command](h)
                        end,
                    })
                end
            elseif mode == "Tools" then
                table.insert(actions, {
                    Icon = "gravity:keyboard",
                    Callback = function()
                        notify("Toggle window · " .. w:GetShortcut("Toggle"))
                    end,
                })
                table.insert(actions, {
                    Icon = "gravity:brush",
                    Callback = function()
                        change("season", if w.ThemeName == "NewYear" then "Default" else "NewYear")
                    end,
                })
            end
            if mode ~= "Minimal" then
                table.insert(
                    actions,
                    {
                        Title = "Save",
                        Width = 96,
                        QuickSave = true,
                        Callback = w.options.QuickSave,
                        Items = w.options.QuickActions,
                    }
                )
            end
            w:SetHeaderActions(actions)
        end
        setting(
            buttons,
            {
                Column = 2,
                Title = "Header actions",
                Flag = "toolbar",
                Value = "Save",
                Values = { "Save", "Tools", "Music", "Minimal" },
                Callback = header,
            }
        )
        buttons:Button({ Column = 2, Title = "Save current profile", Callback = w.options.QuickSave })
        buttons:Button({
            Column = 2,
            Title = "Restore default hover",
            Variant = "Tonal",
            Callback = function()
                hover:Set("Off")
            end,
        })
        local touch = page("Interaction", "gravity:magic-wand")
        local press = setting(touch, {
            Title = "Click effect",
            Flag = "pressFX",
            Values = { "Off", "Ripple", "Ring", "Crosshair", "Burst", "Particles" },
            Value = "Off",
            Callback = function(v)
                w:SetClickEffect(v)
            end,
        })
        for _, v in { "Ripple", "Ring", "Crosshair", "Burst", "Particles" } do
            touch:Button({
                Title = "Use " .. v:lower(),
                Variant = "Tonal",
                Callback = function()
                    press:Set(v)
                    UI.Effects.burst(w.Root, w.m, UDim2.fromScale(0.5, 0.5), v, "Primary")
                end,
            })
        end
        touch:Button({
            Title = "Disable click effects",
            Variant = "Text",
            Callback = function()
                press:Set("Off")
            end,
        })
        setting(touch, {
            Column = 2,
            Title = "Slider track",
            Values = { "Round", "Bold", "Square", "Wave" },
            Value = "Round",
            Flag = "trackStyle",
            Callback = function(v)
                w:SetTrackStyle(v)
            end,
        })
        local scale = touch:Slider({
            Title = "Window scale",
            Column = 2,
            Min = 75,
            Max = 125,
            Value = flags.scale:Get(),
            Step = 5,
            Suffix = "%",
            Callback = function(v)
                change("scale", v)
            end,
        })
        local speed = touch:Slider({
            Title = "Animation speed",
            Column = 2,
            Min = 50,
            Max = 175,
            Value = flags.speed:Get(),
            Step = 5,
            Suffix = "%",
            Callback = function(v)
                change("speed", v)
            end,
        })
        touch:Button({
            Title = "Toggle reduced motion",
            Variant = "Tonal",
            Column = 2,
            Callback = function()
                change("reduce", not flags.reduce:Get())
            end,
        })
        local layout = page("Scroll & layout", "gravity:layers")
        local scroll = setting(layout, {
            Title = "Window scroll style",
            Values = { "Subtle", "Classic", "Progress", "Fade", "Fade + progress", "Hidden" },
            Flag = "scrollStyle",
            Value = "Subtle",
            Callback = function(v)
                w:SetScrollStyle(v)
            end,
        })
        for _, name in { "Progress", "Fade", "Fade + progress" } do
            layout:Button({
                Title = "Apply " .. name:lower(),
                Variant = "Tonal",
                Callback = function()
                    scroll:Set(name)
                end,
            })
        end
        layout:Button({
            Title = "Scroll sidebar to top",
            Callback = function()
                w.nav.CanvasPosition = Vector2.zero
            end,
        })
        layout:Button({
            Title = "Reset scrolling",
            Variant = "Text",
            Callback = function()
                scroll:Set("Subtle")
            end,
        })
        setting(layout, {
            Title = "Page transition",
            Column = 2,
            Values = { "Slide", "Lift", "Fade", "Zoom" },
            Flag = "pageFX",
            Value = "Slide",
            Callback = function(v)
                w:SetPageEffect(v)
            end,
        })
        setting(layout, {
            Title = "Content columns",
            Column = 2,
            Flag = "columnMode",
            Value = "Adaptive",
            Values = { "Adaptive", "Single" },
            Callback = function(v)
                w.SingleColumn = v == "Single"
                w:UpdatePanels()
            end,
        })
        local dividers = layout:Toggle({
            Title = "Panel dividers",
            Compact = true,
            Height = 41,
            Flag = "dividers",
            Value = false,
            Callback = function(on)
                w:SetDividers(on)
            end,
        })
        table.insert(bound, dividers)
        layout:Button({
            Title = "Reset window size",
            Variant = "Tonal",
            Callback = function()
                w:Resize(956, 584)
            end,
        })
        local pinNames = { "None" }
        local pin = setting(layout, {
            Title = "Pin first tab",
            Column = 2,
            Flag = "pinTab",
            Values = pinNames,
            Value = "None",
            Searchable = true,
            Callback = function(v)
                w:PinTab(v)
            end,
        })
        local nav = layout:SegmentedControl({
            Column = 2,
            Items = { "Side", "Top", "Bottom" },
            Value = w.layout,
            Callback = function(v)
                change("tabPosition", v)
            end,
        })
        layout:Button({
            Column = 2,
            Title = "Toggle tabs",
            Variant = "Tonal",
            Callback = function()
                w:SetNavigationVisible(w.navHidden)
            end,
        })
        layout:Button({
            Column = 2,
            Title = "Center window",
            Callback = function()
                change("dock", "Center")
            end,
        })
        local function sync()
            for _, h in bound do
                h.Options.Callback(h:Get())
            end
            nav:Set(w.layout, true)
            scale:Set(flags.scale:Get(), true)
            speed:Set(flags.speed:Get(), true)
        end
        w.m:Connect(flags.scale.Changed, function(v)
            scale:Set(v, true)
        end)
        w.m:Connect(flags.speed.Changed, function(v)
            speed:Set(v, true)
        end)
        w.m:Connect(flags.tabPosition.Changed, function(v)
            nav:Set(v, true)
        end)
        w.m:Connect(w.ConfigManager.Changed, function(action)
            if action == "import" or action == "reset" then sync() end
        end)
        return function()
            for _, tab in w.tabs do
                table.insert(pinNames, tab.Title)
            end
            pin.Options.Values = pinNames
            if pin.control then pin.control:Refresh(pinNames) end
        end
    end
end)()(window, Polymorph)
local gallery = (function()
    --!optimize 2
    return function(window, Polymorph)
        local players = game:GetService("Players")
        local function notice(title, body)
            window:Notify({ Title = title, Content = body or "", Duration = 3 })
        end
        local function report(value)
            if type(value) == "table" then value = table.concat(value, ", ") end
            window:Notify({ Title = tostring(value), Snackbar = true, Duration = 2 })
        end
        local function category(title)
            return window:Tab({
                Title = title,
                Save = false,
                Path = "Controls   /   " .. title,
                Icon = "gravity:boxes-3",
                Columns = 2,
                Gap = 11,
            })
        end
        local flags = window.ConfigManager.flags
        local function use(flag)
            return function(value)
                flags[flag]:Set(value)
            end
        end
        local inputs = category("Inputs")
        local note = inputs:LuaTextarea({ Title = "Session notes", Value = "", Placeholder = "Write a note" })
        inputs:Button({
            Title = "Copy notes",
            Callback = function()
                local ok = Polymorph:Copy(note:Get())
                report(if ok then "Copied" else "Clipboard unavailable")
            end,
        })
        inputs:Button({
            Title = "Clear notes",
            Variant = "Tonal",
            Callback = function()
                note:Set("")
            end,
        })
        inputs:Input({
            Title = "Search tabs",
            Placeholder = "Filter sidebar",
            Callback = function(v)
                window.search:Set(v)
            end,
        })
        inputs = inputs:Right()
        inputs:Dropdown({
            Title = "Window position",
            Values = { "Left", "Center", "Right" },
            Value = flags.dock:Get(),
            Callback = use("dock"),
        })
        inputs:NumberStepper({
            Title = "Window scale",
            Value = flags.scale:Get(),
            Min = 75,
            Max = 125,
            Step = 5,
            Callback = use("scale"),
        })
        inputs:Keybind({
            Title = "Session note shortcut",
            Value = "Unbound",
            OnPress = function()
                notice("Session notes", note:Get())
            end,
        })

        inputs:FileDropzone({
            Title = "Read JSON",
            Hint = "Check structure",
            Import = function(data)
                local fields = 0
                for _ in data do
                    fields += 1
                end
                report("Fields found · " .. fields)
            end,
        })
        local sliders = category("Sliders")
        sliders:Toggle({ Title = "Show sidebar widget", Value = flags.fps:Get(), Callback = use("fps") })
        sliders:CardCheckbox({
            Title = "Tooltips",
            Desc = "Show hints on hover",
            Value = flags.tips:Get(),
            Callback = use("tips"),
        })
        local radio = {}
        for _, v in { "Round", "Bold", "Square", "Wave" } do
            local choice = sliders:CardRadio({
                Title = v .. " track",
                Group = radio,
                Value = flags.trackStyle:Get() == v,
                Callback = function(on)
                    if on then flags.trackStyle:Set(v) end
                end,
            })
            local function sync()
                choice:Set(flags.trackStyle:Get() == v, true)
            end
            window.m:Connect(flags.trackStyle.Changed, sync)
            window.m:Connect(window.ConfigManager.Changed, sync)
        end
        sliders = sliders:Right()
        sliders:Slider({
            Title = "Window scale",
            Value = flags.scale:Get(),
            Min = 75,
            Max = 125,
            Step = 5,
            Suffix = "%",
            Callback = use("scale"),
        })
        sliders:Slider({
            Title = "Motion speed",
            Variant = "Stepped",
            Value = flags.speed:Get(),
            Min = 50,
            Max = 175,
            Step = 5,
            Suffix = "%",
            Callback = use("speed"),
        })
        sliders:Slider({
            Title = "Frame target",
            Variant = "Range",
            Min = 0,
            Max = 240,
            Value = { 30, 144 },
            Callback = function(v)
                window:SetFrameRange(v[1], v[2])
                flags.widget:Set("Performance")
                flags.fps:Set(true)
            end,
        })
        sliders:Slider({
            Title = "Background intensity",
            Variant = "CapsuleInset",
            Min = 5,
            Max = 100,
            Value = flags.wallStrength:Get(),
            Suffix = "%",
            Callback = use("wallStrength"),
        })
        sliders:Slider({
            Title = "Background speed offset",
            Variant = "Bipolar",
            Min = -100,
            Max = 75,
            Value = flags.wallSpeed:Get() - 100,
            Callback = function(v)
                flags.wallSpeed:Set(v + 100)
            end,
        })
        local actions = category("Button styles")
        for _, variant in { "Filled", "Tonal", "Elevated", "Outlined", "Text" } do
            actions:Button({
                Title = "Use " .. variant:lower() .. " buttons",
                FixedVariant = true,
                Variant = variant,
                Callback = function()
                    flags.buttonStyle:Set(variant)
                end,
            })
        end
        actions:Button({
            Title = "Restore original styles",
            Variant = "Tonal",
            Callback = function()
                flags.buttonStyle:Set("Original")
            end,
        })
        actions:Button({
            Title = "Measure profile size",
            Async = function()
                local result = window.ConfigManager:Export()
                report(#result .. " bytes")
                return true
            end,
            LoadingTitle = "Exporting",
            SuccessTitle = "Done",
        })

        actions = actions:Right()
        local tasks = {
            {
                Title = "Colors",
                Icon = "drop",
                Callback = function()
                    report(window.ThemeName)
                end,
            },
            {
                Title = "Profiles",
                Icon = "file",
                Callback = function()
                    report(#window.ConfigManager:Export() .. " bytes")
                end,
            },
            {
                Title = "Help",
                Icon = "info",
                Callback = function()
                    report("Toggle window: " .. window:GetShortcut("Toggle"))
                end,
            },
        }
        actions:SplitButton({
            Title = "Current layout",
            Items = tasks,
            Callback = function()
                report(window.layout)
            end,
        })
        actions:ConnectedButtonGroup({ Items = tasks })
        actions:FABDock({ Items = tasks })
        actions:OpenButton({
            Title = "Minimize window",
            Callback = function()
                window:Close()
            end,
        })

        local nav = category("Navigation")
        nav:HorizontalTabs({ Items = { "Side", "Top", "Bottom" }, Callback = use("tabPosition") })
        nav:VerticalTabSection({
            Title = "Sidebar widget",
            Items = { "Server", "Profile", "Health", "Clock", "Session", "Performance" },
            OnSelect = use("widget"),
        })
        nav = nav:Right()
        nav:SegmentedControl({ Items = { "Left", "Center", "Right" }, Value = flags.dock:Get(), Callback = use(
            "dock"
        ) })
        nav:ModeSwitcher({
            Items = { "Day", "Night" },
            Callback = function(v)
                flags.season:Set(if v == "Day" then "Silver" else "Graphite")
            end,
        })
        nav:Dropdown({
            Title = "Pin first tab",
            Values = flags.pinTab.Options.Values,
            Value = "None",
            Callback = use("pinTab"),
        })
        nav:Button({
            Title = "Clear pinned tab",
            Callback = function()
                flags.pinTab:Set("None")
            end,
        })
        nav:Dividers({ Title = "Keyboard shortcuts" })
        nav:Keycaps({ Items = { "Ctrl", "+", "K", "RightShift" } })
        local overlays = category("Popups")
        overlays:Colorpicker({
            Title = "Window accent",
            Value = flags.primary:Get(),
            Callback = use("primary"),
            Inline = false,
        })
        overlays:CodeBlock({
            Title = "Window settings",
            Code = game:GetService("HttpService")
                :JSONEncode({ layout = window.layout, scale = window.options.Scale }),
        })
        overlays:Dialog({
            Trigger = "Dialog",
            Title = "Confirm selection",
            Desc = "Save the current profile?",
            Buttons = { { Title = "Cancel" }, {
                Title = "Confirm",
                Callback = function()
                    window.options.QuickSave()
                end,
            } },
        })
        overlays:KeySystem({
            Trigger = "Key system",
            Title = "Restore default colors",
            Subtitle = "Local confirmation",
            Note = "Type RESET to restore the default palette. This demo does not issue access keys.",
            VerifyTitle = "Verify",
            Verify = function(value)
                return value == "RESET", if value == "RESET" then "Done" else "Incorrect code"
            end,
            Callback = function()
                flags.season:Set("Default")
            end,
        })
        overlays = overlays:Right()
        overlays:Popup({
            Trigger = "Quick settings",
            Title = "Window",
            Items = { { Title = "Show widget", Value = true }, { Title = "Tooltips", Value = true } },
            Callback = function(v)
                window.ConfigManager.flags.fps:Set(v["Show widget"])
                window.ConfigManager.flags.tips:Set(v.Tooltips)
            end,
        })
        overlays:ContextMenu({ Trigger = "Context menu", Items = tasks })
        overlays:SlideOverDrawer({ Trigger = "Side sheet", Title = "Colors" })
        overlays:Tooltip({
            Trigger = "Rich tooltip",
            Title = "Switching tabs",
            Desc = "Pick a page from the sidebar.",
            Action = {
                Title = "Help",
                Callback = function()
                    report("Toggle window: " .. window:GetShortcut("Toggle"))
                end,
            },
        })
        overlays:Button({
            Title = "Hover for a hint",
            Tooltip = "Show the window shortcut",
            Callback = function()
                report("Toggle window: " .. window:GetShortcut("Toggle"))
            end,
        })
        local alerts = category("Feedback")
        alerts:Button({
            Title = "Show notification",
            Callback = function()
                notice("Notification", "Closes in three seconds")
            end,
        })
        alerts:Button({
            Title = "Show snackbar",
            Callback = function()
                report("Snackbar")
            end,
        })
        local live = alerts:Progress({
            Title = "Server capacity",
            Variant = "Linear",
            Max = math.max(1, players.MaxPlayers),
            Value = #players:GetPlayers(),
        })
        local ratio = alerts:Progress({
            Column = 2,
            Variant = "Radial",
            Max = math.max(1, players.MaxPlayers),
            Value = #players:GetPlayers(),
            Height = 86,
        })
        local function occupancy()
            task.defer(function()
                if window.dead then return end
                local n = #players:GetPlayers()
                live:Set(n)
                ratio:Set(n)
            end)
        end
        window.m:Connect(players.PlayerAdded, occupancy)
        window.m:Connect(players.PlayerRemoving, occupancy)
        alerts:Button({
            Title = "Show server status",
            Column = 2,
            Callback = function()
                flags.widget:Set("Server")
                flags.fps:Set(true)
            end,
        })
        local content = category("Content")
        content:Paragraph({ Title = "Shortcuts", Content = "Use the keys below to control this window." })
        content:Carousel({
            Items = {
                { Title = "Search", Desc = "Ctrl + K" },
                { Title = "Hide window", Desc = "RightShift" },
                { Title = "Open search", Desc = "Ctrl + K" },
            },
        })
        content = content:Right()
        content:Avatar({ UserId = players.LocalPlayer.UserId, Title = players.LocalPlayer.DisplayName })
        local users = {}
        for _, p in players:GetPlayers() do
            table.insert(users, p.UserId)
        end
        content:AvatarGroup({ Users = users, Title = "In game" })
        content:Badges({ Items = { "Profile", "Theme", "Settings" } })
        local library = category("Icon library")
        local source = library:Section({ Title = "Browse icon packs", Opened = true })
        local function buildCatalog()
            local rows, nodes = {}, {}
            for _, pack in { "geist", "gravity", "craft", "solar", "sfsymbols" } do
                local icons = Polymorph.Icons.List(pack)
                local children = {}
                for i, key in icons do
                    table.insert(rows, { pack, key, i })
                    table.insert(children, { Name = key })
                end
                table.insert(nodes, { Name = pack, Children = children })
            end
            source:DataTable({
                Columns = { "Pack", "Icon", "Index" },
                Rows = rows,
                OnSelect = function(row)
                    report(row[1] .. ":" .. row[2])
                end,
            })
            library:Right():TreeView({
                Nodes = nodes,
                OnSelect = function(row)
                    report(row.Name)
                end,
            })
        end
        local original = source.Handle.Options.Build
        source.Handle.Options.Build = function(body, c)
            original(body, c)
            buildCatalog()
        end
    end
end)()(window, Polymorph)
local extras = (function()
    --!optimize 2
    return function(window, Polymorph)
        local function notice(title)
            window:Notify({ Title = title, Snackbar = true, Duration = 2 })
        end
        local function group(title)
            return window:Tab({ Title = title, Icon = "gravity:box", Columns = 2, Save = false, Path = "Tools   /   "
                .. title })
        end
        local color = group("Design tools", 1, true)
        local gradient = color:GradientEditor({ Title = "Drag to rotate", Value = { "#CEC0ED", "#80CBC4", 24 } })
        local contrast = color:ContrastMeter({ Title = "Background and text", Value = { "#1E1D23", "#CEC0ED" } })
        color = color:Right()
        color:XYPad({ Title = "Drag the point", Value = { 0.35, 0.67 } })

        local events = group("UI event log", 2, true)
        local count = events:Stat({ Title = "Recorded actions", Icon = "gravity:display-pulse", Value = 0 })
        local sources = {}
        local function connect(signal, formatter)
            table.insert(sources, {
                Signal = signal,
                Format = function(...)
                    count:Set((count:Get() or 0) + 1)
                    return formatter(...)
                end,
            })
        end
        local toggle = events:Toggle({
            Title = "Log my changes",
            Desc = "Only events from these controls",
            Value = true,
            Compact = true,
        })
        connect(toggle.Changed, function(value)
            return if value then "Recording resumed" else "Recording paused"
        end)
        local log = events:Console({
            Title = "Interface events",
            Empty = "Try the switch or edit a color",
            Sources = sources,
        })
        local function record(message)
            if toggle:Get() and log.control then
                count:Set((count:Get() or 0) + 1)
                log.control:Info(message)
            end
        end
        events = events:Right()
        local tag = events:TagEditor({
            Tags = { "Design", "Tools" },
            Placeholder = "Type a label and press Enter",
            Callback = function(tags)
                record("Tags · " .. table.concat(tags, ", "))
            end,
        })
        events:Button({
            Title = "Log the current labels",
            Variant = "Tonal",
            Callback = function()
                if toggle:Get() then
                    record("Labels · " .. table.concat(tag:Get() or {}, ", "))
                else
                    notice("Resume recording first")
                end
            end,
        })
        gradient.Changed:Connect(function(v)
            record("Gradient · " .. v[1] .. " to " .. v[2])
        end)
        contrast.Changed:Connect(function(v)
            record("Contrast · " .. v[1] .. " / " .. v[2])
        end)
        local inspect = group("Measurements", 2)
        inspect:LiveGraph({
            Title = "Frame rate",
            Suffix = " FPS",
            Min = 0,
            Interval = 0.2,
            Sample = function(elapsed, frames)
                return frames / elapsed
            end,
        })
        inspect:FloatingHUD({
            Title = "Show session HUD",
            Caption = "This session",
            Tags = { Tabs = #window.tabs, Fonts = Polymorph:Capabilities().Fonts },
        })
        inspect = inspect:Right()
        inspect:KeyValueTable({
            Rows = {
                { "Place ID", game.PlaceId },
                { "Version", game.PlaceVersion },
                { "Client fonts", Polymorph:Capabilities().Fonts },
            },
        })
        inspect:PlayerPicker({
            Title = "Players in this session",
            Callback = function(id)
                if id ~= "" then record("Selected player ID " .. id) end
            end,
        })

        local time = group("Time and date", 1)
        time:Stopwatch({ Title = "Elapsed time" })
        time:Countdown({
            Title = "Ten-second timer",
            Seconds = 10,
            OnComplete = function()
                notice("Time is up")
            end,
        })
        time = time:Right()
        time:Calendar({
            Callback = function(stamp)
                notice(DateTime.fromUnixTimestamp(stamp):FormatUniversalTime("MMMM DD, YYYY", "en-us"))
            end,
        })

        local edit = group("Editing", 1)
        edit:History({ Title = "Note revisions", Text = "First draft" })
        edit:SortableList({
            Title = "Reorder the checklist",
            Items = { "Choose a layout", "Adjust colors", "Review changes", "Save preferences" },
        })
        edit = edit:Right()
        edit:Spreadsheet({
            Columns = { "Control", "Width", "Height" },
            Rows = { { "Toggle", 42, 25 }, { "Input", 270, 39 }, { "Button", 145, 40 } },
            OnEdit = function(_, _, value)
                record("Cell updated · " .. tostring(value))
            end,
        })

        local media = group("Media", 2)
        local userId = game:GetService("Players").LocalPlayer.UserId
        local portrait = "rbxthumb://type=AvatarHeadShot&id=" .. userId .. "&w=420&h=420"
        local full = "rbxthumb://type=Avatar&id=" .. userId .. "&w=420&h=420"
        media:ImageCard({ Title = "Avatar headshot", Image = portrait })
        media:ImageCarousel({
            Items = { { Title = "Portrait", Image = portrait }, { Title = "Full avatar", Image = full } },
        })
        media = media:Right()
        media:ImageCompare({
            Before = portrait,
            After = full,
            BeforeLabel = "Portrait",
            AfterLabel = "Full avatar",
            ScaleType = Enum.ScaleType.Fit,
        })
        media:VideoPlayer({ Title = "Roblox video" })

        local navigation = group("Quick actions", 2)
        local function commands()
            local list = {}
            for _, target in { "Server", "Profile", "Clock", "Health", "Session", "Performance" } do
                table.insert(list, {
                    Title = target,
                    Callback = function()
                        window.ConfigManager.flags.widget:Set(target)
                        window.ConfigManager.flags.fps:Set(true)
                        notice(target .. " widget")
                    end,
                })
            end
            return list
        end
        navigation:CommandPalette({ Title = "Choose widget", GetItems = commands })
        navigation:RadialWheel({ Title = "Widget wheel", Slots = commands() })
        navigation:Space({ Height = 3 })
        navigation = navigation:Right()
        navigation:Quote({
            Text = "Choose a sidebar widget with the command palette or wheel.",
        })
        local clipboard = Polymorph:Capabilities().Clipboard
        navigation:Link({
            Title = if clipboard then "Copy project URL" else "Project URL",
            Url = "https://github.com/JustASocial/Polymorph-UI",
            CopyText = if clipboard
                then function(url)
                    local ok = Polymorph:Copy(url)
                    notice(if ok then "Link copied" else "Clipboard unavailable")
                end
                else nil,
        })
        return navigation
    end
end)()(window, Polymorph)

buildEffects()

return window
