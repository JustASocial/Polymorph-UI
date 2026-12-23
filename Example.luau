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
                ["Wavy slider"] = "Волнистая шкала",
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
            "Accordion",
            "Active navigation item",
            "Active profile",
            "Add",
            "Add a tag",
            "Animate the scale control",
            "Animate the title bar",
            "Animation speed",
            "Appearance",
            "Appearance   /   Entire window",
            "Applies to the default theme",
            "Apply language",
            "Available",
            "Avatar headshot",
            "Background",
            "Background and text",
            "Backgrounds",
            "Browse icon packs",
            "Brushes",
            "Buttons and switches",
            "Cancel",
            "Card background",
            "Changing a shortcut",
            "Check structure",
            "Checkbox",
            "Choose color",
            "Choose widget",
            "Clear",
            "Click a key, then press the new combination. Escape cancels. Backspace clears the binding. Drag the minimized button to move it.",
            "Click the key to change",
            "Close",
            "Collapsible",
            "Color presets",
            "Colors",
            "Combobox",
            "Confirm",
            "Confirm selection",
            "Connect",
            "Controls   /   ",
            "Copy",
            "Copy profile JSON",
            "Copy project URL",
            "Counter value",
            "Create playlist",
            "Ctrl + K",
            "Current layout",
            "Cursor",
            "Cursor trail",
            "Custom",
            "Default",
            "Delete",
            "Delete profile?",
            "Display below the side tabs",
            "Done",
            "Drag the point",
            "Drag to bend the curve",
            "Drag to rotate",
            "Edit",
            "Elapsed time",
            "English and Russian work offline. For other codes, Google receives only preset labels.",
            "Enter POLY",
            "Esc to cancel  ·  Backspace to clear",
            "Exporting",
            "Filter options below",
            "Flip button",
            "Follow the calendar",
            "Font",
            "Frame rate",
            "Full avatar",
            "Go back",
            "Got it",
            "Grading and effects",
            "Help",
            "Hide window",
            "Hold",
            "Holiday particles",
            "Home",
            "Hover for a hint",
            "How saving works",
            "Import JSON",
            "In game",
            "Independent selection",
            "Intensity",
            "Interface",
            "Interface events",
            "Keep fades and disable movement",
            "Keep selection",
            "Keyboard shortcuts",
            "Language",
            "Language code",
            "Lavender",
            "Library",
            "Library   /   Music",
            "Like",
            "Liked",
            "Liquid button",
            "Load",
            "Loading...",
            "Locked",
            "Log my changes",
            "Log the current labels",
            "Masked field",
            "Measure profile size",
            "Minimize window",
            "Mint",
            "Multiple choices",
            "Music",
            "Name",
            "Navigation",
            "New",
            "New name",
            "New playlist",
            "Next",
            "Next background",
            "No matches",
            "No search results",
            "Note revisions",
            "Notes",
            "Notification hotkey",
            "Notifications",
            "Numeric input",
            "Only events from these controls",
            "Open",
            "Open search",
            "Open window",
            "Paste a profile from the clipboard",
            "Pause",
            "Peach",
            "Pick a page from the sidebar.",
            "Pick from screen",
            "Play",
            "Players in this session",
            "Playlist",
            "Polymorph UI",
            "Portrait",
            "Press  ·  Click the key to change",
            "Press keys...",
            "Preview transition",
            "Previous",
            "Primary",
            "Profile copied",
            "Profile name",
            "Profile saved",
            "Profile size",
            "Profiles",
            "Quick Save",
            "Random accent",
            "Rating",
            "Read JSON",
            "Read only",
            "Record",
            "Recorded actions",
            "Redo",
            "Reduce motion",
            "Release the mouse in FPS games",
            "Remove background",
            "Rename",
            "Reorder the checklist",
            "Replay counters",
            "Reset",
            "Reset background",
            "Reset preferences",
            "Restore English",
            "Restore default colors",
            "Restore default shortcuts",
            "Restore game lighting",
            "Restore saved",
            "Restore tags",
            "Retry",
            "RightShift",
            "Ripple button",
            "Roblox video",
            "Save",
            "Save active profile",
            "Save as",
            "Save profile",
            "Saved profiles",
            "Search",
            "Search music",
            "Search pages",
            "Search tabs and settings",
            "Search...",
            "Select",
            "Select a saved profile",
            "Select a section title to collapse its contents.",
            "Select a value",
            "Select...",
            "Selection",
            "Settings",
            "Settings   /   Appearance",
            "Settings   /   Colors",
            "Settings   /   Motion",
            "Settings   /   Profiles",
            "Settings   /   Workspace",
            "Shaders",
            "Shortcuts",
            "Show a notification after confirming.",
            "Show current shortcut",
            "Show hints on hover",
            "Show loading skeleton",
            "Show notification",
            "Show or hide the window",
            "Show session HUD",
            "Show snackbar",
            "Show widget",
            "Sidebar widget",
            "Sky",
            "Slider track",
            "Speed",
            "Status",
            "Surfaces",
            "Switch",
            "Switching tabs",
            "Tab group",
            "Ten-second timer",
            "Text and pointer",
            "Theme",
            "Today",
            "Toggle",
            "Tools",
            "Tools   /   ",
            "Tooltips",
            "Transfer settings",
            "Transitions",
            "Try a different search term.",
            "Type a label and press Enter",
            "Type sample text",
            "Undo",
            "Unload",
            "Unlock cursor while open",
            "Use custom colors",
            "Using the library",
            "Verify",
            "Volume",
            "Wavy slider",
            "Widget wheel",
            "Window",
            "Window colors",
            "Window position",
            "Window scale",
            "Window settings",
            "World   /   Lighting",
        }
    end)(),
    Theme = "Default",
    AutoHolidays = true,
    UnlockCursorWhenOpen = true,
    Layout = "Side",
    Cursor = "System",
    Title = "Polymorph UI",
    Scale = 1.1,
    Size = UDim2.fromOffset(894, 536),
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
    Variant = "Wavy",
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
local wave = motion:Card({ Column = 2, Title = "Slider track", Height = 163, Icon = "gravity:display-pulse" })
local ribbon = wave:Toggle({
    Title = "Wavy slider",
    Desc = "Animate the scale control",
    Compact = true,
    Value = true,
    Flag = "wave",
})
local sample = wave:Progress({ Value = 65, Max = 100, Variant = "Wavy", Thickness = 7 })
local function setWave(on)
    if scale.control then scale.control:SetWaveEnabled(on) end
    if sample.control then sample.control:SetWaveEnabled(on) end
end
ribbon.Changed:Connect(setWave)
personal = (function()
    --!optimize 2
    return function(w, UI)
        local tab =
            w:Tab({ Title = "Appearance", Path = "Settings   /   Appearance", Icon = "gravity:palette", Columns = 2 })
        local style = tab:Card({ Title = "Navigation", Icon = "gravity:layout-cells", Height = 111 })
        local layout = style:SegmentedControl({
            Items = { "Side", "Top" },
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
            Desc = "Release the mouse in FPS games",
            Compact = true,
            Height = 55,
            Value = w.UnlockCursorWhenOpen,
            Flag = "mouseOverride",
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
    setWave(ribbon:Get())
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
local shaders =
    window:Tab({ Title = "Shaders", Path = "World   /   Lighting", Icon = "gravity:sun", Columns = 2, Save = false })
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
        Column = if i <= 6 then 1 else 2,
        Compact = true,
        Height = 46,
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
local audio = window:Tab({ Title = "Music", Icon = "music", Path = "Library   /   Music" })
local player = audio:MusicPlayer({ Title = "Music", Flag = "music", Value = "[]", Height = 425 })

local buildEffects = (function()
    --!optimize 2
    return function(w, UI)
        local function page(title, icon, path)
            return w:Tab({
                Title = title,
                Icon = icon,
                Path = path or "Controls   /   " .. title,
                Columns = 2,
                Gap = 10,
                Save = false,
            })
        end
        local function change(flag, v)
            w.ConfigManager.flags[flag]:Set(v)
        end
        local function notice(value)
            w:Notify({ Title = tostring(value), Snackbar = true })
        end
        local text = page("Typography", "gravity:brush", "Text   /   Tap a line to replay")
        local words = {
            Gradient = { "Gradient text", Colors = { "Primary", "Mint", "Coral", "Primary" } },
            Highlight = { "Highlight text", Colors = { "Tonal", "High" } },
            Morphing = { { "Morphing text", "One word at a time", "Smooth transitions" } },
            Rolling = { "Rolling text" },
            Rotating = { { "Rotating text", "Design", "Build", "Play" } },
            Shimmering = { "Shimmering text" },
            Sliding = { { "Sliding text", "Ready to go" } },
            Splitting = { "Splitting text" },
            Swapping = { { "Swapping text", "Create", "Explore" } },
            Typing = { "Typing text" },
        }
        for i, name in UI.Primitives.Texts do
            local key = name:gsub(" Text", "")
            local spec = words[key]
            text[key .. "Text"](
                text,
                {
                    Title = name,
                    Column = if i <= 5 then 1 else 2,
                    Value = spec[1],
                    TextSize = 24,
                    Height = 64,
                    Font = Enum.Font.BuilderSansBold,
                    Colors = spec.Colors,
                    ReplayOnClick = true,
                    Interval = 2.2,
                }
            )
        end
        local numbers = page("Numbers", "gravity:display-pulse")
        local counters = {}
        local function label(tab, title, col)
            tab:Paragraph({ Column = col, Title = "", Content = title, Height = 19, Compact = true })
        end
        for _, name in UI.Primitives.Numbers do
            label(numbers, name, 1)
            local key = name:gsub(" ", "")
            table.insert(
                counters,
                numbers[key](
                    numbers,
                    { Title = name, Value = 1250, Height = 86, TextSize = 32, ReplayOnClick = true }
                )
            )
        end
        local function setCount(n)
            for _, v in counters do
                v:Set(n)
            end
        end
        numbers:Slider({ Title = "Counter value", Min = 0, Max = 5000, Step = 1, Value = 1250, Column = 2, Callback = setCount })
        numbers:RippleButton({
            Column = 2,
            Title = "Replay counters",
            Callback = function()
                for _, v in counters do
                    v:Replay()
                end
            end,
        })
        local buttons = page("Buttons", "gravity:layout-cells")
        buttons:Button({ Title = "Save profile", Icon = "file", Callback = w.options.QuickSave })
        buttons:FlipButton({
            Title = "Flip button",
            Back = "Flipped",
            Variant = "Tonal",
            Callback = function()
                notice("Flipped")
            end,
        })
        buttons:LiquidButton({
            Title = "Liquid button",
            Variant = "Elevated",
            Callback = function()
                notice("Liquid button pressed")
            end,
        })
        buttons:RippleButton({
            Title = "Ripple button",
            Callback = function()
                notice("Ripple button pressed")
            end,
        })
        buttons:CopyButton({
            Title = "Copy project URL",
            Variant = "Tonal",
            CopyValue = "https://github.com/JustASocial/Polymorph-UI",
        })
        local options = {
            ["Icon Button"] = {
                Callback = function(on)
                    change("fps", on)
                end,
            },
            ["Theme Toggler Button"] = {
                Callback = function(on)
                    change("season", if on then "NewYear" else "Default")
                end,
            },
            ["Theme Toggler"] = {
                Callback = function(on)
                    change("season", if on then "Valentine" else "Default")
                end,
            },
            ["Alert Dialog"] = {
                Callback = function(on)
                    change("reduce", on)
                end,
            },
            Popover = {
                Callback = function(v)
                    change("tips", v.Tooltips)
                    change("fps", v["Show widget"])
                end,
            },
            Questionnaire = {
                Callback = function(v)
                    change("tabPosition", v[1])
                    change("pointer", v[2])
                end,
            },
            Shine = {
                Text = "Shine",
                Callback = function()
                    notice("Shine")
                end,
            },
            Magnetic = {
                Callback = function()
                    notice("Magnetic button pressed")
                end,
            },
            Particles = { Text = "Particles" },
            ["GitHub Stars"] = { Repository = "imskyleen/animate-ui" },
        }
        local function add(tab, col, names)
            for _, name in names do
                local opts = options[name] or {}
                opts.Title = name
                opts.Column = col
                opts.Primitive = name
                label(tab, name, col)
                tab:Primitive(opts)
            end
        end
        add(buttons, 2, { "Icon Button", "Theme Toggler Button", "GitHub Stars Button" })
        local effects = page("Entrances", "geist:sparkles")
        add(effects, 1, { "Fade", "Slide", "Blur" })
        add(effects, 2, { "Zoom", "Effect", "Auto Height" })
        local touch = page("Interaction", "gravity:magic-wand")
        add(touch, 1, { "Click", "Spring", "Magnetic", "Particles" })
        add(touch, 2, { "Cursor", "Highlight", "Shine", "Theme Toggler" })
        local scrolling = page("Scroll & layout", "gravity:layers")
        add(scrolling, 1, { "Scroll Progress", "Scroll Fade", "Motion Grid" })
        add(scrolling, 2, { "Page Transition", "Pinned List", "Bottom Navigation" })
        local menus = page("Menus", "gravity:layout-columns")
        add(menus, 1, { "Menubar", "Navigation Menu", "Dropdown Menu", "Context Menu", "Popover" })
        add(menus, 2, { "Sidebar", "Hover Card", "Preview Link Card", "Tooltip" })
        local dialogs = page("Dialogs", "gravity:layout-cells")
        add(dialogs, 1, { "Dialog", "Alert Dialog", "Drawer", "Sheet", "Toast" })
        add(dialogs, 2, { "Questionnaire", "Tabs", "Toggle Group", "Toggle" })
        local forms = page("Selection", "gravity:boxes-3")
        forms:Accordion({ Title = "Accordion", Expanded = true }):Toggle({ Title = "Notifications", Value = true })
        forms:Section({ Title = "Collapsible" }):Checkbox({ Title = "Keep selection" })
        forms:Checkbox({ Title = "Checkbox", Value = true })
        forms:Toggle({ Title = "Switch", Value = true })
        forms:Dropdown({ Title = "Select", Values = { "Small", "Medium", "Large" }, Value = "Medium" })
        forms:Combobox({ Title = "Combobox", Values = { "Gold", "Violet", "Mint" }, Value = { "Mint" } })
        add(forms, 2, { "Radio Group", "Input OTP", "Pagination", "Progress" })
        local images = page("Images", "gravity:layers")
        add(images, 1, { "Image Zoom", "Avatar Group", "GitHub Stars" })
        add(images, 2, { "Tilt", "Carousel" })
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
        local inputs = category("Inputs")
        inputs:Input({ Title = "Profile name", Placeholder = "Name", MaxLength = 32, Prefix = "UI" })
        inputs:PasswordInput({ Title = "Masked field", Placeholder = "Type sample text", Copy = false })
        inputs:Error({
            Title = "Numeric input",
            Value = "sample",
            Validate = function(v)
                if not v:match("^%d+$") then return "Digits" end
            end,
        })
        inputs:SegmentedKeyInput({ Groups = 3, Digits = 2 })
        inputs:LuaTextarea({ Title = "Notes", Value = "local speed = 120" })
        inputs = inputs:Right()
        inputs:SearchInput({
            Placeholder = "Filter options below",
            Callback = function(q)
                if inputs.list then
                    local filtered = {}
                    for _, word in { "Lavender", "Peach", "Mint", "Sky" } do
                        if word:find(q, 1, true) then table.insert(filtered, word) end
                    end
                    inputs.list:Refresh(filtered)
                end
            end,
        })
        inputs.list = inputs:Combobox({
            Title = "Multiple choices",
            Values = { "Lavender", "Peach", "Mint", "Sky" },
            Value = { "Mint" },
        })
        inputs:Dropdown({
            Title = "Status",
            Values = {
                { Title = "Available", Icon = "check", Badge = "1.0x" },
                { Title = "Locked", Icon = "lock", Locked = true, Badge = "VIP" },
            },
        })
        inputs:NumberStepper({ Value = 10, Min = 1, Max = 100 })
        inputs:Keybind({
            Title = "Notification hotkey",
            Value = "G",
            OnPress = function(key)
                report(key.Name)
            end,
        })
        inputs:Rating({ Title = "Rating", Value = 4 })
        inputs:DateTimePicker({})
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
        sliders:Toggle({ Title = "Switch", Value = true })
        sliders:Toggle({ Title = "Read only", Locked = true })
        sliders:CardCheckbox({ Title = "Checkbox", Desc = "Independent selection" })
        local radio = {}
        for _, v in { "First choice", "Second choice" } do
            sliders:CardRadio({ Title = v, Group = radio, Value = #radio == 0 and v == "First choice" })
        end
        sliders = sliders:Right()
        for _, s in
            {
                { "Wavy", "Wave", 65 },
                { "Stepped", "Steps", 40 },
                { "Range", "Range", { 20, 72 } },
                { "CapsuleInset", "Numeric input", 62 },
                { "Bipolar", "Center zero", -30 },
            }
        do
            sliders:Slider({ Variant = s[1], Title = s[2], Value = s[3] })
        end
        sliders:BezierCurve({ Title = "Drag to bend the curve" })
        local actions = category("Button styles")
        for _, variant in { "Filled", "Tonal", "Elevated", "Outlined", "Text", "Destructive" } do
            actions:Button({
                Title = variant,
                Variant = variant,
                Callback = function()
                    report(variant)
                end,
            })
        end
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
        actions:Button({ Title = "Locked", Locked = true })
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
            Title = "Open window",
            Callback = function()
                window:Open()
            end,
        })
        actions:TopbarTags({ Items = {
            { Title = "Primary", Color = "Tonal" },
            { Title = "Mint", Color = "Mint", TextColor = "Ink" },
        } })
        local nav = category("Navigation")
        nav:HorizontalTabs({ Items = { { Title = "Brushes", Count = 4 }, "Textures", "Fill" }, Callback = report })
        nav:VerticalTabSection({ Title = "Tab group", Items = { "Overview", "Details" }, OnSelect = report })
        nav:SegmentedControl({ Items = { "Small", "Medium", "Large" }, Value = "Medium" })
        nav:ModeSwitcher({ Items = { "Day", "Night" } })
        nav:FilterChips({ Items = { "Text", "Color", "Size" }, Value = { "Text" } })
        nav = nav:Right()
        local tags = nav:DismissibleTags({ Tags = { "Lavender", "Mint", "Sky" } })
        nav:Button({
            Title = "Restore tags",
            Callback = function()
                tags:Set({ "Lavender", "Mint", "Sky" })
            end,
        })
        nav:Stepper({ Items = { "Choose", "Verify", "Done" }, Value = 2 })
        nav:Breadcrumbs({ Items = { "Home", "Group", "Page" }, Callback = report })
        nav:Pagination({ Pages = 12, Value = 2 })
        nav:Dividers({ Title = "Keyboard shortcuts" })
        nav:Keycaps({ Items = { "Ctrl", "+", "K", "RightShift" } })
        local overlays = category("Popups")
        overlays:Colorpicker({ Title = "Choose color", Inline = false })
        overlays:CodeBlock({
            Title = "Window settings",
            Code = game:GetService("HttpService")
                :JSONEncode({ layout = window.layout, scale = window.options.Scale }),
        })
        overlays:Dialog({
            Trigger = "Dialog",
            Title = "Confirm selection",
            Desc = "Show a notification after confirming.",
            Buttons = { { Title = "Cancel" }, {
                Title = "Confirm",
                Callback = function()
                    report("Done")
                end,
            } },
        })
        overlays:KeySystem({
            Trigger = "Key system",
            Title = "Enter POLY",
            Steps = { "Key", "Verify", "Done" },
            VerifyTitle = "Verify",
            Verify = function(value)
                return value == "POLY", if value == "POLY" then "Done" else "Incorrect code"
            end,
            Callback = function()
                report("Code accepted")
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
        for _, variant in { "Info", "Success", "Warning", "Error" } do
            alerts:InlineAlert({ Title = variant, Variant = variant })
        end
        alerts = alerts:Right()
        for _, variant in { "Wavy", "Linear", "Radial", "Arc", "Dots" } do
            alerts:Progress({ Variant = variant, Value = 72, Height = 78 })
        end
        local skeleton = alerts:Skeleton({})
        alerts:Toggle({
            Title = "Show loading skeleton",
            Value = true,
            Callback = function(v)
                skeleton:Set(v)
            end,
        })
        local content = category("Content")
        content:Paragraph({ Title = "Using the library", Content = "Select a section title to collapse its contents." })
        content:Carousel({
            Items = {
                { Title = "Search", Desc = "Ctrl + K" },
                { Title = "Hide window", Desc = "RightShift" },
                { Title = "Open search", Desc = "Ctrl + K" },
            },
        })
        content:EmptyState({
            Title = "No search results",
            Desc = "Try a different search term.",
            Action = {
                Title = "Profile size",
                Callback = function()
                    report(#window.ConfigManager:Export() .. " bytes")
                end,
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

return window
