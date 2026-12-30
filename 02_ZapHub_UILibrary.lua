-- deobf by kiendz novahub :https://discord.gg/NsFtNFMvBf
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local IsDesktop = not (UserInputService.TouchEnabled and not UserInputService.MouseEnabled)
local ExecutorFS = {
    IsFolder = isfolder,
    MakeFolder = makefolder,
    IsFile = isfile,
    WriteFile = writefile,
    ReadFile = readfile,
    GetHui = (gethui or get_hidden_gui),
    SetClipboard = (setclipboard or toclipboard),
    DeleteFile = delfile
}
local Config = {
    Version = "2.0.0",
    FolderName = "ZapLib",
    FileName = "Settings.zaplib",
    ReservedKey = "__ZapLibSettings",
    DefaultIcon = "rbxassetid://16259403210",
    NotificationIcon = "rbxassetid://15642579187",
    LogoIcon = "rbxassetid://120561115194230",
    StatIcon = "rbxassetid://82329173638641",
    ClickIcon = "rbxassetid://16089599792",
    ChevronIcon = "rbxassetid://16093555964",
    LockIcon = "rbxassetid://126141499544212",
    MinimizeIcon = "rbxassetid://71627683074088",
    CloseIcon = "rbxassetid://91413233063028",
    SettingsIcon = "rbxassetid://87867412432006",
    Fast = 0.15,
    Normal = 0.3,
    Slow = 0.45,
    DragTime = 0.2,
    DragThreshold = 4,
    KeybindCooldown = 0,
    CloseDelay = 3,
    MaxNotifications = 5,
    WindowWidth = 700,
    WindowHeight = 400,
    ToggleKey = Enum.KeyCode.RightControl
}
local GothamFontPath = "rbxasset://fonts/families/GothamSSm.json"
local Fonts = {
    Regular = Font.new(GothamFontPath, Enum.FontWeight.Regular),
    Medium = Font.new(GothamFontPath, Enum.FontWeight.Medium),
    SemiBold = Font.new(GothamFontPath, Enum.FontWeight.SemiBold),
    Bold = Font.new(GothamFontPath, Enum.FontWeight.Bold),
    Heavy = Font.new(GothamFontPath, Enum.FontWeight.Heavy),
    BoldItalic = Font.new(GothamFontPath, Enum.FontWeight.Bold, Enum.FontStyle.Italic),
    Mono = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)
}
local RGB = Color3.fromRGB
local Themes = {
    Dark = {
        Background = RGB(10, 10, 10),
        Surface = RGB(20, 18, 16),
        SurfaceHover = RGB(29, 26, 21),
        SurfaceActive = RGB(38, 33, 26),
        Raised = RGB(35, 31, 25),
        Stroke = RGB(44, 38, 30),
        StrokeAccent = RGB(74, 52, 18),
        StrokeStrong = RGB(161, 109, 30),
        Accent = RGB(255, 160, 0),
        AccentHover = RGB(255, 194, 77),
        AccentText = RGB(255, 160, 0),
        AccentInk = RGB(26, 18, 6),
        Text = RGB(242, 239, 233),
        TextMuted = RGB(170, 164, 155),
        TextDim = RGB(138, 132, 124),
        Knob = RGB(242, 239, 233),
        Danger = RGB(255, 105, 107),
        Success = RGB(46, 204, 113),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(24, 21, 17),
        GlassStroke = RGB(255, 255, 255)
    },
    Light = {
        Background = RGB(247, 244, 238),
        Surface = RGB(255, 255, 255),
        SurfaceHover = RGB(250, 245, 236),
        SurfaceActive = RGB(243, 235, 222),
        Raised = RGB(238, 231, 218),
        Stroke = RGB(228, 221, 208),
        StrokeAccent = RGB(240, 214, 166),
        StrokeStrong = RGB(214, 138, 0),
        Accent = RGB(255, 160, 0),
        AccentHover = RGB(230, 140, 0),
        AccentText = RGB(176, 98, 0),
        AccentInk = RGB(26, 18, 6),
        Text = RGB(26, 22, 15),
        TextMuted = RGB(96, 88, 76),
        TextDim = RGB(132, 124, 112),
        Knob = RGB(255, 255, 255),
        Danger = RGB(214, 60, 62),
        Success = RGB(30, 150, 80),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(255, 255, 255),
        GlassStroke = RGB(120, 90, 30)
    },
    Discord = {
        Background = RGB(49, 51, 56),
        Surface = RGB(43, 45, 49),
        SurfaceHover = RGB(53, 55, 60),
        SurfaceActive = RGB(64, 66, 73),
        Raised = RGB(30, 31, 34),
        Stroke = RGB(63, 65, 71),
        StrokeAccent = RGB(60, 66, 112),
        StrokeStrong = RGB(88, 101, 242),
        Accent = RGB(88, 101, 242),
        AccentHover = RGB(109, 120, 244),
        AccentText = RGB(148, 156, 247),
        AccentInk = RGB(255, 255, 255),
        Text = RGB(242, 243, 245),
        TextMuted = RGB(181, 186, 193),
        TextDim = RGB(128, 132, 142),
        Knob = RGB(255, 255, 255),
        Danger = RGB(242, 63, 67),
        Success = RGB(35, 165, 90),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(43, 45, 49),
        GlassStroke = RGB(255, 255, 255)
    },
    Dracula = {
        Background = RGB(40, 42, 54),
        Surface = RGB(47, 48, 59),
        SurfaceHover = RGB(56, 58, 71),
        SurfaceActive = RGB(68, 71, 90),
        Raised = RGB(33, 34, 44),
        Stroke = RGB(67, 68, 78),
        StrokeAccent = RGB(75, 69, 102),
        StrokeStrong = RGB(108, 95, 158),
        Accent = RGB(189, 147, 249),
        AccentHover = RGB(207, 176, 251),
        AccentText = RGB(189, 147, 249),
        AccentInk = RGB(34, 34, 43),
        Text = RGB(248, 248, 242),
        TextMuted = RGB(166, 167, 185),
        TextDim = RGB(98, 114, 164),
        Knob = RGB(34, 34, 43),
        Danger = RGB(255, 85, 85),
        Success = RGB(80, 250, 123),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(47, 48, 59),
        GlassStroke = RGB(255, 255, 255)
    },
    ["GitHub Dark"] = {
        Background = RGB(13, 17, 23),
        Surface = RGB(20, 23, 28),
        SurfaceHover = RGB(27, 31, 38),
        SurfaceActive = RGB(33, 38, 45),
        Raised = RGB(1, 4, 9),
        Stroke = RGB(48, 54, 61),
        StrokeAccent = RGB(31, 58, 102),
        StrokeStrong = RGB(61, 95, 158),
        Accent = RGB(87, 129, 241),
        AccentHover = RGB(121, 160, 245),
        AccentText = RGB(88, 166, 255),
        AccentInk = RGB(255, 255, 255),
        Text = RGB(230, 237, 243),
        TextMuted = RGB(141, 150, 160),
        TextDim = RGB(110, 118, 129),
        Knob = RGB(255, 255, 255),
        Danger = RGB(248, 81, 73),
        Success = RGB(63, 185, 80),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(22, 27, 34),
        GlassStroke = RGB(255, 255, 255)
    },
    ["Gruvbox Dark"] = {
        Background = RGB(40, 40, 40),
        Surface = RGB(50, 48, 47),
        SurfaceHover = RGB(60, 56, 54),
        SurfaceActive = RGB(80, 73, 69),
        Raised = RGB(29, 32, 33),
        Stroke = RGB(69, 64, 61),
        StrokeAccent = RGB(102, 92, 84),
        StrokeStrong = RGB(124, 111, 100),
        Accent = RGB(250, 189, 47),
        AccentHover = RGB(252, 208, 98),
        AccentText = RGB(250, 189, 47),
        AccentInk = RGB(40, 40, 40),
        Text = RGB(235, 219, 178),
        TextMuted = RGB(189, 174, 147),
        TextDim = RGB(146, 131, 116),
        Knob = RGB(40, 40, 40),
        Danger = RGB(251, 73, 52),
        Success = RGB(184, 187, 38),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(50, 48, 47),
        GlassStroke = RGB(255, 255, 255)
    },
    Halloween = {
        Background = RGB(19, 16, 25),
        Surface = RGB(26, 23, 30),
        SurfaceHover = RGB(34, 30, 39),
        SurfaceActive = RGB(41, 37, 44),
        Raised = RGB(11, 8, 16),
        Stroke = RGB(52, 41, 38),
        StrokeAccent = RGB(74, 50, 32),
        StrokeStrong = RGB(138, 84, 38),
        Accent = RGB(233, 144, 62),
        AccentHover = RGB(240, 169, 94),
        AccentText = RGB(235, 160, 77),
        AccentInk = RGB(24, 15, 7),
        Text = RGB(236, 230, 217),
        TextMuted = RGB(182, 173, 157),
        TextDim = RGB(133, 124, 112),
        Knob = RGB(24, 15, 7),
        Danger = RGB(229, 83, 75),
        Success = RGB(127, 176, 105),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(26, 23, 30),
        GlassStroke = RGB(255, 255, 255)
    },
    ["Rosé Pine"] = {
        Background = RGB(25, 23, 36),
        Surface = RGB(31, 29, 46),
        SurfaceHover = RGB(38, 35, 58),
        SurfaceActive = RGB(46, 43, 66),
        Raised = RGB(22, 20, 31),
        Stroke = RGB(42, 40, 55),
        StrokeAccent = RGB(64, 61, 82),
        StrokeStrong = RGB(110, 106, 134),
        Accent = RGB(235, 188, 186),
        AccentHover = RGB(242, 208, 206),
        AccentText = RGB(235, 188, 186),
        AccentInk = RGB(25, 23, 36),
        Text = RGB(224, 222, 244),
        TextMuted = RGB(144, 140, 170),
        TextDim = RGB(110, 106, 134),
        Knob = RGB(25, 23, 36),
        Danger = RGB(235, 111, 146),
        Success = RGB(156, 207, 216),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(31, 29, 46),
        GlassStroke = RGB(255, 255, 255)
    },
    ["Solarized Light"] = {
        Background = RGB(251, 246, 228),
        Surface = RGB(246, 242, 225),
        SurfaceHover = RGB(239, 233, 212),
        SurfaceActive = RGB(228, 223, 202),
        Raised = RGB(238, 232, 213),
        Stroke = RGB(218, 218, 206),
        StrokeAccent = RGB(197, 211, 224),
        StrokeStrong = RGB(147, 161, 161),
        Accent = RGB(84, 138, 206),
        AccentHover = RGB(63, 120, 191),
        AccentText = RGB(47, 111, 181),
        AccentInk = RGB(253, 246, 227),
        Text = RGB(71, 91, 98),
        TextMuted = RGB(101, 123, 131),
        TextDim = RGB(147, 161, 161),
        Knob = RGB(253, 246, 227),
        Danger = RGB(220, 50, 47),
        Success = RGB(133, 153, 0),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(253, 246, 227),
        GlassStroke = RGB(88, 110, 117)
    },
    ["Windows Vista"] = {
        Background = RGB(243, 246, 251),
        Surface = RGB(255, 255, 255),
        SurfaceHover = RGB(238, 244, 253),
        SurfaceActive = RGB(225, 234, 249),
        Raised = RGB(228, 233, 241),
        Stroke = RGB(205, 214, 229),
        StrokeAccent = RGB(169, 194, 232),
        StrokeStrong = RGB(122, 159, 216),
        Accent = RGB(82, 124, 212),
        AccentHover = RGB(107, 146, 224),
        AccentText = RGB(47, 95, 184),
        AccentInk = RGB(255, 255, 255),
        Text = RGB(27, 27, 27),
        TextMuted = RGB(79, 90, 109),
        TextDim = RGB(125, 135, 152),
        Knob = RGB(255, 255, 255),
        Danger = RGB(214, 69, 69),
        Success = RGB(46, 158, 79),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(255, 255, 255),
        GlassStroke = RGB(97, 114, 131)
    },
    ["Windows XP"] = {
        Background = RGB(236, 233, 216),
        Surface = RGB(251, 251, 248),
        SurfaceHover = RGB(238, 242, 251),
        SurfaceActive = RGB(193, 210, 238),
        Raised = RGB(227, 224, 208),
        Stroke = RGB(207, 203, 182),
        StrokeAccent = RGB(127, 157, 185),
        StrokeStrong = RGB(49, 106, 197),
        Accent = RGB(36, 94, 219),
        AccentHover = RGB(61, 119, 232),
        AccentText = RGB(11, 63, 168),
        AccentInk = RGB(255, 255, 255),
        Text = RGB(26, 26, 26),
        TextMuted = RGB(77, 77, 77),
        TextDim = RGB(128, 128, 128),
        Knob = RGB(255, 255, 255),
        Danger = RGB(214, 64, 42),
        Success = RGB(60, 141, 47),
        Overlay = RGB(0, 0, 0),
        Glass = RGB(255, 255, 255),
        GlassStroke = RGB(36, 94, 219)
    }
}
local ThemeOrder = {
    "Dark",
    "Light",
    "Discord",
    "Dracula",
    "GitHub Dark",
    "Gruvbox Dark",
    "Halloween",
    "Rosé Pine",
    "Solarized Light",
    "Windows Vista",
    "Windows XP"
}
local ThemeSet = {}
for a, a in ipairs(ThemeOrder) do
    ThemeSet[a] = true
end
local ActiveTheme = {Name = "Dark", Colors = Themes.Dark}
local LanguageList = {
    "English",
    "Bahasa Indonesia",
    "Deutsch",
    "Español",
    "Filipino",
    "Français",
    "Polski",
    "Português",
    "Română",
    "Tiếng Việt",
    "Türkçe",
    "Русский",
    "Українська",
    "ไทย"
}
local Translations = {
    ["Welcome, %s"] = {
        ["Bahasa Indonesia"] = "Selamat datang, %s",
        Deutsch = "Willkommen, %s",
        ["Español"] = "Bienvenido, %s",
        Filipino = "Maligayang pagdating, %s",
        ["Français"] = "Bienvenue, %s",
        Polski = "Witaj, %s",
        ["Português"] = "Bem-vindo, %s",
        ["Română"] = "Bine ai venit, %s",
        ["Tiếng Việt"] = "Chào mừng, %s",
        ["Türkçe"] = "Hoş geldin, %s",
        ["Русский"] = "Добро пожаловать, %s",
        ["Українська"] = "Ласкаво просимо, %s",
        ["ไทย"] = "ยินดีต้อนรับ, %s"
    },
    Open = {
        ["Bahasa Indonesia"] = "Buka",
        Deutsch = "Öffnen",
        ["Español"] = "Abrir",
        Filipino = "Buksan",
        ["Français"] = "Ouvrir",
        Polski = "Otwórz",
        ["Português"] = "Abrir",
        ["Română"] = "Deschide",
        ["Tiếng Việt"] = "Mở",
        ["Türkçe"] = "Aç",
        ["Русский"] = "Открыть",
        ["Українська"] = "Відкрити",
        ["ไทย"] = "เปิด"
    },
    Close = {
        ["Bahasa Indonesia"] = "Tutup",
        Deutsch = "Schließen",
        ["Español"] = "Cerrar",
        Filipino = "Isara",
        ["Français"] = "Fermer",
        Polski = "Zamknij",
        ["Português"] = "Fechar",
        ["Română"] = "Închide",
        ["Tiếng Việt"] = "Đóng",
        ["Türkçe"] = "Kapat",
        ["Русский"] = "Закрыть",
        ["Українська"] = "Закрити",
        ["ไทย"] = "ปิด"
    },
    Tab = {
        ["Bahasa Indonesia"] = "Tab",
        Deutsch = "Tab",
        ["Español"] = "Pestaña",
        Filipino = "Tab",
        ["Français"] = "Onglet",
        Polski = "Karta",
        ["Português"] = "Aba",
        ["Română"] = "Filă",
        ["Tiếng Việt"] = "Thẻ",
        ["Türkçe"] = "Sekme",
        ["Русский"] = "Вкладка",
        ["Українська"] = "Вкладка",
        ["ไทย"] = "แท็บ"
    },
    Settings = {
        ["Bahasa Indonesia"] = "Pengaturan",
        Deutsch = "Einstellungen",
        ["Español"] = "Ajustes",
        Filipino = "Mga Setting",
        ["Français"] = "Paramètres",
        Polski = "Ustawienia",
        ["Português"] = "Configurações",
        ["Română"] = "Setări",
        ["Tiếng Việt"] = "Cài đặt",
        ["Türkçe"] = "Ayarlar",
        ["Русский"] = "Настройки",
        ["Українська"] = "Налаштування",
        ["ไทย"] = "การตั้งค่า"
    },
    Appearance = {
        ["Bahasa Indonesia"] = "Tampilan",
        Deutsch = "Darstellung",
        ["Español"] = "Apariencia",
        Filipino = "Hitsura",
        ["Français"] = "Apparence",
        Polski = "Wygląd",
        ["Português"] = "Aparência",
        ["Română"] = "Aspect",
        ["Tiếng Việt"] = "Giao diện",
        ["Türkçe"] = "Görünüm",
        ["Русский"] = "Внешний вид",
        ["Українська"] = "Зовнішній вигляд",
        ["ไทย"] = "รูปลักษณ์"
    },
    Performance = {
        ["Bahasa Indonesia"] = "Performa",
        Deutsch = "Leistung",
        ["Español"] = "Rendimiento",
        Filipino = "Performance",
        ["Français"] = "Performances",
        Polski = "Wydajność",
        ["Português"] = "Desempenho",
        ["Română"] = "Performanță",
        ["Tiếng Việt"] = "Hiệu suất",
        ["Türkçe"] = "Performans",
        ["Русский"] = "Производительность",
        ["Українська"] = "Продуктивність",
        ["ไทย"] = "ประสิทธิภาพ"
    },
    Interface = {
        ["Bahasa Indonesia"] = "Antarmuka",
        Deutsch = "Oberfläche",
        ["Español"] = "Interfaz",
        Filipino = "Interface",
        ["Français"] = "Interface",
        Polski = "Interfejs",
        ["Português"] = "Interface",
        ["Română"] = "Interfață",
        ["Tiếng Việt"] = "Giao diện",
        ["Türkçe"] = "Arayüz",
        ["Русский"] = "Интерфейс",
        ["Українська"] = "Інтерфейс",
        ["ไทย"] = "อินเทอร์เฟซ"
    },
    Theme = {
        ["Bahasa Indonesia"] = "Tema",
        Deutsch = "Design",
        ["Español"] = "Tema",
        Filipino = "Tema",
        ["Français"] = "Thème",
        Polski = "Motyw",
        ["Português"] = "Tema",
        ["Română"] = "Temă",
        ["Tiếng Việt"] = "Chủ đề",
        ["Türkçe"] = "Tema",
        ["Русский"] = "Тема",
        ["Українська"] = "Тема",
        ["ไทย"] = "ธีม"
    },
    Language = {
        ["Bahasa Indonesia"] = "Bahasa",
        Deutsch = "Sprache",
        ["Español"] = "Idioma",
        Filipino = "Wika",
        ["Français"] = "Langue",
        Polski = "Język",
        ["Português"] = "Idioma",
        ["Română"] = "Limbă",
        ["Tiếng Việt"] = "Ngôn ngữ",
        ["Türkçe"] = "Dil",
        ["Русский"] = "Язык",
        ["Українська"] = "Мова",
        ["ไทย"] = "ภาษา"
    },
    Dark = {
        ["Bahasa Indonesia"] = "Gelap",
        Deutsch = "Dunkel",
        ["Español"] = "Oscuro",
        Filipino = "Madilim",
        ["Français"] = "Sombre",
        Polski = "Ciemny",
        ["Português"] = "Escuro",
        ["Română"] = "Întunecat",
        ["Tiếng Việt"] = "Tối",
        ["Türkçe"] = "Koyu",
        ["Русский"] = "Тёмная",
        ["Українська"] = "Темна",
        ["ไทย"] = "มืด"
    },
    Light = {
        ["Bahasa Indonesia"] = "Terang",
        Deutsch = "Hell",
        ["Español"] = "Claro",
        Filipino = "Maliwanag",
        ["Français"] = "Clair",
        Polski = "Jasny",
        ["Português"] = "Claro",
        ["Română"] = "Luminos",
        ["Tiếng Việt"] = "Sáng",
        ["Türkçe"] = "Açık",
        ["Русский"] = "Светлая",
        ["Українська"] = "Світла",
        ["ไทย"] = "สว่าง"
    },
    ["Animation Mode"] = {
        ["Bahasa Indonesia"] = "Mode Animasi",
        Deutsch = "Animationsmodus",
        ["Español"] = "Modo de animación",
        Filipino = "Mode ng Animation",
        ["Français"] = "Mode d'animation",
        Polski = "Tryb animacji",
        ["Português"] = "Modo de animação",
        ["Română"] = "Mod animație",
        ["Tiếng Việt"] = "Chế độ hoạt ảnh",
        ["Türkçe"] = "Animasyon Modu",
        ["Русский"] = "Режим анимации",
        ["Українська"] = "Режим анімації",
        ["ไทย"] = "โหมดแอนิเมชัน"
    },
    Smooth = {
        ["Bahasa Indonesia"] = "Halus",
        Deutsch = "Flüssig",
        ["Español"] = "Suave",
        Filipino = "Makinis",
        ["Français"] = "Fluide",
        Polski = "Płynny",
        ["Português"] = "Suave",
        ["Română"] = "Fluid",
        ["Tiếng Việt"] = "Mượt",
        ["Türkçe"] = "Akıcı",
        ["Русский"] = "Плавный",
        ["Українська"] = "Плавний",
        ["ไทย"] = "ลื่นไหล"
    },
    Basic = {
        ["Bahasa Indonesia"] = "Dasar",
        Deutsch = "Einfach",
        ["Español"] = "Básico",
        Filipino = "Basic",
        ["Français"] = "Basique",
        Polski = "Podstawowy",
        ["Português"] = "Básico",
        ["Română"] = "De bază",
        ["Tiếng Việt"] = "Cơ bản",
        ["Türkçe"] = "Temel",
        ["Русский"] = "Базовый",
        ["Українська"] = "Базовий",
        ["ไทย"] = "พื้นฐาน"
    },
    ["Smooth uses animated transitions. Basic makes everything instant to save CPU and memory."] = {
        ["Bahasa Indonesia"] = "Halus menggunakan transisi animasi. Dasar membuat semuanya instan untuk menghemat CPU dan memori.",
        Deutsch = "Flüssig nutzt animierte Übergänge. Einfach macht alles sofort, um CPU und Speicher zu sparen.",
        ["Español"] = "Suave usa transiciones animadas. Básico hace todo instantáneo para ahorrar CPU y memoria.",
        Filipino = "Gumagamit ang Makinis ng mga animated na transition. Ginagawang instant ng Basic ang lahat para makatipid sa CPU at memorya.",
        ["Français"] = "Fluide utilise des transitions animées. Basique rend tout instantané pour économiser le processeur et la mémoire.",
        Polski = "Płynny używa animowanych przejść. Podstawowy sprawia, że wszystko dzieje się natychmiast, oszczędzając procesor i pamięć.",
        ["Português"] = "Suave usa transições animadas. Básico torna tudo instantâneo para economizar CPU e memória.",
        ["Română"] = "Fluid folosește tranziții animate. De bază face totul instantaneu pentru a economisi CPU și memorie.",
        ["Tiếng Việt"] = "Mượt dùng hiệu ứng chuyển động. Cơ bản hiển thị tức thì để tiết kiệm CPU và bộ nhớ.",
        ["Türkçe"] = "Akıcı, animasyonlu geçişler kullanır. Temel, CPU ve bellek tasarrufu için her şeyi anında yapar.",
        ["Русский"] = "Плавный использует анимированные переходы. Базовый делает всё мгновенным, чтобы экономить процессор и память.",
        ["Українська"] = "Плавний використовує анімовані переходи. Базовий робить усе миттєвим, щоб заощадити процесор і пам'ять.",
        ["ไทย"] = "ลื่นไหลใช้การเปลี่ยนแบบเคลื่อนไหว ส่วนพื้นฐานจะแสดงผลทันทีเพื่อประหยัด CPU และหน่วยความจำ"
    },
    ["Show Notifications"] = {
        ["Bahasa Indonesia"] = "Tampilkan Notifikasi",
        Deutsch = "Benachrichtigungen anzeigen",
        ["Español"] = "Mostrar notificaciones",
        Filipino = "Ipakita ang mga Notification",
        ["Français"] = "Afficher les notifications",
        Polski = "Pokazuj powiadomienia",
        ["Português"] = "Mostrar notificações",
        ["Română"] = "Arată notificările",
        ["Tiếng Việt"] = "Hiện thông báo",
        ["Türkçe"] = "Bildirimleri Göster",
        ["Русский"] = "Показывать уведомления",
        ["Українська"] = "Показувати сповіщення",
        ["ไทย"] = "แสดงการแจ้งเตือน"
    },
    ["Show Quests"] = {
        ["Bahasa Indonesia"] = "Tampilkan Misi",
        Deutsch = "Aufgaben anzeigen",
        ["Español"] = "Mostrar misiones",
        Filipino = "Ipakita ang mga Quest",
        ["Français"] = "Afficher les quêtes",
        Polski = "Pokazuj zadania",
        ["Português"] = "Mostrar missões",
        ["Română"] = "Arată misiunile",
        ["Tiếng Việt"] = "Hiện nhiệm vụ",
        ["Türkçe"] = "Görevleri Göster",
        ["Русский"] = "Показывать задания",
        ["Українська"] = "Показувати завдання",
        ["ไทย"] = "แสดงภารกิจ"
    },
    ["Interface Scale"] = {
        ["Bahasa Indonesia"] = "Skala Antarmuka",
        Deutsch = "Oberflächenskalierung",
        ["Español"] = "Escala de la interfaz",
        Filipino = "Laki ng Interface",
        ["Français"] = "Échelle de l'interface",
        Polski = "Skala interfejsu",
        ["Português"] = "Escala da interface",
        ["Română"] = "Scara interfeței",
        ["Tiếng Việt"] = "Tỉ lệ giao diện",
        ["Türkçe"] = "Arayüz Ölçeği",
        ["Русский"] = "Масштаб интерфейса",
        ["Українська"] = "Масштаб інтерфейсу",
        ["ไทย"] = "ขนาดอินเทอร์เฟซ"
    },
    ["Multiplies the automatic screen scale. It is applied when you release the slider."] = {
        ["Bahasa Indonesia"] = "Mengalikan skala layar otomatis. Diterapkan saat kamu melepas slider.",
        Deutsch = "Multipliziert die automatische Bildschirmskalierung. Wird beim Loslassen des Schiebereglers angewendet.",
        ["Español"] = "Multiplica la escala automática de la pantalla. Se aplica al soltar el slider.",
        Filipino = "Pinaparami nito ang awtomatikong scale ng screen. Ilalapat ito kapag binitawan mo ang slider.",
        ["Français"] = "Multiplie l'échelle automatique de l'écran. Elle s'applique lorsque vous relâchez le curseur.",
        Polski = "Mnoży automatyczną skalę ekranu. Zostaje zastosowana po puszczeniu suwaka.",
        ["Português"] = "Multiplica a escala automática da tela. É aplicada ao soltar o controle deslizante.",
        ["Română"] = "Înmulțește scara automată a ecranului. Se aplică atunci când eliberezi glisorul.",
        ["Tiếng Việt"] = "Nhân với tỉ lệ màn hình tự động. Được áp dụng khi bạn thả thanh trượt.",
        ["Türkçe"] = "Otomatik ekran ölçeğiyle çarpılır. Kaydırıcıyı bıraktığında uygulanır.",
        ["Русский"] = "Умножает автоматический масштаб экрана. Применяется, когда вы отпускаете ползунок.",
        ["Українська"] = "Множить автоматичний масштаб екрана. Застосовується, коли ви відпускаєте повзунок.",
        ["ไทย"] = "คูณกับขนาดหน้าจออัตโนมัติ จะมีผลเมื่อคุณปล่อยแถบเลื่อน"
    },
    Configuration = {
        ["Bahasa Indonesia"] = "Konfigurasi",
        Deutsch = "Konfiguration",
        ["Español"] = "Configuración",
        Filipino = "Configuration",
        ["Français"] = "Configuration",
        Polski = "Konfiguracja",
        ["Português"] = "Configuração",
        ["Română"] = "Configurație",
        ["Tiếng Việt"] = "Cấu hình",
        ["Türkçe"] = "Yapılandırma",
        ["Русский"] = "Конфигурация",
        ["Українська"] = "Конфігурація",
        ["ไทย"] = "การกำหนดค่า"
    },
    ["Save Configuration"] = {
        ["Bahasa Indonesia"] = "Simpan Konfigurasi",
        Deutsch = "Konfiguration speichern",
        ["Español"] = "Guardar configuración",
        Filipino = "I-save ang Configuration",
        ["Français"] = "Enregistrer la configuration",
        Polski = "Zapisz konfigurację",
        ["Português"] = "Salvar configuração",
        ["Română"] = "Salvează configurația",
        ["Tiếng Việt"] = "Lưu cấu hình",
        ["Türkçe"] = "Yapılandırmayı Kaydet",
        ["Русский"] = "Сохранить конфигурацию",
        ["Українська"] = "Зберегти конфігурацію",
        ["ไทย"] = "บันทึกการกำหนดค่า"
    },
    ["Export Configuration"] = {
        ["Bahasa Indonesia"] = "Ekspor Konfigurasi",
        Deutsch = "Konfiguration exportieren",
        ["Español"] = "Exportar configuración",
        Filipino = "I-export ang Configuration",
        ["Français"] = "Exporter la configuration",
        Polski = "Eksportuj konfigurację",
        ["Português"] = "Exportar configuração",
        ["Română"] = "Exportă configurația",
        ["Tiếng Việt"] = "Xuất cấu hình",
        ["Türkçe"] = "Yapılandırmayı Dışa Aktar",
        ["Русский"] = "Экспорт конфигурации",
        ["Українська"] = "Експорт конфігурації",
        ["ไทย"] = "ส่งออกการกำหนดค่า"
    },
    ["Import Configuration"] = {
        ["Bahasa Indonesia"] = "Impor Konfigurasi",
        Deutsch = "Konfiguration importieren",
        ["Español"] = "Importar configuración",
        Filipino = "I-import ang Configuration",
        ["Français"] = "Importer la configuration",
        Polski = "Importuj konfigurację",
        ["Português"] = "Importar configuração",
        ["Română"] = "Importă configurația",
        ["Tiếng Việt"] = "Nhập cấu hình",
        ["Türkçe"] = "Yapılandırmayı İçe Aktar",
        ["Русский"] = "Импорт конфигурации",
        ["Українська"] = "Імпорт конфігурації",
        ["ไทย"] = "นำเข้าการกำหนดค่า"
    },
    ["Paste a configuration here"] = {
        ["Bahasa Indonesia"] = "Tempel konfigurasi di sini",
        Deutsch = "Konfiguration hier einfügen",
        ["Español"] = "Pega una configuración aquí",
        Filipino = "I-paste dito ang configuration",
        ["Français"] = "Collez une configuration ici",
        Polski = "Wklej tutaj konfigurację",
        ["Português"] = "Cole uma configuração aqui",
        ["Română"] = "Lipește o configurație aici",
        ["Tiếng Việt"] = "Dán cấu hình vào đây",
        ["Türkçe"] = "Yapılandırmayı buraya yapıştır",
        ["Русский"] = "Вставьте конфигурацию сюда",
        ["Українська"] = "Вставте конфігурацію сюди",
        ["ไทย"] = "วางการกำหนดค่าที่นี่"
    },
    ["Load Configuration"] = {
        ["Bahasa Indonesia"] = "Muat Konfigurasi",
        Deutsch = "Konfiguration laden",
        ["Español"] = "Cargar configuración",
        Filipino = "I-load ang Configuration",
        ["Français"] = "Charger la configuration",
        Polski = "Wczytaj konfigurację",
        ["Português"] = "Carregar configuração",
        ["Română"] = "Încarcă configurația",
        ["Tiếng Việt"] = "Tải cấu hình",
        ["Türkçe"] = "Yapılandırmayı Yükle",
        ["Русский"] = "Загрузить конфигурацию",
        ["Українська"] = "Завантажити конфігурацію",
        ["ไทย"] = "โหลดการกำหนดค่า"
    },
    ["Configuration Manager"] = {
        ["Bahasa Indonesia"] = "Manajer Konfigurasi",
        Deutsch = "Konfigurationsmanager",
        ["Español"] = "Gestor de configuración",
        Filipino = "Configuration Manager",
        ["Français"] = "Gestionnaire de configuration",
        Polski = "Menedżer konfiguracji",
        ["Português"] = "Gerenciador de configuração",
        ["Română"] = "Manager de configurație",
        ["Tiếng Việt"] = "Trình quản lý cấu hình",
        ["Türkçe"] = "Yapılandırma Yöneticisi",
        ["Русский"] = "Менеджер конфигурации",
        ["Українська"] = "Менеджер конфігурації",
        ["ไทย"] = "ตัวจัดการการกำหนดค่า"
    },
    ["The saved configuration from a previous session has been loaded correctly."] = {
        ["Bahasa Indonesia"] = "Konfigurasi tersimpan dari sesi sebelumnya berhasil dimuat.",
        Deutsch = "Die gespeicherte Konfiguration der letzten Sitzung wurde erfolgreich geladen.",
        ["Español"] = "La configuración guardada de una sesión anterior se cargó correctamente.",
        Filipino = "Matagumpay na na-load ang naka-save na configuration mula sa nakaraang session.",
        ["Français"] = "La configuration enregistrée lors d'une session précédente a été chargée correctement.",
        Polski = "Zapisana konfiguracja z poprzedniej sesji została poprawnie wczytana.",
        ["Português"] = "A configuração salva de uma sessão anterior foi carregada corretamente.",
        ["Română"] = "Configurația salvată dintr-o sesiune anterioară a fost încărcată corect.",
        ["Tiếng Việt"] = "Đã tải thành công cấu hình đã lưu từ phiên trước.",
        ["Türkçe"] = "Önceki oturumdan kaydedilen yapılandırma başarıyla yüklendi.",
        ["Русский"] = "Сохранённая конфигурация из прошлой сессии успешно загружена.",
        ["Українська"] = "Збережену конфігурацію з попередньої сесії успішно завантажено.",
        ["ไทย"] = "โหลดการกำหนดค่าที่บันทึกไว้จากเซสชันก่อนหน้าเรียบร้อยแล้ว"
    },
    ["Remember that the configuration is saved for future sessions."] = {
        ["Bahasa Indonesia"] = "Ingat, konfigurasi disimpan untuk sesi berikutnya.",
        Deutsch = "Denk daran: Die Konfiguration wird für zukünftige Sitzungen gespeichert.",
        ["Español"] = "Recuerda que la configuración se guarda para futuras sesiones.",
        Filipino = "Tandaan na naka-save ang configuration para sa mga susunod na session.",
        ["Français"] = "N'oubliez pas que la configuration est enregistrée pour les prochaines sessions.",
        Polski = "Pamiętaj, że konfiguracja jest zapisywana na kolejne sesje.",
        ["Português"] = "Lembre-se de que a configuração é salva para as próximas sessões.",
        ["Română"] = "Ține minte că configurația este salvată pentru sesiunile viitoare.",
        ["Tiếng Việt"] = "Hãy nhớ rằng cấu hình sẽ được lưu cho các phiên sau.",
        ["Türkçe"] = "Yapılandırmanın sonraki oturumlar için kaydedildiğini unutma.",
        ["Русский"] = "Помните, что конфигурация сохраняется для следующих сессий.",
        ["Українська"] = "Пам'ятайте, що конфігурація зберігається для наступних сесій.",
        ["ไทย"] = "การกำหนดค่าจะถูกบันทึกไว้สำหรับเซสชันถัดไป"
    },
    ["Configuration saved."] = {
        ["Bahasa Indonesia"] = "Konfigurasi disimpan.",
        Deutsch = "Konfiguration gespeichert.",
        ["Español"] = "Configuración guardada.",
        Filipino = "Na-save ang configuration.",
        ["Français"] = "Configuration enregistrée.",
        Polski = "Konfiguracja zapisana.",
        ["Português"] = "Configuração salva.",
        ["Română"] = "Configurație salvată.",
        ["Tiếng Việt"] = "Đã lưu cấu hình.",
        ["Türkçe"] = "Yapılandırma kaydedildi.",
        ["Русский"] = "Конфигурация сохранена.",
        ["Українська"] = "Конфігурацію збережено.",
        ["ไทย"] = "บันทึกการกำหนดค่าแล้ว"
    },
    ["Configuration loaded and applied."] = {
        ["Bahasa Indonesia"] = "Konfigurasi dimuat dan diterapkan.",
        Deutsch = "Konfiguration geladen und angewendet.",
        ["Español"] = "Configuración cargada y aplicada.",
        Filipino = "Na-load at nailapat ang configuration.",
        ["Français"] = "Configuration chargée et appliquée.",
        Polski = "Konfiguracja wczytana i zastosowana.",
        ["Português"] = "Configuração carregada e aplicada.",
        ["Română"] = "Configurație încărcată și aplicată.",
        ["Tiếng Việt"] = "Đã tải và áp dụng cấu hình.",
        ["Türkçe"] = "Yapılandırma yüklendi ve uygulandı.",
        ["Русский"] = "Конфигурация загружена и применена.",
        ["Українська"] = "Конфігурацію завантажено та застосовано.",
        ["ไทย"] = "โหลดและใช้การกำหนดค่าแล้ว"
    },
    ["Invalid configuration."] = {
        ["Bahasa Indonesia"] = "Konfigurasi tidak valid.",
        Deutsch = "Ungültige Konfiguration.",
        ["Español"] = "Configuración inválida.",
        Filipino = "Hindi wasto ang configuration.",
        ["Français"] = "Configuration invalide.",
        Polski = "Nieprawidłowa konfiguracja.",
        ["Português"] = "Configuração inválida.",
        ["Română"] = "Configurație invalidă.",
        ["Tiếng Việt"] = "Cấu hình không hợp lệ.",
        ["Türkçe"] = "Geçersiz yapılandırma.",
        ["Русский"] = "Неверная конфигурация.",
        ["Українська"] = "Недійсна конфігурація.",
        ["ไทย"] = "การกำหนดค่าไม่ถูกต้อง"
    },
    ["Configuration copied to the clipboard."] = {
        ["Bahasa Indonesia"] = "Konfigurasi disalin ke papan klip.",
        Deutsch = "Konfiguration in die Zwischenablage kopiert.",
        ["Español"] = "Configuración copiada al portapapeles.",
        Filipino = "Nakopya ang configuration sa clipboard.",
        ["Français"] = "Configuration copiée dans le presse-papiers.",
        Polski = "Konfiguracja skopiowana do schowka.",
        ["Português"] = "Configuração copiada para a área de transferência.",
        ["Română"] = "Configurație copiată în clipboard.",
        ["Tiếng Việt"] = "Đã sao chép cấu hình vào bộ nhớ tạm.",
        ["Türkçe"] = "Yapılandırma panoya kopyalandı.",
        ["Русский"] = "Конфигурация скопирована в буфер обмена.",
        ["Українська"] = "Конфігурацію скопійовано в буфер обміну.",
        ["ไทย"] = "คัดลอกการกำหนดค่าไปยังคลิปบอร์ดแล้ว"
    },
    ["Your executor does not support the clipboard."] = {
        ["Bahasa Indonesia"] = "Executor kamu tidak mendukung papan klip.",
        Deutsch = "Dein Executor unterstützt die Zwischenablage nicht.",
        ["Español"] = "Tu executor no soporta el portapapeles.",
        Filipino = "Hindi sinusuportahan ng iyong executor ang clipboard.",
        ["Français"] = "Votre executor ne prend pas en charge le presse-papiers.",
        Polski = "Twój executor nie obsługuje schowka.",
        ["Português"] = "Seu executor não suporta a área de transferência.",
        ["Română"] = "Executorul tău nu suportă clipboard-ul.",
        ["Tiếng Việt"] = "Executor của bạn không hỗ trợ bộ nhớ tạm.",
        ["Türkçe"] = "Executor'ın panoyu desteklemiyor.",
        ["Русский"] = "Ваш executor не поддерживает буфер обмена.",
        ["Українська"] = "Ваш executor не підтримує буфер обміну.",
        ["ไทย"] = "Executor ของคุณไม่รองรับคลิปบอร์ด"
    },
    ["Select a Key"] = {
        ["Bahasa Indonesia"] = "Pilih tombol",
        Deutsch = "Taste wählen",
        ["Español"] = "Elige una tecla",
        Filipino = "Pumili ng key",
        ["Français"] = "Choisissez une touche",
        Polski = "Wybierz klawisz",
        ["Português"] = "Escolha uma tecla",
        ["Română"] = "Alege o tastă",
        ["Tiếng Việt"] = "Chọn một phím",
        ["Türkçe"] = "Bir tuş seç",
        ["Русский"] = "Выберите клавишу",
        ["Українська"] = "Оберіть клавішу",
        ["ไทย"] = "เลือกปุ่ม"
    },
    ["Select an option"] = {
        ["Bahasa Indonesia"] = "Pilih opsi",
        Deutsch = "Option wählen",
        ["Español"] = "Elige una opción",
        Filipino = "Pumili ng opsyon",
        ["Français"] = "Choisissez une option",
        Polski = "Wybierz opcję",
        ["Português"] = "Escolha uma opção",
        ["Română"] = "Alege o opțiune",
        ["Tiếng Việt"] = "Chọn một tùy chọn",
        ["Türkçe"] = "Bir seçenek seç",
        ["Русский"] = "Выберите вариант",
        ["Українська"] = "Оберіть варіант",
        ["ไทย"] = "เลือกตัวเลือก"
    },
    ["Select options"] = {
        ["Bahasa Indonesia"] = "Pilih beberapa opsi",
        Deutsch = "Optionen wählen",
        ["Español"] = "Elige opciones",
        Filipino = "Pumili ng mga opsyon",
        ["Français"] = "Choisissez des options",
        Polski = "Wybierz opcje",
        ["Português"] = "Escolha opções",
        ["Română"] = "Alege opțiuni",
        ["Tiếng Việt"] = "Chọn các tùy chọn",
        ["Türkçe"] = "Seçenekleri seç",
        ["Русский"] = "Выберите варианты",
        ["Українська"] = "Оберіть варіанти",
        ["ไทย"] = "เลือกหลายตัวเลือก"
    },
    ["An option selected"] = {
        ["Bahasa Indonesia"] = "Satu opsi dipilih",
        Deutsch = "Eine Option ausgewählt",
        ["Español"] = "Una opción seleccionada",
        Filipino = "Isang opsyon ang napili",
        ["Français"] = "Une option sélectionnée",
        Polski = "Wybrano jedną opcję",
        ["Português"] = "Uma opção selecionada",
        ["Română"] = "O opțiune selectată",
        ["Tiếng Việt"] = "Đã chọn một tùy chọn",
        ["Türkçe"] = "Bir seçenek seçildi",
        ["Русский"] = "Выбран один вариант",
        ["Українська"] = "Обрано один варіант",
        ["ไทย"] = "เลือกแล้ว 1 ตัวเลือก"
    },
    ["Options selected"] = {
        ["Bahasa Indonesia"] = "Beberapa opsi dipilih",
        Deutsch = "Optionen ausgewählt",
        ["Español"] = "Opciones seleccionadas",
        Filipino = "Mga napiling opsyon",
        ["Français"] = "Options sélectionnées",
        Polski = "Wybrano opcje",
        ["Português"] = "Opções selecionadas",
        ["Română"] = "Opțiuni selectate",
        ["Tiếng Việt"] = "Đã chọn nhiều tùy chọn",
        ["Türkçe"] = "Seçenekler seçildi",
        ["Русский"] = "Выбрано несколько вариантов",
        ["Українська"] = "Обрано кілька варіантів",
        ["ไทย"] = "เลือกหลายตัวเลือกแล้ว"
    },
    ["All options selected"] = {
        ["Bahasa Indonesia"] = "Semua opsi dipilih",
        Deutsch = "Alle Optionen ausgewählt",
        ["Español"] = "Todas las opciones seleccionadas",
        Filipino = "Napili ang lahat ng opsyon",
        ["Français"] = "Toutes les options sélectionnées",
        Polski = "Wybrano wszystkie opcje",
        ["Português"] = "Todas as opções selecionadas",
        ["Română"] = "Toate opțiunile selectate",
        ["Tiếng Việt"] = "Đã chọn tất cả",
        ["Türkçe"] = "Tüm seçenekler seçildi",
        ["Русский"] = "Выбраны все варианты",
        ["Українська"] = "Обрано всі варіанти",
        ["ไทย"] = "เลือกทั้งหมดแล้ว"
    },
    ["Turn All"] = {
        ["Bahasa Indonesia"] = "Pilih semua",
        Deutsch = "Alle auswählen",
        ["Español"] = "Activar todo",
        Filipino = "I-on lahat",
        ["Français"] = "Tout activer",
        Polski = "Zaznacz wszystko",
        ["Português"] = "Ativar tudo",
        ["Română"] = "Selectează tot",
        ["Tiếng Việt"] = "Chọn tất cả",
        ["Türkçe"] = "Tümünü seç",
        ["Русский"] = "Выбрать все",
        ["Українська"] = "Вибрати все",
        ["ไทย"] = "เลือกทั้งหมด"
    },
    ["Search..."] = {
        ["Bahasa Indonesia"] = "Cari...",
        Deutsch = "Suchen...",
        ["Español"] = "Buscar...",
        Filipino = "Maghanap...",
        ["Français"] = "Rechercher...",
        Polski = "Szukaj...",
        ["Português"] = "Pesquisar...",
        ["Română"] = "Caută...",
        ["Tiếng Việt"] = "Tìm kiếm...",
        ["Türkçe"] = "Ara...",
        ["Русский"] = "Поиск...",
        ["Українська"] = "Пошук...",
        ["ไทย"] = "ค้นหา..."
    },
    ["Disabled (%s)"] = {
        ["Bahasa Indonesia"] = "Dinonaktifkan (%s)",
        Deutsch = "Deaktiviert (%s)",
        ["Español"] = "Desactivado (%s)",
        Filipino = "Naka-disable (%s)",
        ["Français"] = "Désactivé (%s)",
        Polski = "Wyłączone (%s)",
        ["Português"] = "Desativado (%s)",
        ["Română"] = "Dezactivat (%s)",
        ["Tiếng Việt"] = "Đã tắt (%s)",
        ["Türkçe"] = "Devre dışı (%s)",
        ["Русский"] = "Отключено (%s)",
        ["Українська"] = "Вимкнено (%s)",
        ["ไทย"] = "ปิดใช้งาน (%s)"
    },
    Disabled = {
        ["Bahasa Indonesia"] = "Dinonaktifkan",
        Deutsch = "Deaktiviert",
        ["Español"] = "Desactivado",
        Filipino = "Naka-disable",
        ["Français"] = "Désactivé",
        Polski = "Wyłączone",
        ["Português"] = "Desativado",
        ["Română"] = "Dezactivat",
        ["Tiếng Việt"] = "Đã tắt",
        ["Türkçe"] = "Devre dışı",
        ["Русский"] = "Отключено",
        ["Українська"] = "Вимкнено",
        ["ไทย"] = "ปิดใช้งาน"
    },
    ["Premium only"] = {
        ["Bahasa Indonesia"] = "Khusus Premium",
        Deutsch = "Nur Premium",
        ["Español"] = "Solo Premium",
        Filipino = "Premium lang",
        ["Français"] = "Premium uniquement",
        Polski = "Tylko Premium",
        ["Português"] = "Apenas Premium",
        ["Română"] = "Doar Premium",
        ["Tiếng Việt"] = "Chỉ dành cho Premium",
        ["Türkçe"] = "Yalnızca Premium",
        ["Русский"] = "Только Premium",
        ["Українська"] = "Лише Premium",
        ["ไทย"] = "เฉพาะ Premium"
    },
    Quests = {
        ["Bahasa Indonesia"] = "Misi",
        Deutsch = "Aufgaben",
        ["Español"] = "Misiones",
        Filipino = "Mga Quest",
        ["Français"] = "Quêtes",
        Polski = "Zadania",
        ["Português"] = "Missões",
        ["Română"] = "Misiuni",
        ["Tiếng Việt"] = "Nhiệm vụ",
        ["Türkçe"] = "Görevler",
        ["Русский"] = "Задания",
        ["Українська"] = "Завдання",
        ["ไทย"] = "ภารกิจ"
    },
    Cancel = {
        ["Bahasa Indonesia"] = "Batal",
        Deutsch = "Abbrechen",
        ["Español"] = "Cancelar",
        Filipino = "Kanselahin",
        ["Français"] = "Annuler",
        Polski = "Anuluj",
        ["Português"] = "Cancelar",
        ["Română"] = "Anulează",
        ["Tiếng Việt"] = "Hủy",
        ["Türkçe"] = "İptal",
        ["Русский"] = "Отмена",
        ["Українська"] = "Скасувати",
        ["ไทย"] = "ยกเลิก"
    },
    ["Close ZapHub?"] = {
        ["Bahasa Indonesia"] = "Tutup ZapHub?",
        Deutsch = "ZapHub schließen?",
        ["Español"] = "¿Cerrar ZapHub?",
        Filipino = "Isara ang ZapHub?",
        ["Français"] = "Fermer ZapHub ?",
        Polski = "Zamknąć ZapHub?",
        ["Português"] = "Fechar o ZapHub?",
        ["Română"] = "Închizi ZapHub?",
        ["Tiếng Việt"] = "Đóng ZapHub?",
        ["Türkçe"] = "ZapHub kapatılsın mı?",
        ["Русский"] = "Закрыть ZapHub?",
        ["Українська"] = "Закрити ZapHub?",
        ["ไทย"] = "ปิด ZapHub ไหม?"
    },
    ["All running functions and loops will be stopped immediately. To reopen it, re-execute your script."] = {
        ["Bahasa Indonesia"] = "Semua fungsi dan loop yang berjalan akan langsung dihentikan. Untuk membukanya lagi, jalankan ulang skrip kamu.",
        Deutsch = "Alle laufenden Funktionen und Schleifen werden sofort beendet. Um es erneut zu öffnen, führe dein Skript noch einmal aus.",
        ["Español"] = "Todas las funciones y bucles en ejecución se detendrán de inmediato. Para volver a abrirlo, ejecuta tu script de nuevo.",
        Filipino = "Agad na hihinto ang lahat ng tumatakbong function at loop. Para buksan ulit, i-execute muli ang iyong script.",
        ["Français"] = "Toutes les fonctions et boucles en cours seront arrêtées immédiatement. Pour le rouvrir, relancez votre script.",
        Polski = "Wszystkie działające funkcje i pętle zostaną natychmiast zatrzymane. Aby otworzyć ponownie, uruchom skrypt jeszcze raz.",
        ["Português"] = "Todas as funções e loops em execução serão interrompidos imediatamente. Para reabrir, execute seu script novamente.",
        ["Română"] = "Toate funcțiile și buclele active vor fi oprite imediat. Pentru a-l redeschide, rulează din nou scriptul.",
        ["Tiếng Việt"] = "Tất cả chức năng và vòng lặp đang chạy sẽ dừng ngay lập tức. Để mở lại, hãy chạy lại script của bạn.",
        ["Türkçe"] = "Çalışan tüm fonksiyonlar ve döngüler hemen durdurulacak. Yeniden açmak için scriptini tekrar çalıştır.",
        ["Русский"] = "Все запущенные функции и циклы будут немедленно остановлены. Чтобы открыть снова, перезапустите скрипт.",
        ["Українська"] = "Усі запущені функції та цикли буде негайно зупинено. Щоб відкрити знову, перезапустіть скрипт.",
        ["ไทย"] = "ฟังก์ชันและลูปที่กำลังทำงานทั้งหมดจะหยุดทันที หากต้องการเปิดอีกครั้ง ให้รันสคริปต์ใหม่"
    },
    ["Closing ZapHub"] = {
        ["Bahasa Indonesia"] = "Menutup ZapHub",
        Deutsch = "ZapHub wird geschlossen",
        ["Español"] = "Cerrando ZapHub",
        Filipino = "Isinasara ang ZapHub",
        ["Français"] = "Fermeture de ZapHub",
        Polski = "Zamykanie ZapHub",
        ["Português"] = "Fechando o ZapHub",
        ["Română"] = "Se închide ZapHub",
        ["Tiếng Việt"] = "Đang đóng ZapHub",
        ["Türkçe"] = "ZapHub kapatılıyor",
        ["Русский"] = "Закрытие ZapHub",
        ["Українська"] = "Закриття ZapHub",
        ["ไทย"] = "กำลังปิด ZapHub"
    },
    ["ZapHub is closing. All running functions and loops will be stopped immediately. To reopen it, re-execute your script."] = {
        ["Bahasa Indonesia"] = "ZapHub sedang ditutup. Semua fungsi dan loop yang berjalan akan langsung dihentikan. Untuk membukanya lagi, jalankan ulang skrip kamu.",
        Deutsch = "ZapHub wird geschlossen. Alle laufenden Funktionen und Schleifen werden sofort beendet. Um es erneut zu öffnen, führe dein Skript noch einmal aus.",
        ["Español"] = "ZapHub se está cerrando. Todas las funciones y bucles en ejecución se detendrán de inmediato. Para volver a abrirlo, ejecuta tu script de nuevo.",
        Filipino = "Isinasara na ang ZapHub. Agad na hihinto ang lahat ng tumatakbong function at loop. Para buksan ulit, i-execute muli ang iyong script.",
        ["Français"] = "ZapHub se ferme. Toutes les fonctions et boucles en cours seront arrêtées immédiatement. Pour le rouvrir, relancez votre script.",
        Polski = "ZapHub się zamyka. Wszystkie działające funkcje i pętle zostaną natychmiast zatrzymane. Aby otworzyć ponownie, uruchom skrypt jeszcze raz.",
        ["Português"] = "O ZapHub está fechando. Todas as funções e loops em execução serão interrompidos imediatamente. Para reabrir, execute seu script novamente.",
        ["Română"] = "ZapHub se închide. Toate funcțiile și buclele active vor fi oprite imediat. Pentru a-l redeschide, rulează din nou scriptul.",
        ["Tiếng Việt"] = "ZapHub đang đóng. Tất cả chức năng và vòng lặp đang chạy sẽ dừng ngay lập tức. Để mở lại, hãy chạy lại script của bạn.",
        ["Türkçe"] = "ZapHub kapanıyor. Çalışan tüm fonksiyonlar ve döngüler hemen durdurulacak. Yeniden açmak için scriptini tekrar çalıştır.",
        ["Русский"] = "ZapHub закрывается. Все запущенные функции и циклы будут немедленно остановлены. Чтобы открыть снова, перезапустите скрипт.",
        ["Українська"] = "ZapHub закривається. Усі запущені функції та цикли буде негайно зупинено. Щоб відкрити знову, перезапустіть скрипт.",
        ["ไทย"] = "ZapHub กำลังปิด ฟังก์ชันและลูปที่กำลังทำงานทั้งหมดจะหยุดทันที หากต้องการเปิดอีกครั้ง ให้รันสคริปต์ใหม่"
    },
    ["Key System"] = {
        ["Bahasa Indonesia"] = "Sistem Kunci",
        Deutsch = "Schlüsselsystem",
        ["Español"] = "Sistema de claves",
        Filipino = "Key System",
        ["Français"] = "Système de clés",
        Polski = "System kluczy",
        ["Português"] = "Sistema de chaves",
        ["Română"] = "Sistem de chei",
        ["Tiếng Việt"] = "Hệ thống key",
        ["Türkçe"] = "Anahtar Sistemi",
        ["Русский"] = "Система ключей",
        ["Українська"] = "Система ключів",
        ["ไทย"] = "ระบบคีย์"
    },
    ["Paste your key here"] = {
        ["Bahasa Indonesia"] = "Tempel key kamu di sini",
        Deutsch = "Füge deinen Schlüssel hier ein",
        ["Español"] = "Pega tu clave aquí",
        Filipino = "I-paste dito ang iyong key",
        ["Français"] = "Collez votre clé ici",
        Polski = "Wklej tutaj swój klucz",
        ["Português"] = "Cole sua chave aqui",
        ["Română"] = "Lipește cheia aici",
        ["Tiếng Việt"] = "Dán key của bạn vào đây",
        ["Türkçe"] = "Anahtarını buraya yapıştır",
        ["Русский"] = "Вставьте ключ сюда",
        ["Українська"] = "Вставте ключ сюди",
        ["ไทย"] = "วางคีย์ของคุณที่นี่"
    },
    ["Copy Key Link"] = {
        ["Bahasa Indonesia"] = "Salin Link Key",
        Deutsch = "Schlüssel-Link kopieren",
        ["Español"] = "Copiar enlace de clave",
        Filipino = "Kopyahin ang Key Link",
        ["Français"] = "Copier le lien de la clé",
        Polski = "Kopiuj link do klucza",
        ["Português"] = "Copiar link da chave",
        ["Română"] = "Copiază linkul cheii",
        ["Tiếng Việt"] = "Sao chép link key",
        ["Türkçe"] = "Anahtar Bağlantısını Kopyala",
        ["Русский"] = "Скопировать ссылку на ключ",
        ["Українська"] = "Скопіювати посилання на ключ",
        ["ไทย"] = "คัดลอกลิงก์คีย์"
    },
    ["Check Key"] = {
        ["Bahasa Indonesia"] = "Cek Key",
        Deutsch = "Schlüssel prüfen",
        ["Español"] = "Verificar clave",
        Filipino = "Suriin ang Key",
        ["Français"] = "Vérifier la clé",
        Polski = "Sprawdź klucz",
        ["Português"] = "Verificar chave",
        ["Română"] = "Verifică cheia",
        ["Tiếng Việt"] = "Kiểm tra key",
        ["Türkçe"] = "Anahtarı Kontrol Et",
        ["Русский"] = "Проверить ключ",
        ["Українська"] = "Перевірити ключ",
        ["ไทย"] = "ตรวจสอบคีย์"
    },
    ["Checking..."] = {
        ["Bahasa Indonesia"] = "Memeriksa...",
        Deutsch = "Wird geprüft...",
        ["Español"] = "Verificando...",
        Filipino = "Sinusuri...",
        ["Français"] = "Vérification...",
        Polski = "Sprawdzanie...",
        ["Português"] = "Verificando...",
        ["Română"] = "Se verifică...",
        ["Tiếng Việt"] = "Đang kiểm tra...",
        ["Türkçe"] = "Kontrol ediliyor...",
        ["Русский"] = "Проверка...",
        ["Українська"] = "Перевірка...",
        ["ไทย"] = "กำลังตรวจสอบ..."
    },
    ["Key Valid"] = {
        ["Bahasa Indonesia"] = "Key Valid",
        Deutsch = "Schlüssel gültig",
        ["Español"] = "Clave válida",
        Filipino = "Wasto ang Key",
        ["Français"] = "Clé valide",
        Polski = "Klucz poprawny",
        ["Português"] = "Chave válida",
        ["Română"] = "Cheie validă",
        ["Tiếng Việt"] = "Key hợp lệ",
        ["Türkçe"] = "Anahtar Geçerli",
        ["Русский"] = "Ключ верный",
        ["Українська"] = "Ключ дійсний",
        ["ไทย"] = "คีย์ถูกต้อง"
    },
    ["Get a key from our website to continue."] = {
        ["Bahasa Indonesia"] = "Dapatkan key dari website kami untuk melanjutkan.",
        Deutsch = "Hol dir einen Schlüssel auf unserer Website, um fortzufahren.",
        ["Español"] = "Consigue una clave en nuestro sitio web para continuar.",
        Filipino = "Kumuha ng key sa aming website para magpatuloy.",
        ["Français"] = "Obtenez une clé sur notre site pour continuer.",
        Polski = "Zdobądź klucz na naszej stronie, aby kontynuować.",
        ["Português"] = "Pegue uma chave no nosso site para continuar.",
        ["Română"] = "Obține o cheie de pe site-ul nostru pentru a continua.",
        ["Tiếng Việt"] = "Lấy key từ website của chúng tôi để tiếp tục.",
        ["Türkçe"] = "Devam etmek için web sitemizden bir anahtar al.",
        ["Русский"] = "Получите ключ на нашем сайте, чтобы продолжить.",
        ["Українська"] = "Отримайте ключ на нашому сайті, щоб продовжити.",
        ["ไทย"] = "รับคีย์จากเว็บไซต์ของเราเพื่อดำเนินการต่อ"
    },
    ["Paste your key first."] = {
        ["Bahasa Indonesia"] = "Tempel key kamu terlebih dahulu.",
        Deutsch = "Füge zuerst deinen Schlüssel ein.",
        ["Español"] = "Primero pega tu clave.",
        Filipino = "I-paste muna ang iyong key.",
        ["Français"] = "Collez d'abord votre clé.",
        Polski = "Najpierw wklej swój klucz.",
        ["Português"] = "Cole sua chave primeiro.",
        ["Română"] = "Lipește mai întâi cheia.",
        ["Tiếng Việt"] = "Hãy dán key trước.",
        ["Türkçe"] = "Önce anahtarını yapıştır.",
        ["Русский"] = "Сначала вставьте ключ.",
        ["Українська"] = "Спочатку вставте ключ.",
        ["ไทย"] = "กรุณาวางคีย์ก่อน"
    },
    ["Validating the key..."] = {
        ["Bahasa Indonesia"] = "Memvalidasi key...",
        Deutsch = "Schlüssel wird überprüft...",
        ["Español"] = "Validando la clave...",
        Filipino = "Vina-validate ang key...",
        ["Français"] = "Validation de la clé...",
        Polski = "Weryfikowanie klucza...",
        ["Português"] = "Validando a chave...",
        ["Română"] = "Se validează cheia...",
        ["Tiếng Việt"] = "Đang xác thực key...",
        ["Türkçe"] = "Anahtar doğrulanıyor...",
        ["Русский"] = "Проверка ключа...",
        ["Українська"] = "Перевірка ключа...",
        ["ไทย"] = "กำลังตรวจสอบคีย์..."
    },
    ["The key is valid. Loading..."] = {
        ["Bahasa Indonesia"] = "Key valid. Memuat...",
        Deutsch = "Der Schlüssel ist gültig. Wird geladen...",
        ["Español"] = "La clave es válida. Cargando...",
        Filipino = "Wasto ang key. Naglo-load...",
        ["Français"] = "La clé est valide. Chargement...",
        Polski = "Klucz jest poprawny. Ładowanie...",
        ["Português"] = "A chave é válida. Carregando...",
        ["Română"] = "Cheia este validă. Se încarcă...",
        ["Tiếng Việt"] = "Key hợp lệ. Đang tải...",
        ["Türkçe"] = "Anahtar geçerli. Yükleniyor...",
        ["Русский"] = "Ключ верный. Загрузка...",
        ["Українська"] = "Ключ дійсний. Завантаження...",
        ["ไทย"] = "คีย์ถูกต้อง กำลังโหลด..."
    },
    ["The saved key is valid. Loading..."] = {
        ["Bahasa Indonesia"] = "Key tersimpan valid. Memuat...",
        Deutsch = "Der gespeicherte Schlüssel ist gültig. Wird geladen...",
        ["Español"] = "La clave guardada es válida. Cargando...",
        Filipino = "Wasto ang naka-save na key. Naglo-load...",
        ["Français"] = "La clé enregistrée est valide. Chargement...",
        Polski = "Zapisany klucz jest poprawny. Ładowanie...",
        ["Português"] = "A chave salva é válida. Carregando...",
        ["Română"] = "Cheia salvată este validă. Se încarcă...",
        ["Tiếng Việt"] = "Key đã lưu hợp lệ. Đang tải...",
        ["Türkçe"] = "Kayıtlı anahtar geçerli. Yükleniyor...",
        ["Русский"] = "Сохранённый ключ верный. Загрузка...",
        ["Українська"] = "Збережений ключ дійсний. Завантаження...",
        ["ไทย"] = "คีย์ที่บันทึกไว้ถูกต้อง กำลังโหลด..."
    },
    ["The saved key is invalid. Opening the key system..."] = {
        ["Bahasa Indonesia"] = "Key tersimpan tidak valid. Membuka sistem key...",
        Deutsch = "Der gespeicherte Schlüssel ist ungültig. Schlüsselsystem wird geöffnet...",
        ["Español"] = "La clave guardada no es válida. Abriendo el sistema de claves...",
        Filipino = "Hindi wasto ang naka-save na key. Binubuksan ang key system...",
        ["Français"] = "La clé enregistrée est invalide. Ouverture du système de clés...",
        Polski = "Zapisany klucz jest nieprawidłowy. Otwieranie systemu kluczy...",
        ["Português"] = "A chave salva é inválida. Abrindo o sistema de chaves...",
        ["Română"] = "Cheia salvată este invalidă. Se deschide sistemul de chei...",
        ["Tiếng Việt"] = "Key đã lưu không hợp lệ. Đang mở hệ thống key...",
        ["Türkçe"] = "Kayıtlı anahtar geçersiz. Anahtar sistemi açılıyor...",
        ["Русский"] = "Сохранённый ключ неверный. Открываем систему ключей...",
        ["Українська"] = "Збережений ключ недійсний. Відкриваємо систему ключів...",
        ["ไทย"] = "คีย์ที่บันทึกไว้ไม่ถูกต้อง กำลังเปิดระบบคีย์..."
    },
    ["The key link was copied to the clipboard."] = {
        ["Bahasa Indonesia"] = "Link key disalin ke papan klip.",
        Deutsch = "Der Schlüssel-Link wurde in die Zwischenablage kopiert.",
        ["Español"] = "El enlace de la clave se copió al portapapeles.",
        Filipino = "Nakopya ang key link sa clipboard.",
        ["Français"] = "Le lien de la clé a été copié dans le presse-papiers.",
        Polski = "Link do klucza skopiowano do schowka.",
        ["Português"] = "O link da chave foi copiado para a área de transferência.",
        ["Română"] = "Linkul cheii a fost copiat în clipboard.",
        ["Tiếng Việt"] = "Đã sao chép link key vào bộ nhớ tạm.",
        ["Türkçe"] = "Anahtar bağlantısı panoya kopyalandı.",
        ["Русский"] = "Ссылка на ключ скопирована в буфер обмена.",
        ["Українська"] = "Посилання на ключ скопійовано в буфер обміну.",
        ["ไทย"] = "คัดลอกลิงก์คีย์ไปยังคลิปบอร์ดแล้ว"
    },
    ["The Discord invite was copied to the clipboard."] = {
        ["Bahasa Indonesia"] = "Undangan Discord disalin ke papan klip.",
        Deutsch = "Die Discord-Einladung wurde in die Zwischenablage kopiert.",
        ["Español"] = "La invitación de Discord se copió al portapapeles.",
        Filipino = "Nakopya ang Discord invite sa clipboard.",
        ["Français"] = "L'invitation Discord a été copiée dans le presse-papiers.",
        Polski = "Zaproszenie na Discorda skopiowano do schowka.",
        ["Português"] = "O convite do Discord foi copiado para a área de transferência.",
        ["Română"] = "Invitația Discord a fost copiată în clipboard.",
        ["Tiếng Việt"] = "Đã sao chép lời mời Discord vào bộ nhớ tạm.",
        ["Türkçe"] = "Discord daveti panoya kopyalandı.",
        ["Русский"] = "Приглашение в Discord скопировано в буфер обмена.",
        ["Українська"] = "Запрошення в Discord скопійовано в буфер обміну.",
        ["ไทย"] = "คัดลอกคำเชิญ Discord ไปยังคลิปบอร์ดแล้ว"
    },
    ["Unexpected error occurred. Please try again."] = {
        ["Bahasa Indonesia"] = "Terjadi kesalahan tak terduga. Silakan coba lagi.",
        Deutsch = "Ein unerwarteter Fehler ist aufgetreten. Bitte versuche es erneut.",
        ["Español"] = "Ocurrió un error inesperado. Inténtalo de nuevo.",
        Filipino = "May hindi inaasahang error. Pakisubukan ulit.",
        ["Français"] = "Une erreur inattendue s'est produite. Veuillez réessayer.",
        Polski = "Wystąpił nieoczekiwany błąd. Spróbuj ponownie.",
        ["Português"] = "Ocorreu um erro inesperado. Tente novamente.",
        ["Română"] = "A apărut o eroare neașteptată. Încearcă din nou.",
        ["Tiếng Việt"] = "Đã xảy ra lỗi không mong muốn. Vui lòng thử lại.",
        ["Türkçe"] = "Beklenmeyen bir hata oluştu. Lütfen tekrar dene.",
        ["Русский"] = "Произошла непредвиденная ошибка. Попробуйте ещё раз.",
        ["Українська"] = "Сталася неочікувана помилка. Спробуйте ще раз.",
        ["ไทย"] = "เกิดข้อผิดพลาดที่ไม่คาดคิด กรุณาลองอีกครั้ง"
    },
    ["Bought Premium? Redeem your key in our Discord."] = {
        ["Bahasa Indonesia"] = "Beli Premium? Tukarkan key kamu di Discord kami.",
        Deutsch = "Premium gekauft? Löse deinen Schlüssel in unserem Discord ein.",
        ["Español"] = "¿Compraste Premium? Canjea tu clave en nuestro Discord.",
        Filipino = "Bumili ng Premium? I-redeem ang iyong key sa aming Discord.",
        ["Français"] = "Vous avez acheté Premium ? Utilisez votre clé sur notre Discord.",
        Polski = "Kupiłeś Premium? Aktywuj klucz na naszym Discordzie.",
        ["Português"] = "Comprou o Premium? Resgate sua chave no nosso Discord.",
        ["Română"] = "Ai cumpărat Premium? Revendică-ți cheia pe Discordul nostru.",
        ["Tiếng Việt"] = "Đã mua Premium? Đổi key của bạn trong Discord của chúng tôi.",
        ["Türkçe"] = "Premium mu aldın? Anahtarını Discord sunucumuzda kullan.",
        ["Русский"] = "Купили Premium? Активируйте ключ в нашем Discord.",
        ["Українська"] = "Купили Premium? Активуйте ключ у нашому Discord.",
        ["ไทย"] = "ซื้อ Premium แล้ว? แลกคีย์ของคุณใน Discord ของเรา"
    },
    ["The key is expired. Get a new one."] = {
        ["Bahasa Indonesia"] = "Key sudah kedaluwarsa. Dapatkan yang baru.",
        Deutsch = "Der Schlüssel ist abgelaufen. Hol dir einen neuen.",
        ["Español"] = "La clave expiró. Consigue una nueva.",
        Filipino = "Expired na ang key. Kumuha ng bago.",
        ["Français"] = "La clé a expiré. Obtenez-en une nouvelle.",
        Polski = "Klucz wygasł. Zdobądź nowy.",
        ["Português"] = "A chave expirou. Pegue uma nova.",
        ["Română"] = "Cheia a expirat. Obține una nouă.",
        ["Tiếng Việt"] = "Key đã hết hạn. Hãy lấy key mới.",
        ["Türkçe"] = "Anahtarın süresi doldu. Yeni bir tane al.",
        ["Русский"] = "Срок действия ключа истёк. Получите новый.",
        ["Українська"] = "Термін дії ключа минув. Отримайте новий.",
        ["ไทย"] = "คีย์หมดอายุแล้ว กรุณารับคีย์ใหม่"
    },
    ["The key is blacklisted. Contact support if needed."] = {
        ["Bahasa Indonesia"] = "Key masuk daftar hitam. Hubungi support jika perlu.",
        Deutsch = "Der Schlüssel ist gesperrt. Kontaktiere bei Bedarf den Support.",
        ["Español"] = "La clave está en la lista negra. Contacta a soporte si es necesario.",
        Filipino = "Naka-blacklist ang key. Kontakin ang support kung kailangan.",
        ["Français"] = "La clé est sur liste noire. Contactez le support si nécessaire.",
        Polski = "Klucz jest na czarnej liście. W razie potrzeby skontaktuj się z pomocą.",
        ["Português"] = "A chave está na lista negra. Fale com o suporte se precisar.",
        ["Română"] = "Cheia este pe lista neagră. Contactează suportul dacă e nevoie.",
        ["Tiếng Việt"] = "Key đã bị chặn. Liên hệ hỗ trợ nếu cần.",
        ["Türkçe"] = "Anahtar kara listede. Gerekirse destekle iletişime geç.",
        ["Русский"] = "Ключ в чёрном списке. При необходимости обратитесь в поддержку.",
        ["Українська"] = "Ключ у чорному списку. За потреби зверніться до підтримки.",
        ["ไทย"] = "คีย์ถูกขึ้นบัญชีดำ ติดต่อฝ่ายสนับสนุนหากจำเป็น"
    },
    ["HWID mismatch. Reset your HWID to use this key."] = {
        ["Bahasa Indonesia"] = "HWID tidak cocok. Reset HWID kamu untuk memakai key ini.",
        Deutsch = "HWID stimmt nicht überein. Setze deine HWID zurück, um diesen Schlüssel zu nutzen.",
        ["Español"] = "El HWID no coincide. Reinicia tu HWID para usar esta clave.",
        Filipino = "Hindi tugma ang HWID. I-reset ang iyong HWID para magamit ang key na ito.",
        ["Français"] = "HWID différent. Réinitialisez votre HWID pour utiliser cette clé.",
        Polski = "HWID się nie zgadza. Zresetuj HWID, aby użyć tego klucza.",
        ["Português"] = "HWID não corresponde. Redefina seu HWID para usar esta chave.",
        ["Română"] = "HWID nepotrivit. Resetează-ți HWID-ul pentru a folosi această cheie.",
        ["Tiếng Việt"] = "HWID không khớp. Hãy đặt lại HWID để dùng key này.",
        ["Türkçe"] = "HWID uyuşmuyor. Bu anahtarı kullanmak için HWID'ini sıfırla.",
        ["Русский"] = "HWID не совпадает. Сбросьте HWID, чтобы использовать этот ключ.",
        ["Українська"] = "HWID не збігається. Скиньте HWID, щоб використати цей ключ.",
        ["ไทย"] = "HWID ไม่ตรงกัน รีเซ็ต HWID เพื่อใช้คีย์นี้"
    },
    ["The key is invalid or does not exist."] = {
        ["Bahasa Indonesia"] = "Key tidak valid atau tidak ada.",
        Deutsch = "Der Schlüssel ist ungültig oder existiert nicht.",
        ["Español"] = "La clave no es válida o no existe.",
        Filipino = "Hindi wasto o hindi umiiral ang key.",
        ["Français"] = "La clé est invalide ou n'existe pas.",
        Polski = "Klucz jest nieprawidłowy lub nie istnieje.",
        ["Português"] = "A chave é inválida ou não existe.",
        ["Română"] = "Cheia este invalidă sau nu există.",
        ["Tiếng Việt"] = "Key không hợp lệ hoặc không tồn tại.",
        ["Türkçe"] = "Anahtar geçersiz veya mevcut değil.",
        ["Русский"] = "Ключ неверный или не существует.",
        ["Українська"] = "Ключ недійсний або не існує.",
        ["ไทย"] = "คีย์ไม่ถูกต้องหรือไม่มีอยู่"
    },
    ["The key format is invalid."] = {
        ["Bahasa Indonesia"] = "Format key tidak valid.",
        Deutsch = "Das Schlüsselformat ist ungültig.",
        ["Español"] = "El formato de la clave no es válido.",
        Filipino = "Hindi wasto ang format ng key.",
        ["Français"] = "Le format de la clé est invalide.",
        Polski = "Format klucza jest nieprawidłowy.",
        ["Português"] = "O formato da chave é inválido.",
        ["Română"] = "Formatul cheii este invalid.",
        ["Tiếng Việt"] = "Định dạng key không hợp lệ.",
        ["Türkçe"] = "Anahtar biçimi geçersiz.",
        ["Русский"] = "Неверный формат ключа.",
        ["Українська"] = "Недійсний формат ключа.",
        ["ไทย"] = "รูปแบบคีย์ไม่ถูกต้อง"
    },
    ["Security error. Please try again."] = {
        ["Bahasa Indonesia"] = "Kesalahan keamanan. Silakan coba lagi.",
        Deutsch = "Sicherheitsfehler. Bitte versuche es erneut.",
        ["Español"] = "Error de seguridad. Inténtalo de nuevo.",
        Filipino = "Security error. Pakisubukan ulit.",
        ["Français"] = "Erreur de sécurité. Veuillez réessayer.",
        Polski = "Błąd zabezpieczeń. Spróbuj ponownie.",
        ["Português"] = "Erro de segurança. Tente novamente.",
        ["Română"] = "Eroare de securitate. Încearcă din nou.",
        ["Tiếng Việt"] = "Lỗi bảo mật. Vui lòng thử lại.",
        ["Türkçe"] = "Güvenlik hatası. Lütfen tekrar dene.",
        ["Русский"] = "Ошибка безопасности. Попробуйте ещё раз.",
        ["Українська"] = "Помилка безпеки. Спробуйте ще раз.",
        ["ไทย"] = "ข้อผิดพลาดด้านความปลอดภัย กรุณาลองอีกครั้ง"
    },
    ["Client time is invalid or the request took too long."] = {
        ["Bahasa Indonesia"] = "Waktu perangkat tidak valid atau permintaan terlalu lama.",
        Deutsch = "Die Gerätezeit ist ungültig oder die Anfrage hat zu lange gedauert.",
        ["Español"] = "La hora del dispositivo no es válida o la solicitud tardó demasiado.",
        Filipino = "Mali ang oras ng device o masyadong natagalan ang request.",
        ["Français"] = "L'heure de l'appareil est invalide ou la requête a pris trop de temps.",
        Polski = "Czas urządzenia jest nieprawidłowy lub żądanie trwało zbyt długo.",
        ["Português"] = "A hora do dispositivo é inválida ou a solicitação demorou demais.",
        ["Română"] = "Ora dispozitivului este invalidă sau cererea a durat prea mult.",
        ["Tiếng Việt"] = "Thời gian thiết bị không hợp lệ hoặc yêu cầu mất quá lâu.",
        ["Türkçe"] = "Cihaz saati geçersiz veya istek çok uzun sürdü.",
        ["Русский"] = "Неверное время устройства или запрос занял слишком много времени.",
        ["Українська"] = "Неправильний час пристрою або запит тривав занадто довго.",
        ["ไทย"] = "เวลาของอุปกรณ์ไม่ถูกต้องหรือคำขอใช้เวลานานเกินไป"
    },
    ["Unknown server error. Contact support."] = {
        ["Bahasa Indonesia"] = "Kesalahan server tidak diketahui. Hubungi support.",
        Deutsch = "Unbekannter Serverfehler. Kontaktiere den Support.",
        ["Español"] = "Error desconocido del servidor. Contacta a soporte.",
        Filipino = "Hindi kilalang server error. Kontakin ang support.",
        ["Français"] = "Erreur serveur inconnue. Contactez le support.",
        Polski = "Nieznany błąd serwera. Skontaktuj się z pomocą.",
        ["Português"] = "Erro desconhecido no servidor. Fale com o suporte.",
        ["Română"] = "Eroare necunoscută de server. Contactează suportul.",
        ["Tiếng Việt"] = "Lỗi máy chủ không xác định. Liên hệ hỗ trợ.",
        ["Türkçe"] = "Bilinmeyen sunucu hatası. Destekle iletişime geç.",
        ["Русский"] = "Неизвестная ошибка сервера. Обратитесь в поддержку.",
        ["Українська"] = "Невідома помилка сервера. Зверніться до підтримки.",
        ["ไทย"] = "ข้อผิดพลาดของเซิร์ฟเวอร์ที่ไม่ทราบสาเหตุ ติดต่อฝ่ายสนับสนุน"
    },
    ["Could not reach the key server. Try again."] = {
        ["Bahasa Indonesia"] = "Tidak dapat menghubungi server key. Coba lagi.",
        Deutsch = "Der Schlüsselserver ist nicht erreichbar. Versuche es erneut.",
        ["Español"] = "No se pudo conectar con el servidor de claves. Inténtalo de nuevo.",
        Filipino = "Hindi maabot ang key server. Subukan ulit.",
        ["Français"] = "Impossible de joindre le serveur de clés. Réessayez.",
        Polski = "Nie można połączyć się z serwerem kluczy. Spróbuj ponownie.",
        ["Português"] = "Não foi possível acessar o servidor de chaves. Tente novamente.",
        ["Română"] = "Serverul de chei nu poate fi contactat. Încearcă din nou.",
        ["Tiếng Việt"] = "Không thể kết nối máy chủ key. Hãy thử lại.",
        ["Türkçe"] = "Anahtar sunucusuna ulaşılamadı. Tekrar dene.",
        ["Русский"] = "Не удалось связаться с сервером ключей. Попробуйте ещё раз.",
        ["Українська"] = "Не вдалося зв'язатися із сервером ключів. Спробуйте ще раз.",
        ["ไทย"] = "ไม่สามารถเชื่อมต่อเซิร์ฟเวอร์คีย์ได้ กรุณาลองอีกครั้ง"
    }
}
local ZapLib = {
    Flags = {},
    Elements = {},
    Tabs = {},
    SelectedTab = nil,
    Window = nil,
    Kaitun = nil,
    KaitunActive = false,
    Destroyed = false,
    Generation = 0,
    Version = Config.Version,
    Settings = {
        Theme = "Dark",
        Language = "English",
        AnimationMode = "Smooth",
        Notifications = true,
        Quests = true,
        Scale = 1
    }
}
local UIState = {Gui = nil, Notifications = nil, Quests = nil}
local Storage = {LastSaved = "", Dirty = false, Batch = 0, FlagsLoaded = false}
local TweenHelper = {Records = setmetatable({}, {__mode = "k"}), Infos = {}}
local SettingListeners = {}
local Connections = {}
local ActiveThreads = {}
local AttachTabControls
local InitializeZapLib
local function Translate(a)
    local b = Translations[a]
    return (b and b[ZapLib.Settings.Language]) or a
end
local function TranslateFormat(a, ...)
    local a = Translate(a)
    if select("#", ...) > 0 then
        local b, c = pcall(string.format, a, ...)
        return (b and c) or a
    end
    return a
end
local function DeepCopy(a)
    if type(a) ~= "table" then
        return a
    end
    local b = {}
    for a, c in pairs(a) do
        b[a] = DeepCopy(c)
    end
    return b
end
local function ResolveAssetId(a)
    if not a then
        return nil
    end
    return (tonumber(a) and ("rbxassetid://" .. a)) or a
end
local function MaskUsername(a)
    local b = #a
    local b = b - (((b > 5) and 3) or 1)
    return string.rep("*", b) .. string.sub(a, b + 1)
end
local function FormatNumber(a)
    if type(a) ~= "number" then
        return tostring(a)
    end
    local b = math.abs(a)
    local c = {
        {999999995904, "T"},
        {1000000000, "B"},
        {1000000, "M"},
        {1000, "K"}
    }
    for c, c in ipairs(c) do
        if b >= c[1] then
            local a = string.format("%.1f", a / c[1])
            return (string.gsub(a, "%.0$", "")) .. c[2]
        end
    end
    if a == math.floor(a) then
        return tostring(a)
    end
    return string.format("%.2f", a)
end
local function FormatCompact(a)
    if type(a) ~= "number" then
        return tostring(a)
    end
    if a == math.floor(a) then
        return string.format("%d", a)
    end
    return string.format("%.1f", a)
end
local function FormatDuration(a)
    a = math.max(0, math.floor(a))
    return string.format("%d:%02d:%02d:%02d", math.floor(a / 86400), math.floor((a % 86400) / 3600), math.floor((a % 3600) / 60), a % 60)
end
local function CountDecimals(a)
    local a = tostring(a)
    local b = string.find(a, ".", 1, true)
    return (b and (#a - b)) or 0
end
local function GetGuiParent()
    local a = ExecutorFS.GetHui
    if a then
        local a, b = pcall(a)
        if a and b then
            return b
        end
    end
    local a, b = pcall(function()
        return game:GetService("CoreGui").RobloxGui
    end)
    if a and b then
        return b
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end
local function GetViewportSize(a)
    a = a or UIState.Gui
    local a = (a and a.AbsoluteSize) or Vector2.new(0, 0)
    if (a.X < 2) or (a.Y < 2) then
        local b = workspace.CurrentCamera
        a = (b and b.ViewportSize) or Vector2.new(1280, 720)
    end
    return a
end
local function WatchSize(a, b)
    b()
    a:GetPropertyChangedSignal("AbsoluteSize"):Connect(b)
end
local function SpawnTracked(a, ...)
    return task.spawn(function(...)
        local b = coroutine.running()
        ActiveThreads[b] = true
        local a, c = pcall(a, ...)
        ActiveThreads[b] = nil
        if not a then
            warn("[ZapLib] Thread Error: ", c)
        end
    end, ...)
end
local function DelayTracked(a, b, ...)
    return SpawnTracked(function(...)
        task.wait(a)
        b(...)
    end, ...)
end
local DispatchQueue = {Queue = {}, Thread = nil}
local function CanAccessGui()
    local a = UIState.Gui or UIState.KaitunGui or UIState.Container
    if not a then
        return true
    end
    return (pcall(function()
        return a.Name
    end))
end
local function RunOnDispatchThread(a, ...)
    if not DispatchQueue.Thread or (coroutine.running() == DispatchQueue.Thread) or ZapLib.Destroyed or CanAccessGui() then
        return a(...)
    end
    local a = {Function = a, Args = table.pack(...), Done = false}
    table.insert(DispatchQueue.Queue, a)
    while not a.Done and not ZapLib.Destroyed do
        task.wait()
    end
    if not a.Results then
        return nil
    end
    if not a.Results[1] then
        error(a.Results[2], 0)
    end
    return table.unpack(a.Results, 2, a.Results.n)
end
local function WrapDispatchMethods(a, b, c)
    local d = ZapLib.Generation
    for b, b in ipairs(b) do
        local e = rawget(a, b)
        if type(e) == "function" then
            a[b] = function(...)
                if not c and (ZapLib.Generation ~= d) then
                    return nil
                end
                return RunOnDispatchThread(e, ...)
            end
        end
    end
    return a
end
DispatchQueue.Start = function(a)
    if DispatchQueue.Thread then
        return
    end
    UIState.Container = a
    DispatchQueue.Thread = SpawnTracked(function()
        while not ZapLib.Destroyed do
            if #DispatchQueue.Queue > 0 then
                local a = DispatchQueue.Queue
                DispatchQueue.Queue = {}
                for a, a in ipairs(a) do
                    a.Results = table.pack(pcall(a.Function, table.unpack(a.Args, 1, a.Args.n)))
                    a.Done = true
                end
            end
            task.wait()
        end
    end)
end
local function TrackConnection(a, b)
    local a = a:Connect(b)
    table.insert(Connections, a)
    return a
end
local CallbackFailures = {}
local function InvokeCallbackSafe(a, b, ...)
    if type(b) ~= "function" then
        return
    end
    local c = tostring(a) .. tostring(b)
    for d = 1, 2 do
        local b, d = pcall(b, ...)
        if b then
            CallbackFailures[c] = 0
            return
        end
        CallbackFailures[c] = (CallbackFailures[c] or 0) + 1
        if CallbackFailures[c] >= 2 then
            warn("[ZapLib] Callback '", a, "' has failed 2 consecutive times and requires supervision, report this to the Discord server - ", d)
            return
        end
        warn("[ZapLib] Callback Error: ", a, " - ", d)
        task.wait(5 + math.random())
    end
end
local function ConnectDesktopOnly(a, b)
    if IsDesktop then
        return a:Connect(b)
    end
    return nil
end
TweenHelper.Info = function(a, b, c)
    local d = a .. "|" .. tostring(b) .. "|" .. tostring(c)
    local e = TweenHelper.Infos[d]
    if not e then
        e = TweenInfo.new(a, b or Enum.EasingStyle.Quad, c or Enum.EasingDirection.Out)
        TweenHelper.Infos[d] = e
    end
    return e
end
TweenHelper.Cancel = function(a, b)
    local a = TweenHelper.Records[a]
    local c = a and a[b]
    if c then
        a[b] = nil
        c.Tween:Cancel()
    end
end
TweenHelper.Set = function(a, b)
    for b, c in pairs(b) do
        TweenHelper.Cancel(a, b)
        a[b] = c
    end
end
TweenHelper.Play = function(a, b, c, e, f, g)
    if (ZapLib.Settings.AnimationMode == "Basic") or (b <= 0) or not a.Parent then
        TweenHelper.Set(a, c)
        return
    end
    local i = TweenHelper.Records[a]
    if not i then
        i = {}
        TweenHelper.Records[a] = i
    end
    local j
    for c, e in pairs(c) do
        TweenHelper.Cancel(a, c)
        if a[c] ~= e then
            local a = TweenService:Create(a, TweenHelper.Info(b, f, g), {[c] = e})
            local b = {Tween = a, Target = e}
            i[c] = b
            a.Completed:Once(function()
                if i[c] == b then
                    i[c] = nil
                end
                a:Destroy()
            end)
            a:Play()
            j = a
        end
    end
    if e and j then
        j.Completed:Wait()
    end
end
TweenHelper.Flush = function()
    for a, b in pairs(TweenHelper.Records) do
        for c, d in pairs(b) do
            b[c] = nil
            d.Tween:Cancel()
            pcall(function()
                a[c] = d.Target
            end)
        end
    end
end
TweenHelper.CancelAll = function()
    for a, a in pairs(TweenHelper.Records) do
        for b, c in pairs(a) do
            a[b] = nil
            c.Tween:Cancel()
        end
    end
end
local ThemeBindings = {}
local LocBindings = {}
local ThemeBindingMap = setmetatable({}, {__mode = "k"})
local BindingGC = {Count = 0, PurgeAt = 400}
local function PurgeDeadBindings()
    local a = 0
    for b in pairs(ThemeBindings) do
        if b.Object.Parent then
            a += 1
        else
            ThemeBindings[b] = nil
        end
    end
    for b in pairs(LocBindings) do
        if b.Object.Parent then
            a += 1
        else
            LocBindings[b] = nil
        end
    end
    BindingGC.Count = a
    BindingGC.PurgeAt = math.max(400, a * 2)
end
local function MaybePurgeBindings()
    if BindingGC.Count > BindingGC.PurgeAt then
        PurgeDeadBindings()
    end
end
local function BindThemeColor(a, b, c)
    local e = ThemeBindingMap[a]
    if not e then
        e = {}
        ThemeBindingMap[a] = e
    end
    local f = e[b]
    if f then
        f.Token = c
    else
        f = {Object = a, Property = b, Token = c}
        e[b] = f
        ThemeBindings[f] = true
        BindingGC.Count += 1
    end
    local c = ActiveTheme.Colors[c]
    if c then
        a[b] = c
    end
    return f
end
local function AnimateThemeColor(a, b, c, d)
    local e = ThemeBindingMap[a]
    local e = e and e[b]
    if not e then
        return
    end
    e.Token = c
    local c = ActiveTheme.Colors[c]
    if c then
        TweenHelper.Play(a, d or Config.Fast, {[b] = c})
    end
end
local function BindLocalizedText(a, b, c)
    if type(b) == "string" then
        local a = b
        function b()
            return TranslateFormat(a)
        end
    end
    local c = {Object = a, Resolve = b, Property = (c or "Text")}
    LocBindings[c] = true
    BindingGC.Count += 1
    a[c.Property] = b()
    return c
end
local function RefreshLocBinding(a)
    local b, c = pcall(a.Resolve)
    if b then
        a.Object[a.Property] = c
    end
end
local function RefreshAllThemeBindings()
    local a = ActiveTheme.Colors
    for b in pairs(ThemeBindings) do
        local c = b.Object
        if c.Parent then
            local a = a[b.Token]
            if a then
                TweenHelper.Set(c, {[b.Property] = a})
            end
        else
            ThemeBindings[b] = nil
        end
    end
end
local ClassDefaults = {
    Frame = {BorderSizePixel = 0},
    CanvasGroup = {BorderSizePixel = 0},
    TextLabel = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        FontFace = Fonts.Medium,
        TextSize = 13,
        Text = ""
    },
    TextButton = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        FontFace = Fonts.Medium,
        TextSize = 13,
        Text = ""
    },
    TextBox = {
        BorderSizePixel = 0,
        FontFace = Fonts.Medium,
        TextSize = 13,
        Text = "",
        ClearTextOnFocus = false
    },
    ImageLabel = {BackgroundTransparency = 1, BorderSizePixel = 0},
    ImageButton = {AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0},
    ScrollingFrame = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageTransparency = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y
    }
}
local function CreateElement(a, b, c)
    local d = Instance.new(a)
    local e = ClassDefaults[a]
    if e then
        for a, b in pairs(e) do
            d[a] = b
        end
    end
    for a, b in pairs(b) do
        if (a ~= "Theme") and (a ~= "Loc") and (a ~= "LocPlaceholder") and (a ~= "Parent") then
            d[a] = b
        end
    end
    if b.Theme then
        for a, b in pairs(b.Theme) do
            BindThemeColor(d, a, b)
        end
    end
    if (a == "ScrollingFrame") and not (b.Theme and b.Theme.ScrollBarImageColor3) then
        BindThemeColor(d, "ScrollBarImageColor3", "StrokeStrong")
    end
    if b.Loc then
        BindLocalizedText(d, b.Loc)
    end
    if b.LocPlaceholder then
        BindLocalizedText(d, b.LocPlaceholder, "PlaceholderText")
    end
    if c then
        for a, a in ipairs(c) do
            a.Parent = d
        end
    end
    d.Parent = b.Parent
    return d
end
local function CreateCorner(a)
    return CreateElement("UICorner", {
        CornerRadius = (((typeof(a) == "UDim") and a) or UDim.new(0, a))
    })
end
local function CreateStroke(a, b)
    return CreateElement("UIStroke", {
        Thickness = (b or 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = {Color = (a or "Stroke")}
    })
end
local function CreatePadding(a, b, c, d)
    return CreateElement("UIPadding", {
        PaddingLeft = UDim.new(0, a), PaddingTop = UDim.new(0, b or a), PaddingRight = UDim.new(0, c or a), PaddingBottom = UDim.new(0, d or b or a)
    })
end
local function CreateListLayout(a, b, c, d)
    return CreateElement("UIListLayout", {
        Padding = UDim.new(0, a or 0), FillDirection = (b or Enum.FillDirection.Vertical), HorizontalAlignment = (c or Enum.HorizontalAlignment.Left), VerticalAlignment = (d or Enum.VerticalAlignment.Top), SortOrder = Enum.SortOrder.LayoutOrder
    })
end
local ScaleBounds = {Min = 0.5, Max = 1.5}
local function NotifySettingChanged(a, b)
    for c, c in ipairs(SettingListeners) do
        task.spawn(c, a, b)
    end
end
ZapLib.OnSettingChanged = function(a, a)
    table.insert(SettingListeners, a)
    return function()
        local a = table.find(SettingListeners, a)
        if a then
            table.remove(SettingListeners, a)
        end
    end
end
ZapLib.SetTheme = function(a, a)
    if not Themes[a] then
        return false
    end
    ZapLib.Settings.Theme = a
    ActiveTheme.Name = a
    ActiveTheme.Colors = Themes[a]
    RefreshAllThemeBindings()
    Storage.Request()
    NotifySettingChanged("Theme", a)
    return true
end
ZapLib.GetTheme = function(a)
    return ActiveTheme.Name
end
ZapLib.GetThemes = function(a)
    return table.clone(ThemeOrder)
end
ZapLib.RegisterTheme = function(a, a, b)
    if (type(a) ~= "string") or (type(b) ~= "table") then
        return false
    end
    if ThemeSet[a] then
        warn("[ZapLib] Theme: '" .. a .. "' is built in and cannot be overwritten, use another name")
        return false
    end
    local c = setmetatable({}, {__index = Themes.Dark})
    for a, b in pairs(b) do
        if typeof(b) == "Color3" then
            c[a] = b
        end
    end
    if not Themes[a] then
        table.insert(ThemeOrder, a)
    end
    Themes[a] = c
    NotifySettingChanged("Themes", a)
    if ZapLib.Settings.Theme == a then
        ZapLib:SetTheme(a)
    end
    return true
end
ZapLib.SetLanguage = function(a, a)
    if not table.find(LanguageList, a) then
        return false
    end
    ZapLib.Settings.Language = a
    for a in pairs(LocBindings) do
        if a.Object.Parent then
            RefreshLocBinding(a)
        else
            LocBindings[a] = nil
        end
    end
    Storage.Request()
    NotifySettingChanged("Language", a)
    return true
end
ZapLib.GetLanguage = function(a)
    return ZapLib.Settings.Language
end
ZapLib.GetLanguages = function(a)
    return table.clone(LanguageList)
end
ZapLib.AddLanguage = function(a, a, b)
    if (type(a) ~= "string") or (type(b) ~= "table") then
        return false
    end
    if not table.find(LanguageList, a) then
        table.insert(LanguageList, a)
    end
    for b, c in pairs(b) do
        local d = Translations[b]
        if not d then
            d = {}
            Translations[b] = d
        end
        d[a] = c
    end
    NotifySettingChanged("Languages", a)
    if ZapLib.Settings.Language == a then
        ZapLib:SetLanguage(a)
    end
    return true
end
ZapLib.AddTranslations = function(a, a, b)
    return ZapLib:AddLanguage(a, b)
end
ZapLib.Translate = function(a, a, ...)
    return TranslateFormat(a, ...)
end
ZapLib.SetAnimationMode = function(a, a)
    if (a ~= "Smooth") and (a ~= "Basic") then
        return false
    end
    ZapLib.Settings.AnimationMode = a
    if a == "Basic" then
        TweenHelper.Flush()
    end
    Storage.Request()
    NotifySettingChanged("AnimationMode", a)
    return true
end
ZapLib.GetAnimationMode = function(a)
    return ZapLib.Settings.AnimationMode
end
ZapLib.SetNotificationsEnabled = function(a, a)
    a = a ~= false
    ZapLib.Settings.Notifications = a
    if not a and UIState.Active then
        for a, a in ipairs(table.clone(UIState.Active)) do
            a()
        end
    end
    Storage.Request()
    NotifySettingChanged("Notifications", a)
    return true
end
ZapLib.GetNotificationsEnabled = function(a)
    return ZapLib.Settings.Notifications
end
ZapLib.SetQuestsEnabled = function(a, a)
    a = a ~= false
    ZapLib.Settings.Quests = a
    Storage.Request()
    NotifySettingChanged("Quests", a)
    return true
end
ZapLib.GetQuestsEnabled = function(a)
    return ZapLib.Settings.Quests
end
ZapLib.SetInterfaceScale = function(a, a)
    a = tonumber(a)
    if not a then
        return false
    end
    ZapLib.Settings.Scale = math.clamp(a, ScaleBounds.Min, ScaleBounds.Max)
    Storage.Request()
    NotifySettingChanged("Scale", ZapLib.Settings.Scale)
    return true
end
ZapLib.GetInterfaceScale = function(a)
    return ZapLib.Settings.Scale
end
local function ApplySavedSettings(a)
    if type(a) ~= "table" then
        return
    end
    if type(a.Language) == "string" then
        ZapLib.Settings.Language = a.Language
        if table.find(LanguageList, a.Language) then
            ZapLib:SetLanguage(a.Language)
        end
    end
    if type(a.Theme) == "string" then
        ZapLib.Settings.Theme = a.Theme
        if Themes[a.Theme] then
            ZapLib:SetTheme(a.Theme)
        end
    end
    if (a.AnimationMode == "Smooth") or (a.AnimationMode == "Basic") then
        ZapLib:SetAnimationMode(a.AnimationMode)
    end
    if type(a.Notifications) == "boolean" then
        ZapLib:SetNotificationsEnabled(a.Notifications)
    end
    if type(a.Quests) == "boolean" then
        ZapLib:SetQuestsEnabled(a.Quests)
    end
    if tonumber(a.Scale) then
        ZapLib:SetInterfaceScale(a.Scale)
    end
end
local MemoryFS = {Files = {}, Folders = {}}
local FileSystem = {
    IsFolder = (ExecutorFS.IsFolder or function(a)
        return MemoryFS.Folders[a] == true
    end),
    MakeFolder = (ExecutorFS.MakeFolder or function(a)
        MemoryFS.Folders[a] = true
    end),
    IsFile = (ExecutorFS.IsFile or function(a)
        return MemoryFS.Files[a] ~= nil
    end),
    WriteFile = (ExecutorFS.WriteFile or function(a, b)
        MemoryFS.Files[a] = b
    end),
    ReadFile = (ExecutorFS.ReadFile or function(a)
        return MemoryFS.Files[a]
    end),
    DeleteFile = (ExecutorFS.DeleteFile or function(a)
        MemoryFS.Files[a] = nil
    end)
}
local SettingsFilePath = Config.FolderName .. "/" .. Config.FileName
Storage.Initialize = function()
    pcall(function()
        if not FileSystem.IsFolder(Config.FolderName) then
            FileSystem.MakeFolder(Config.FolderName)
        end
        if not FileSystem.IsFile(SettingsFilePath) then
            FileSystem.WriteFile(SettingsFilePath, "")
        end
    end)
end
Storage.Read = function()
    if type(_G.ZapSettings) == "table" then
        return _G.ZapSettings
    end
    local a, b = pcall(function()
        if FileSystem.IsFile(SettingsFilePath) then
            return HttpService:JSONDecode(FileSystem.ReadFile(SettingsFilePath))
        end
        return nil
    end)
    if a and (type(b) == "table") then
        return b
    end
    return nil
end
Storage.LoadSettings = function()
    local a = Storage.Read()
    if a then
        ApplySavedSettings(a[Config.ReservedKey])
    end
end
Storage.LoadFlags = function()
    local a = Storage.Read()
    if a then
        ApplySavedSettings(a[Config.ReservedKey])
        for a, b in pairs(a) do
            if a ~= Config.ReservedKey then
                ZapLib.Flags[a] = DeepCopy(b)
            end
        end
    end
    Storage.FlagsLoaded = true
    Storage.Flush()
    return a ~= nil
end
Storage.Encode = function()
    local a = DeepCopy(ZapLib.Flags)
    a[Config.ReservedKey] = DeepCopy(ZapLib.Settings)
    return HttpService:JSONEncode(a)
end
Storage.Flush = function()
    if not Storage.Dirty or not Storage.FlagsLoaded then
        return
    end
    Storage.Dirty = false
    local a, b = pcall(Storage.Encode)
    if a and (b ~= Storage.LastSaved) then
        Storage.LastSaved = b
        pcall(FileSystem.WriteFile, SettingsFilePath, b)
    end
end
Storage.Request = function()
    Storage.Dirty = true
    if ZapLib.Destroyed or ZapLib.KaitunActive or (Storage.Batch > 0) then
        return
    end
    Storage.Flush()
end
Storage.Apply = function(a)
    local b = 0
    Storage.Batch += 1
    local a, c = pcall(function()
        ApplySavedSettings(a[Config.ReservedKey])
        for a, c in pairs(a) do
            if a ~= Config.ReservedKey then
                ZapLib.Flags[a] = DeepCopy(c)
                local a = ZapLib.Elements[a]
                if a then
                    a.Apply(DeepCopy(c), true, true)
                    b += 1
                end
            end
        end
    end)
    Storage.Batch -= 1
    if not a then
        warn("[ZapLib] Config Error: ", c)
    end
    Storage.Dirty = true
    Storage.Request()
    return b
end
Storage.Decode = function(a)
    if type(a) == "table" then
        return a
    end
    if (type(a) ~= "string") or (a == "") then
        return nil
    end
    local a, b = pcall(function()
        return HttpService:JSONDecode(a)
    end)
    if a and (type(b) == "table") then
        return b
    end
    return nil
end
local GlobalInputHooks = {Began = {}, Ended = {}}
local DragManager = {Active = nil}
DragManager.Begin = function(a, b, c)
    DragManager.Finish()
    DragManager.Active = {Input = a, OnMove = b, OnEnd = c}
end
DragManager.Finish = function()
    local a = DragManager.Active
    if a then
        DragManager.Active = nil
        if a.OnEnd then
            a.OnEnd()
        end
    end
end
DragManager.Connect = function()
    TrackConnection(UserInputService.InputChanged, function(a)
        local b = DragManager.Active
        if b and ((a.UserInputType == Enum.UserInputType.MouseMovement) or (a == b.Input)) then
            b.OnMove(a.Position)
        end
    end)
    TrackConnection(UserInputService.InputEnded, function(a)
        local c = DragManager.Active
        if c and ((a == c.Input) or ((a.UserInputType == Enum.UserInputType.MouseButton1) and (c.Input.UserInputType == Enum.UserInputType.MouseButton1))) then
            DragManager.Finish()
        end
        for b, b in ipairs(GlobalInputHooks.Ended) do
            b(a)
        end
    end)
    TrackConnection(UserInputService.InputBegan, function(a)
        for b, b in ipairs(GlobalInputHooks.Began) do
            b(a)
        end
    end)
end
local function IsPrimaryInput(a)
    return (a.UserInputType == Enum.UserInputType.MouseButton1) or (a.UserInputType == Enum.UserInputType.Touch)
end
local function MakeDraggable(a, b, c, d)
    a.InputBegan:Connect(function(a)
        if not IsPrimaryInput(a) then
            return
        end
        local e = a.Position
        local f = b.AnchorPoint
        local g = b.AbsoluteSize
        local g = (b.AbsolutePosition + Vector2.new(f.X * g.X, f.Y * g.Y))- UIState.Gui.AbsolutePosition
        local i = false
        DragManager.Begin(a, function(a)
            local c = a.X - e.X
            local a = a.Y - e.Y
            if not i and (math.sqrt((c * c) + (a * a)) < Config.DragThreshold) then
                return
            end
            i = true
            local d = GetViewportSize()
            local e = b.AbsoluteSize
            local c = math.clamp(g.X + c, (56 - e.X) + (f.X * e.X), (d.X - 56) + (f.X * e.X))
            local a = math.clamp(g.Y + a, f.Y * e.Y, (d.Y - 56) + (f.Y * e.Y))
            TweenHelper.Play(b, Config.DragTime, {Position = UDim2.fromScale(c / d.X, a / d.Y)})
        end, function()
            if i then
                if d then
                    d()
                end
            elseif c then
                c()
            end
        end)
    end)
end
local function SendCoreNotification(a, b, c, d)
    SpawnTracked(function()
        for f = 1, 10 do
            local a = pcall(function()
                StarterGui:SetCore("SendNotification", {Title = a, Text = b, Icon = c, Duration = d})
            end)
            if (a) then
                return
            end
            task.wait(0.5)
        end
    end)
end
local function SetQuestsVisible(a)
    local b = UIState.Quests
    if b.Shown == a then
        return
    end
    b.Shown = a
    local c = b.Panel
    local d = UDim2.new(0, - ((b.Scale.Scale * 300) + 40), b.ShownPosition.Y.Scale, b.ShownPosition.Y.Offset)
    if a then
        if not c.Visible then
            c.Position = d
        end
        c.Visible = true
        b.Resize()
        TweenHelper.Play(c, Config.Slow, {Position = b.ShownPosition}, false, Enum.EasingStyle.Quint)
    else
        TweenHelper.Play(c, Config.Slow, {Position = d}, true, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        if not b.Shown then
            c.Visible = false
        end
    end
end
local function UpdateQuestsVisibility()
    local a = UIState.Quests
    if a then
        SpawnTracked(SetQuestsVisible, ZapLib.Settings.Quests and (a.Count > 0))
    end
end
local function BuildMainGui()
    local a = GetGuiParent()
    for a, a in ipairs(a:GetChildren()) do
        if a.Name == "ZapLib" then
            a:Destroy()
        end
    end
    local b = CreateElement("ScreenGui", {
        Name = "ZapLib", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999, IgnoreGuiInset = true
    })
    pcall(function()
        b.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    end)
    UIState.Gui = b
    UIState.Active = {}
    UIState.Order = 0
    local c = CreateElement("UIScale", {Name = "Scale"})
    UIState.NotificationScale = c
    UIState.Notifications = CreateElement("Frame", {
        Name = "Notifications", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, - 16, 1, - 8), Size = UDim2.new(0, 300, 1, - 24), Parent = b
    }, {
        CreateListLayout(0, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom), c
    })
    local d = CreateElement("UIScale", {Name = "Scale"})
    local e = CreateElement("TextLabel", {
        Name = "Count", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.new(0, 40, 0, 16), Text = "0", FontFace = Fonts.Bold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, Theme = {TextColor3 = "TextMuted"}
    })
    local f = CreateElement("Frame", {
        Name = "Header", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = 1
    }, {
        CreateElement("Frame", {
            Name = "Dot", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.new(0, 8, 0, 8), Theme = {BackgroundColor3 = "Accent"}
        }, {CreateCorner(4)}), CreateElement("TextLabel", {
            Name = "Title", Position = UDim2.new(0, 30, 0, 0), Size = UDim2.new(1, - 80, 1, 0), Loc = "Quests", FontFace = Fonts.Bold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Theme = {TextColor3 = "Text"}
        }), e, CreateElement("Frame", {
            Name = "Divider", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 1), Theme = {BackgroundColor3 = "Stroke"}
        })
    })
    local g = CreateListLayout(0)
    local i = CreateElement("ScrollingFrame", {
        Name = "List", Size = UDim2.new(1, 0, 0, 12), AutomaticCanvasSize = Enum.AutomaticSize.None, LayoutOrder = 2, Theme = {ScrollBarImageColor3 = "StrokeStrong"}
    }, {CreatePadding(10, 10, 10, 2), g})
    local f = CreateElement("Frame", {
        Name = "Quests", Position = UDim2.new(0, 16, 0, 64), Size = UDim2.new(0, 300, 0, 60), Visible = false, Active = true, ClipsDescendants = true, Theme = {BackgroundColor3 = "Surface"}, Parent = b
    }, {
        CreateCorner(14), CreateStroke("StrokeAccent"), d, CreateListLayout(0), f, i
    })
    local function j()
        local a = math.ceil(g.AbsoluteContentSize.Y / math.max(d.Scale, 0.01)) + 12
        local b = math.min(a, 250)
        i.CanvasSize = UDim2.new(0, 0, 0, a)
        i.Size = UDim2.new(1, 0, 0, b)
        f.Size = UDim2.new(0, 300, 0, 40 + b)
    end
    g:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(j)
    UIState.Quests = {
        Panel = f,
        List = i,
        Scale = d,
        CountLabel = e,
        Count = 0,
        Shown = false,
        ShownPosition = f.Position,
        Order = 0,
        Resize = j
    }
    MakeDraggable(f, f, nil, function()
        UIState.Quests.ShownPosition = f.Position
    end)
    local function e()
        local a = GetViewportSize(b)
        local a = math.clamp(math.min(a.X / 900, a.Y / 650), 0.65, 1.1) * ZapLib.Settings.Scale
        c.Scale = a
        d.Scale = a
        j()
    end
    WatchSize(b, e)
    ZapLib:OnSettingChanged(function(a)
        if a == "Scale" then
            e()
        elseif a == "Quests" then
            UpdateQuestsVisibility()
        end
    end)
    b.Parent = a
    TrackConnection(b.Destroying, function()
        ZapLib:Destroy()
    end)
end
local function EnsureMainGui()
    if not UIState.Gui then
        InitializeZapLib()
        BuildMainGui()
    end
    return UIState.Gui
end
function InitializeZapLib()
    if ZapLib.Initialized then
        return
    end
    ZapLib.Initialized = true
    Storage.Initialize()
    Storage.LoadSettings()
    DragManager.Connect()
end
ZapLib.CreateNotification = function(a, a)
    if ZapLib.Destroyed then
        return
    end
    a = ((type(a) == "table") and a) or {Content = tostring(a)}
    local b = Translate(a.Title or "Unknown")
    local c = Translate(a.Content or "Unknown")
    local d = a.Duration or 5
    local a = ResolveAssetId(a.Image) or Config.NotificationIcon
    if not ZapLib.Settings.Notifications then
        return {Close = function()
        end}
    end
    if ZapLib.KaitunActive then
        SendCoreNotification(b, c, a, d)
        return {Close = function()
        end}
    end
    EnsureMainGui()
    MaybePurgeBindings()
    UIState.Order += 1
    local e = 8
    local f = UDim2.new(1, 24, 0, 0)
    local a = CreateElement("Frame", {
        Name = "Card", Position = f, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Theme = {BackgroundColor3 = "Surface"}
    }, {
        CreateCorner(10), CreateStroke("StrokeAccent"), CreatePadding(12, 10, 12, 11), CreateListLayout(4), CreateElement("Frame", {
            Name = "TitleRow", Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 1
        }, {
            CreateElement("ImageLabel", {
                Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), Image = a, Theme = {ImageColor3 = "AccentText"}
            }), CreateElement("TextLabel", {
                Name = "Title", Position = UDim2.new(0, 24, 0, 0), Size = UDim2.new(1, - 24, 1, 0), Text = b, FontFace = Fonts.Bold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = {TextColor3 = "Text"}
            })
        }), CreateElement("TextLabel", {
            Name = "Content", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = c, TextWrapped = true, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2, Theme = {TextColor3 = "TextMuted"}
        })
    })
    local b = CreateElement("Frame", {
        Name = "Notification", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = UIState.Order, Parent = UIState.Notifications
    }, {a})
    local c = {Shown = false, Dismissed = false}
    local function g()
        return UDim2.new(1, 0, 0, math.ceil(a.AbsoluteSize.Y / math.max(UIState.NotificationScale.Scale, 0.01)) + e)
    end
    local function e()
        if c.Dismissed then
            return
        end
        c.Dismissed = true
        local c = table.find(UIState.Active, e)
        if c then
            table.remove(UIState.Active, c)
        end
        SpawnTracked(function()
            TweenHelper.Play(a, Config.Normal, {Position = f}, true, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            TweenHelper.Play(b, Config.Normal, {Size = UDim2.new(1, 0, 0, 0)}, true, Enum.EasingStyle.Quint)
            b:Destroy()
        end)
    end
    table.insert(UIState.Active, e)
    if #UIState.Active > Config.MaxNotifications then
        UIState.Active[1]()
    end
    a.InputBegan:Connect(function(a)
        if IsPrimaryInput(a) then
            e()
        end
    end)
    a:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if c.Shown and not c.Dismissed then
            TweenHelper.Play(b, Config.Fast, {Size = g()})
        end
    end)
    SpawnTracked(function()
        task.wait()
        if (c.Dismissed) then
            return
        end
        c.Shown = true
        TweenHelper.Play(b, Config.Normal, {Size = g()}, false, Enum.EasingStyle.Quint)
        task.wait(Config.Normal / 2)
        if (c.Dismissed) then
            return
        end
        TweenHelper.Play(a, Config.Slow, {Position = UDim2.new(0, 0, 0, 0)}, false, Enum.EasingStyle.Quint)
        task.wait(d)
        e()
    end)
    return WrapDispatchMethods({Close = e}, {"Close"})
end
ZapLib.CreateQuest = function(a, a)
    a = ((type(a) == "table") and a) or {}
    a.Destroyed = false
    a.Title = a.Title or ""
    a.Quest = a.Quest or ""
    a.Amount = a.Amount or 0
    a.Progress = a.Progress or 0
    if ZapLib.Destroyed or ZapLib.KaitunActive then
        a.Destroyed = true
        a.Update = function()
        end
        a.Destroy = function()
        end
        return a
    end
    EnsureMainGui()
    MaybePurgeBindings()
    local b = UIState.Quests
    b.Order += 1
    local c = 8
    local d = UDim2.new(- 1, - 24, 0, 0)
    local e = {Shown = false, Completed = false}
    local f = CreateElement("TextLabel", {
        Name = "Title", Size = UDim2.new(1, 0, 0, 16), FontFace = Fonts.Bold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, Theme = {TextColor3 = "AccentText"}
    })
    local g = CreateElement("TextLabel", {
        Name = "Quest", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
    })
    local i = CreateElement("Frame", {
        Name = "Fill", Size = UDim2.new(0, 0, 1, 0), Theme = {BackgroundColor3 = "Accent"}
    }, {CreateCorner(4)})
    local j = CreateElement("Frame", {
        Name = "Track", Size = UDim2.new(1, 0, 0, 8), LayoutOrder = 3, Theme = {BackgroundColor3 = "Raised"}
    }, {CreateCorner(4), i})
    local k = CreateElement("TextLabel", {
        Name = "Progress", Size = UDim2.new(1, 0, 0, 16), FontFace = Fonts.Bold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, LayoutOrder = 4, Theme = {TextColor3 = "TextMuted"}
    })
    local j = CreateElement("Frame", {
        Name = "Entry", Position = d, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Theme = {BackgroundColor3 = "SurfaceHover"}
    }, {
        CreateCorner(10), CreateStroke("Stroke"), CreatePadding(10, 8, 10, 8), CreateListLayout(4), f, g, j, k
    })
    local m = CreateElement("Frame", {
        Name = "QuestHolder", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = b.Order, Parent = b.List
    }, {j})
    local f = BindLocalizedText(f, function()
        return Translate(a.Title)
    end)
    local g = BindLocalizedText(g, function()
        return Translate(a.Quest)
    end)
    local function n()
        return UDim2.new(1, 0, 0, math.ceil(j.AbsoluteSize.Y / math.max(b.Scale.Scale, 0.01)) + c)
    end
    local function c(b)
        RefreshLocBinding(f)
        RefreshLocBinding(g)
        k.Text = FormatCompact(a.Progress) .. "/" .. FormatCompact(a.Amount)
        local a = ((a.Amount == 0) and 0) or math.clamp(a.Progress / a.Amount, 0, 1)
        TweenHelper.Play(i, b or Config.Normal, {Size = UDim2.new(a, 0, 1, 0)}, false, Enum.EasingStyle.Quint)
        local a = a >= 1
        if a ~= e.Completed then
            e.Completed = a
            AnimateThemeColor(i, "BackgroundColor3", (a and "Success") or "Accent", Config.Normal)
            AnimateThemeColor(k, "TextColor3", (a and "Success") or "TextMuted", Config.Normal)
        end
    end
    c(0)
    b.Count += 1
    b.CountLabel.Text = tostring(b.Count)
    UpdateQuestsVisibility()
    j:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if e.Shown and not a.Destroyed then
            TweenHelper.Play(m, Config.Fast, {Size = n()})
        end
    end)
    SpawnTracked(function()
        task.wait()
        if a.Destroyed then
            return
        end
        e.Shown = true
        TweenHelper.Play(m, Config.Normal, {Size = n()}, false, Enum.EasingStyle.Quint)
        task.wait(Config.Normal / 2)
        if a.Destroyed then
            return
        end
        TweenHelper.Play(j, Config.Slow, {Position = UDim2.new(0, 0, 0, 0)}, false, Enum.EasingStyle.Quint)
    end)
    a.Update = function(b, b)
        if a.Destroyed or (type(b) ~= "table") then
            return
        end
        a.Title = b.Title or a.Title
        a.Quest = b.Quest or a.Quest
        a.Amount = b.Amount or a.Amount
        a.Progress = b.Progress or a.Progress
        c()
    end
    a.Destroy = function(c)
        if a.Destroyed then
            return
        end
        a.Destroyed = true
        if ZapLib.Destroyed or not UIState.Quests then
            return
        end
        b.Count = math.max(0, b.Count - 1)
        b.CountLabel.Text = tostring(b.Count)
        SpawnTracked(function()
            TweenHelper.Play(j, Config.Normal, {Position = d}, true, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            TweenHelper.Play(m, Config.Normal, {Size = UDim2.new(1, 0, 0, 0)}, true, Enum.EasingStyle.Quint)
            m:Destroy()
            UpdateQuestsVisibility()
        end)
    end
    return WrapDispatchMethods(a, {"Update", "Destroy"})
end
local function CreateKaitunWindow(a)
    InitializeZapLib()
    local b = GetGuiParent()
    for a, a in ipairs(b:GetChildren()) do
        if a.Name == "KaitunZapLib" then
            a:Destroy()
        end
    end
    local c = 1100
    local d = 620
    local a = {
        Title = (a.Title or "Kaitun"),
        SubTitle = (a.SubTitle or "Premium only"),
        Footer = (a.Footer or "discord.gg/zaphub"),
        Elapsed = 0,
        Running = true,
        Order = 0
    }
    local e = {}
    local g = CreateElement("ScreenGui", {
        Name = "KaitunZapLib", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999999, IgnoreGuiInset = true
    })
    pcall(function()
        g.ScreenInsets = Enum.ScreenInsets.None
    end)
    local function i(a, b)
        return CreateElement("Frame", {
            Name = a, Size = UDim2.new(1, 0, 1, 0), Theme = {BackgroundColor3 = "Accent"}
        }, {
            CreateElement("UIGradient", {
                Rotation = b, Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
    end
    local i = CreateElement("Frame", {
        Name = "Cover", Size = UDim2.new(1, 0, 1, 0), Active = true, Theme = {BackgroundColor3 = "Background"}, Parent = g
    }, {i("GlowTopRight", 135), i("GlowBottomLeft", 315)})
    local i = CreateElement("Frame", {
        Name = "Safe", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = i
    })
    local j = CreateElement("UIScale", {Name = "Scale"})
    local k = CreateElement("Frame", {
        Name = "Canvas", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = i
    }, {j})
    CreateElement("Frame", {
        Name = "Brand", Position = UDim2.new(0, 32, 0, 16), Size = UDim2.new(0, 0, 0, 52), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Parent = k
    }, {
        CreateListLayout(12, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), CreateElement("ImageLabel", {
            Name = "Logo", Size = UDim2.new(0, 52, 0, 52), Image = Config.LogoIcon, LayoutOrder = 1
        }, {CreateCorner(26)}), CreateElement("Frame", {
            Name = "Name", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, LayoutOrder = 2
        }, {
            CreateListLayout(0, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), CreateElement("TextLabel", {
                Name = "Zap", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "Zap", FontFace = Fonts.Heavy, TextSize = 40, LayoutOrder = 1, Theme = {TextColor3 = "Text"}
            }), CreateElement("TextLabel", {
                Name = "Hub", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "Hub", FontFace = Fonts.Heavy, TextSize = 40, LayoutOrder = 2, Theme = {TextColor3 = "AccentText"}
            })
        })
    })
    local n = CreateElement("TextLabel", {
        Name = "Time", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = FormatDuration(0), FontFace = Fonts.Mono, TextSize = 22, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
    })
    CreateElement("Frame", {
        Name = "Timer", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 32, 0, 19), Size = UDim2.new(0, 0, 0, 46), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.3, Parent = k, Theme = {BackgroundColor3 = "Glass"}
    }, {
        CreateCorner(23), CreatePadding(18, 0, 18, 0), CreateListLayout(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), CreateElement("UIStroke", {
            Thickness = 1, Transparency = 0.8, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = {Color = "GlassStroke"}
        }), CreateElement("UIGradient", {
            Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0.35)})
        }), CreateElement("Frame", {
            Name = "Dot", Size = UDim2.new(0, 9, 0, 9), LayoutOrder = 1, Theme = {BackgroundColor3 = "Accent"}
        }, {CreateCorner(5)}), n
    })
    local o = CreateElement("TextLabel", {
        Name = "Title", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 88), Size = UDim2.new(1, - 64, 0, 96), FontFace = Fonts.Heavy, TextSize = 84, TextTruncate = Enum.TextTruncate.AtEnd, Parent = k, Theme = {TextColor3 = "Text"}
    })
    local p = CreateElement("TextLabel", {
        Name = "SubTitle", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 184), Size = UDim2.new(1, - 64, 0, 28), FontFace = Fonts.BoldItalic, TextSize = 20, TextTruncate = Enum.TextTruncate.AtEnd, Parent = k, Theme = {TextColor3 = "AccentText"}
    })
    local o = BindLocalizedText(o, function()
        return Translate(a.Title)
    end)
    local p = BindLocalizedText(p, function()
        return Translate(a.SubTitle)
    end)
    local q = CreateElement("ScrollingFrame", {
        Name = "Stats", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 240), Size = UDim2.new(1, - 64, 1, - 304), ScrollBarThickness = 0, Parent = k
    }, {
        CreateListLayout(10), CreatePadding(4), CreateElement("UISizeConstraint", {MaxSize = Vector2.new(760, math.huge)})
    })
    local r = CreateElement("TextLabel", {
        Name = "Footer", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, - 32, 1, - 20), Size = UDim2.new(0, 0, 0, 24), AutomaticSize = Enum.AutomaticSize.X, FontFace = Fonts.Bold, TextSize = 18, Parent = k, Theme = {TextColor3 = "Text"}
    })
    local r = BindLocalizedText(r, function()
        return Translate(a.Footer)
    end)
    local function s()
        local a = GuiService:GetGuiInset().Y
        i.Position = UDim2.new(0, 0, 0, a)
        i.Size = UDim2.new(1, 0, 1, - a)
        local b = GetViewportSize(g)
        local e = b.X
        local a = math.max(b.Y - a, 1)
        local a = math.clamp(math.min(e / c, a / d), 0.4, 1.5)
        j.Scale = a
        k.Size = UDim2.new(1 / a, 0, 1 / a, 0)
    end
    WatchSize(g, s)
    pcall(function()
        TrackConnection(GuiService:GetPropertyChangedSignal("TopbarInset"), s)
    end)
    local function c()
        n.Text = FormatDuration(a.Elapsed)
    end
    e.SetTitle = function(b, b)
        a.Title = b or a.Title
        RefreshLocBinding(o)
    end
    e.SetSubTitle = function(b, b)
        a.SubTitle = b or a.SubTitle
        RefreshLocBinding(p)
    end
    e.SetFooter = function(b, b)
        a.Footer = b or a.Footer
        RefreshLocBinding(r)
    end
    e.SetTimer = function(b, b)
        a.Elapsed = tonumber(b) or 0
        c()
    end
    e.GetTimer = function(b)
        return a.Elapsed
    end
    e.StartTimer = function(b)
        a.Running = true
    end
    e.StopTimer = function(b)
        a.Running = false
    end
    e.AddStat = function(b, b)
        b = ((type(b) == "table") and b) or {Value = b}
        a.Order += 1
        local b = b
        b.Value = ((b.Value == nil) and 0) or b.Value
        local c = CreateElement("ImageLabel", {
            Name = "Thumbnail", Size = UDim2.new(0, 30, 0, 30), Image = (ResolveAssetId(b.Icon) or Config.StatIcon), LayoutOrder = 1, Theme = {ImageColor3 = "Text"}
        })
        local d = CreateElement("TextLabel", {
            Name = "Amount", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, FontFace = Fonts.Bold, TextSize = 22, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
        })
        local e = CreateElement("TextLabel", {
            Name = "StatName", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, FontFace = Fonts.Medium, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 3, Theme = {TextColor3 = "TextMuted"}
        })
        local a = CreateElement("Frame", {
            Name = "StatFrame", Size = UDim2.new(1, 0, 0, 56), LayoutOrder = a.Order, Parent = q, Theme = {BackgroundColor3 = "Surface"}
        }, {
            CreateCorner(12), CreateStroke("StrokeStrong", 1.5), CreatePadding(16, 0, 16, 0), CreateListLayout(14, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), c, d, e
        })
        local f = BindLocalizedText(e, function()
            return (b.Name and Translate(b.Name)) or ""
        end)
        local function g()
            d.Text = ((type(b.Format) == "function") and tostring(b.Format(b.Value))) or FormatNumber(b.Value)
            RefreshLocBinding(f)
            e.Visible = b.Name ~= nil
        end
        g()
        b.Set = function(a, a)
            b.Value = a
            g()
        end
        b.Get = function(a)
            return b.Value
        end
        b.SetName = function(a, a)
            b.Name = a
            g()
        end
        b.SetIcon = function(a, a)
            c.Image = ResolveAssetId(a) or Config.StatIcon
        end
        b.Destroy = function(b)
            a:Destroy()
        end
        return WrapDispatchMethods(b, {"Set", "SetName", "SetIcon", "Destroy"})
    end
    e.Destroy = function(a)
        ZapLib:Destroy()
    end
    SpawnTracked(function()
        local b = os.clock()
        while not ZapLib.Destroyed do
            task.wait(1)
            local d = os.clock()
            if (a.Running) then
                a.Elapsed +=(d - b)
                c()
            end
            b = d
        end
    end)
    e.Gui = g
    UIState.KaitunGui = g
    g.Parent = b
    TrackConnection(g.Destroying, function()
        ZapLib:Destroy()
    end)
    return WrapDispatchMethods(e, {"SetTitle", "SetSubTitle", "SetFooter", "SetTimer", "StartTimer", "StopTimer", "AddStat", "Destroy"})
end
local function ShowKeySystem(a, b)
    local c = GetGuiParent()
    for a, a in ipairs(c:GetChildren()) do
        if a.Name == "ZapLibKey" then
            a:Destroy()
        end
    end
    local d = ZapLib.Settings.AnimationMode ~= "Basic"
    local e = ZapLib.Generation
    local f = {
        Result = false,
        Key = nil,
        Done = false,
        Busy = false,
        Status = "Get a key from our website to continue.",
        StatusToken = "TextDim",
        CheckText = "Check Key",
        Faders = {}
    }
    local function i(a)
        if d then
            task.wait(a)
        end
    end
    local function d(a)
        table.insert(DispatchQueue.Queue, {Function = a, Args = table.pack(), Done = false})
    end
    local function j(a, b)
        TrackConnection(a, function()
            d(b)
        end)
    end
    local function o(a, b, c)
        table.insert(f.Faders, {Object = a, Property = b, Shown = c})
        a[b] = 1
        return a
    end
    local function p(a, b)
        for c, c in ipairs(f.Faders) do
            TweenHelper.Play(c.Object, b, {[c.Property] = ((a and c.Shown) or 1)})
        end
    end
    local g = CreateElement("BlurEffect", {Name = "ZapLibKeyBlur", Size = 0, Parent = Lighting})
    local q = CreateElement("ScreenGui", {
        Name = "ZapLibKey", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999999999, IgnoreGuiInset = true
    })
    pcall(function()
        q.ScreenInsets = Enum.ScreenInsets.None
    end)
    UIState.KeyGui = q
    UIState.KeyBlur = g
    local r = CreateElement("Frame", {
        Name = "Overlay", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Active = true, Parent = q, Theme = {BackgroundColor3 = "Overlay"}
    })
    local s = CreateElement("UIScale", {Name = "Scale"})
    local v = CreateStroke("StrokeAccent")
    local x = CreateElement("Frame", {
        Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 0, 0, 0), ClipsDescendants = true, Active = true, Parent = q, Theme = {BackgroundColor3 = "Background"}
    }, {CreateCorner(18), v, s})
    local y = CreateElement("ImageLabel", {
        Name = "IntroLogo", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 0, 0, 0), Image = ((a.Logo and ResolveAssetId(a.Logo)) or Config.LogoIcon), ImageTransparency = 1, ZIndex = 10, Parent = x
    }, {CreateCorner(26)})
    o(CreateElement("Frame", {
        Name = "Glow", Size = UDim2.new(1, 0, 0, 120), Parent = x, Theme = {BackgroundColor3 = "Accent"}
    }, {
        CreateCorner(18), CreateElement("UIGradient", {
            Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)})
        })
    }), "BackgroundTransparency", 0)
    local function z(a, b, c)
        local b = o(CreateElement("ImageLabel", {
            Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), Image = b, Theme = {ImageColor3 = "TextMuted"}
        }), "ImageTransparency", 0)
        local a = o(CreateElement("TextButton", {
            Name = a, AnchorPoint = Vector2.new(c, 0), Position = UDim2.new(c, ((c == 1) and - 16) or 16, 0, 16), Size = UDim2.new(0, 32, 0, 32), ZIndex = 3, Parent = x, Theme = {BackgroundColor3 = "Surface"}
        }, {CreateCorner(9), o(CreateStroke("Stroke"), "Transparency", 0), b}), "BackgroundTransparency", 0)
        j(a.MouseEnter, function()
            AnimateThemeColor(a, "BackgroundColor3", "SurfaceHover")
            AnimateThemeColor(b, "ImageColor3", "Text")
        end)
        j(a.MouseLeave, function()
            AnimateThemeColor(a, "BackgroundColor3", "Surface")
            AnimateThemeColor(b, "ImageColor3", "TextMuted")
        end)
        return a
    end
    local A = (a.DiscordLink and z("Discord", ResolveAssetId(a.DiscordIcon) or "rbxassetid://111807533737630", 0)) or nil
    local z = z("Close", Config.CloseIcon, 1)
    local B = {
        CreateListLayout(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center),
        o(CreateElement("ImageLabel", {
            Name = "Logo", Size = UDim2.new(0, 36, 0, 36), Image = ((a.Logo and ResolveAssetId(a.Logo)) or Config.LogoIcon), LayoutOrder = 1
        }, {CreateCorner(18)}), "ImageTransparency", 0)
    }
    if a.Title then
        table.insert(B, o(CreateElement("TextLabel", {
            Name = "Title", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = a.Title, FontFace = Fonts.Heavy, TextSize = 28, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
        }), "TextTransparency", 0))
    else
        table.insert(B, CreateElement("Frame", {
            Name = "Name", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, LayoutOrder = 2
        }, {
            CreateListLayout(0, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), o(CreateElement("TextLabel", {
                Name = "Zap", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "Zap", FontFace = Fonts.Heavy, TextSize = 28, LayoutOrder = 1, Theme = {TextColor3 = "Text"}
            }), "TextTransparency", 0), o(CreateElement("TextLabel", {
                Name = "Hub", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Text = "Hub", FontFace = Fonts.Heavy, TextSize = 28, LayoutOrder = 2, Theme = {TextColor3 = "AccentText"}
            }), "TextTransparency", 0)
        }))
    end
    CreateElement("Frame", {
        Name = "Brand", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.new(0, 0, 0, 40), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Parent = x
    }, B)
    local B = o(CreateElement("TextLabel", {
        Name = "Subtitle", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 66), Size = UDim2.new(1, - 48, 0, 18), TextSize = 14, Parent = x, Theme = {TextColor3 = "TextMuted"}
    }), "TextTransparency", 0)
    BindLocalizedText(B, function()
        return Translate(a.Subtitle or "Key System")
    end)
    local B = o(CreateStroke("Stroke"), "Transparency", 0)
    local E = o(CreateElement("TextBox", {
        Name = "KeyBox", Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, - 28, 1, 0), BackgroundTransparency = 1, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, TextEditable = false, LocPlaceholder = "Paste your key here", Theme = {TextColor3 = "Text", PlaceholderColor3 = "TextDim"}
    }), "TextTransparency", 0)
    local F = o(CreateElement("Frame", {
        Name = "Input", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 100), Size = UDim2.new(1, - 48, 0, 44), Parent = x, Theme = {BackgroundColor3 = "Surface"}
    }, {CreateCorner(11), B, E}), "BackgroundTransparency", 0)
    local G = o(CreateElement("TextLabel", {
        Name = "Status", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 152), Size = UDim2.new(1, - 48, 0, 16), TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, Parent = x, Theme = {TextColor3 = "TextDim"}
    }), "TextTransparency", 0)
    local H = BindLocalizedText(G, function()
        return Translate(f.Status)
    end)
    local I = o(CreateElement("TextButton", {
        Name = "GetKey", Position = UDim2.new(0, 24, 0, 180), Size = UDim2.new(0.5, - 30, 0, 42), FontFace = Fonts.SemiBold, TextSize = 14, Loc = "Copy Key Link", Parent = x, Theme = {BackgroundColor3 = "Raised", TextColor3 = "Text"}
    }, {CreateCorner(11), o(CreateStroke("Stroke"), "Transparency", 0)}), "BackgroundTransparency", 0)
    o(I, "TextTransparency", 0)
    local m = o(CreateElement("TextButton", {
        Name = "CheckKey", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 24, 0, 180), Size = UDim2.new(0.5, - 30, 0, 42), FontFace = Fonts.Bold, TextSize = 14, Parent = x, Theme = {BackgroundColor3 = "Accent", TextColor3 = "AccentInk"}
    }, {CreateCorner(11)}), "BackgroundTransparency", 0)
    o(m, "TextTransparency", 0)
    local D = BindLocalizedText(m, function()
        return TranslateFormat(f.CheckText)
    end)
    local J = nil
    if a.Note then
        J = o(CreateElement("TextButton", {
            Name = "Note", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 236), Size = UDim2.new(1, - 48, 0, 16), BackgroundTransparency = 1, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, Parent = x, Theme = {TextColor3 = "TextDim"}
        }), "TextTransparency", 0)
        BindLocalizedText(J, function()
            return Translate(a.Note)
        end)
    end
    local o = (a.Note and 268) or 246
    WatchSize(q, function()
        local a = GetViewportSize(q)
        s.Scale = math.clamp(math.min(a.X / 620, a.Y / 420), 0.6, 1.25) * ZapLib.Settings.Scale
    end)
    local function s(a, b)
        f.Status = a
        RefreshLocBinding(H)
        AnimateThemeColor(G, "TextColor3", b or "TextDim", Config.Normal)
    end
    local function C(a)
        f.CheckText = a
        RefreshLocBinding(D)
    end
    local function D(a, b)
        if ExecutorFS.SetClipboard and a then
            pcall(ExecutorFS.SetClipboard, a)
            s(b, "AccentText")
        else
            s("Your executor does not support the clipboard.", "Danger")
        end
    end
    local function k()
        local a = UDim2.new(0.5, 0, 0, 100)
        for b, b in ipairs({8, - 8, 5, - 5, 2, 0}) do
            TweenHelper.Play(F, 0.05, {
                Position = UDim2.new(a.X.Scale, a.X.Offset + b, a.Y.Scale, a.Y.Offset)
            }, false, Enum.EasingStyle.Sine)
            i(0.05)
        end
        TweenHelper.Set(F, {Position = a})
    end
    local function F(a)
        E.TextEditable = false
        p(false, Config.Normal)
        i(Config.Normal)
        TweenHelper.Play(x, Config.Slow, {Size = UDim2.new(0, 80, 0, 80)}, false, Enum.EasingStyle.Quint)
        TweenHelper.Play(y, Config.Slow, {ImageTransparency = 0, Size = UDim2.new(0, 48, 0, 48)}, false, Enum.EasingStyle.Quint)
        if a then
            AnimateThemeColor(v, "Color", "Success", Config.Normal)
        end
        i(0.9)
        TweenHelper.Play(y, Config.Slow, {ImageTransparency = 1, Size = UDim2.new(0, 0, 0, 0)}, false, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        TweenHelper.Play(x, Config.Slow, {Size = UDim2.new(0, 0, 0, 0)}, false, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        TweenHelper.Play(r, Config.Slow, {BackgroundTransparency = 1})
        TweenHelper.Play(g, Config.Slow, {Size = 0})
        i(Config.Slow)
    end
    local function v(a)
        SpawnTracked(function()
            pcall(F, a)
            f.Done = true
        end)
    end
    local function F()
        if f.Busy or f.Done then
            return
        end
        local c = (string.gsub(E.Text, "%s", ""))
        if c == "" then
            s("Paste your key first.", "Danger")
            k()
            return
        end
        f.Busy = true
        C("Checking...")
        AnimateThemeColor(m, "BackgroundColor3", "AccentHover")
        s("Validating the key...", "TextMuted")
        local b, d = b(c)
        if b then
            f.Result = true
            f.Key = c
            if a.SavePath then
                pcall(FileSystem.WriteFile, a.SavePath, c)
            end
            C("Key Valid")
            AnimateThemeColor(m, "BackgroundColor3", "Success")
            s("The key is valid. Loading...", "Success")
            ZapLib:CreateNotification({
                Title = (a.Title or "ZapHub"), Content = "The key is valid. Loading...", Duration = 4, Image = a.Logo
            })
            i(0.6)
            v(true)
            return
        end
        C("Check Key")
        AnimateThemeColor(m, "BackgroundColor3", "Accent")
        s(d or "Unexpected error occurred. Please try again.", "Danger")
        f.Busy = false
        k()
    end
    j(E.Focused, function()
        AnimateThemeColor(B, "Color", "Accent")
    end)
    TrackConnection(E.FocusLost, function(a)
        d(function()
            AnimateThemeColor(B, "Color", "Stroke")
            if (a) then
                F()
            end
        end)
    end)
    j(m.MouseEnter, function()
        if not f.Busy then
            AnimateThemeColor(m, "BackgroundColor3", "AccentHover")
        end
    end)
    j(m.MouseLeave, function()
        if not f.Busy then
            AnimateThemeColor(m, "BackgroundColor3", "Accent")
        end
    end)
    j(I.MouseEnter, function()
        AnimateThemeColor(I, "BackgroundColor3", "SurfaceActive")
    end)
    j(I.MouseLeave, function()
        AnimateThemeColor(I, "BackgroundColor3", "Raised")
    end)
    j(m.Activated, F)
    j(I.Activated, function()
        D(a.KeyLink, "The key link was copied to the clipboard.")
    end)
    if A then
        j(A.Activated, function()
            D(a.DiscordLink, "The Discord invite was copied to the clipboard.")
        end)
    end
    if J then
        j(J.MouseEnter, function()
            AnimateThemeColor(J, "TextColor3", "AccentText")
        end)
        j(J.MouseLeave, function()
            AnimateThemeColor(J, "TextColor3", "TextDim")
        end)
        j(J.Activated, function()
            D(a.NoteLink or a.DiscordLink, "The Discord invite was copied to the clipboard.")
        end)
    end
    j(z.Activated, function()
        if f.Busy or f.Done then
            return
        end
        f.Busy = true
        v(false)
    end)
    q.Parent = c
    TweenHelper.Play(g, 0.8, {Size = 16})
    TweenHelper.Play(r, 0.8, {BackgroundTransparency = 0.45})
    TweenHelper.Play(x, 0.7, {Size = UDim2.new(0, 80, 0, 80)}, false, Enum.EasingStyle.Back)
    TweenHelper.Play(y, 0.7, {ImageTransparency = 0, Size = UDim2.new(0, 48, 0, 48)}, false, Enum.EasingStyle.Back)
    i(1.4)
    TweenHelper.Play(y, Config.Normal, {ImageTransparency = 1, Size = UDim2.new(0, 36, 0, 36)})
    TweenHelper.Play(x, 0.7, {Size = UDim2.new(0, 420, 0, o)}, false, Enum.EasingStyle.Quint)
    i(0.35)
    p(true, 0.4)
    E.TextEditable = true
    while not f.Done and not ZapLib.Destroyed and (ZapLib.Generation == e) do
        task.wait()
    end
    UIState.KeyGui = nil
    UIState.KeyBlur = nil
    pcall(function()
        q:Destroy()
    end)
    pcall(function()
        g:Destroy()
    end)
    return f.Result, f.Key
end
ZapLib.CreateKeySystem = function(a, a)
    if ZapLib.Destroyed then
        return false, nil
    end
    a = ((type(a) == "table") and a) or {}
    InitializeZapLib()
    local b = ((type(a.Validate) == "function") and a.Validate) or function()
        return false, "Unexpected error occurred. Please try again."
    end
    local function c(a)
        local a, b, c = pcall(b, a)
        if not a then
            warn("[ZapLib] Key System Error: ", b)
            return nil, "Unexpected error occurred. Please try again."
        end
        return b, c
    end
    local b = a.SavePath
    if b then
        local d = string.match(b, "^(.*)/[^/]+$")
        local e = nil
        pcall(function()
            if d and not FileSystem.IsFolder(d) then
                FileSystem.MakeFolder(d)
            end
            if FileSystem.IsFile(b) then
                e = (string.gsub(FileSystem.ReadFile(b), "%s", ""))
            end
        end)
        if e and (e ~= "") then
            local c, d = c(e)
            if c then
                ZapLib:CreateNotification({
                    Title = (a.Title or "ZapHub"), Content = "The saved key is valid. Loading...", Duration = 4, Image = a.Logo
                })
                return true, e
            end
            if c == false then
                pcall(FileSystem.DeleteFile, b)
            end
            ZapLib:CreateNotification({
                Title = (a.Title or "ZapHub"), Content = (((c == false) and "The saved key is invalid. Opening the key system...") or d or "Unexpected error occurred. Please try again."), Duration = 5, Image = a.Logo
            })
        end
    end
    return ShowKeySystem(a, c)
end
local function CreateStandardWindow(d)
    EnsureMainGui()
    local e = Storage.LoadFlags()
    local f = UIState.Gui
    local g = Config.WindowWidth
    local j = Config.WindowHeight
    local n = {}
    local o = {
        Open = false,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Closing = false,
        PopupOpen = false,
        Order = 0,
        LastTab = nil
    }
    local d = d.Name or "ZapLib | By 'zap_xyz' and '1dnt'"
    local p = CreateElement("UIScale", {Name = "Scale"})
    local s = CreateElement("UIScale", {Name = "Scale"})
    local function u(a, b, c, d)
        local b = CreateElement("ImageLabel", {
            Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), Image = b, Theme = {ImageColor3 = "TextMuted"}
        })
        local a = CreateElement("TextButton", {
            Name = a, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, c, 0.5, 0), Size = UDim2.new(0, 32, 0, 32), Theme = {BackgroundColor3 = "Surface"}
        }, {CreateCorner(8), CreateStroke("Stroke"), b})
        ConnectDesktopOnly(a.MouseEnter, function()
            AnimateThemeColor(a, "BackgroundColor3", d)
            AnimateThemeColor(b, "ImageColor3", ((d == "Danger") and "Knob") or "Text")
        end)
        ConnectDesktopOnly(a.MouseLeave, function()
            AnimateThemeColor(a, "BackgroundColor3", "Surface")
            AnimateThemeColor(b, "ImageColor3", "TextMuted")
        end)
        return a
    end
    local x = CreateElement("TextLabel", {
        Name = "UITitle", Position = UDim2.new(0, 56, 0, 0), Size = UDim2.new(1, - 170, 1, 0), FontFace = Fonts.Bold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = {TextColor3 = "Text"}
    })
    local y = BindLocalizedText(x, function()
        return Translate(d)
    end)
    local z = u("MinimizeButton", Config.MinimizeIcon, - 54, "SurfaceActive")
    local u = u("CloseButton", Config.CloseIcon, - 14, "Danger")
    local x = CreateElement("Frame", {
        Name = "Top", Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true
    }, {
        CreateElement("ImageLabel", {
            Name = "Logo", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.new(0, 30, 0, 30), Image = Config.LogoIcon
        }, {CreateCorner(15)}), x, z, u, CreateElement("Frame", {
            Name = "Divider", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 1), Theme = {BackgroundColor3 = "Stroke"}
        })
    })
    local B = CreateElement("ScrollingFrame", {
        Name = "Tabs", Position = UDim2.new(0, 0, 0, 52), Size = UDim2.new(0, 200, 1, - 108)
    }, {CreatePadding(12), CreateListLayout(6)})
    local E = CreateElement("Frame", {
        Name = "Pages", Position = UDim2.new(0, 201, 0, 52), Size = UDim2.new(1, - 201, 1, - 108), BackgroundTransparency = 1, ClipsDescendants = true
    })
    local H = CreateElement("ImageLabel", {
        Name = "Avatar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.new(0, 34, 0, 34), Image = "rbxasset://textures/ui/GuiImagePlaceholder.png", BackgroundTransparency = 0, Theme = {BackgroundColor3 = "Raised"}
    }, {CreateCorner(17), CreateStroke("StrokeStrong")})
    local I = CreateElement("TextLabel", {
        Name = "WelcomeText", Position = UDim2.new(0, 60, 0, 0), Size = UDim2.new(1, - 130, 1, 0), FontFace = Fonts.SemiBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = {TextColor3 = "Text"}
    })
    BindLocalizedText(I, function()
        return TranslateFormat("Welcome, %s", MaskUsername(LocalPlayer.Name))
    end)
    local G = CreateElement("ImageLabel", {
        Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Image = Config.SettingsIcon, Theme = {ImageColor3 = "TextMuted"}
    })
    local J = CreateElement("TextButton", {
        Name = "SettingsButton", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.new(0, 34, 0, 34), Theme = {BackgroundColor3 = "Surface"}
    }, {CreateCorner(10), CreateStroke("Stroke"), G})
    local I = CreateElement("Frame", {
        Name = "Bottom", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, Active = true
    }, {
        H, I, J, CreateElement("Frame", {
            Name = "Divider", Size = UDim2.new(1, 0, 0, 1), Theme = {BackgroundColor3 = "Stroke"}
        })
    })
    local K = CreateElement("TextLabel", {
        Name = "Title", Size = UDim2.new(1, 0, 0, 22), Loc = "Close ZapHub?", FontFace = Fonts.Bold, TextSize = 17, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Theme = {TextColor3 = "Text"}
    })
    local L = CreateElement("TextLabel", {
        Name = "Warning", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Loc = "All running functions and loops will be stopped immediately. To reopen it, re-execute your script.", TextWrapped = true, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2, Theme = {TextColor3 = "TextMuted"}
    })
    local Q = CreateElement("TextButton", {
        Name = "Cancel", Size = UDim2.new(0.5, - 6, 1, 0), Loc = "Cancel", FontFace = Fonts.SemiBold, TextSize = 14, LayoutOrder = 1, Theme = {BackgroundColor3 = "Raised", TextColor3 = "Text"}
    }, {CreateCorner(10), CreateStroke("Stroke")})
    local S = CreateElement("TextButton", {
        Name = "Button", Size = UDim2.new(0.5, - 6, 1, 0), Loc = "Close", FontFace = Fonts.Bold, TextSize = 14, LayoutOrder = 2, Theme = {BackgroundColor3 = "Danger", TextColor3 = "Knob"}
    }, {CreateCorner(10)})
    local T = CreateElement("Frame", {
        Name = "Handler", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = 3
    }, {CreateListLayout(12, Enum.FillDirection.Horizontal), Q, S})
    local K = CreateElement("CanvasGroup", {
        Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 20), Size = UDim2.new(0, 340, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, GroupTransparency = 1, Theme = {BackgroundColor3 = "Surface"}
    }, {
        CreateCorner(14), CreateStroke("StrokeAccent"), CreatePadding(20), CreateListLayout(12), K, L, T
    })
    local L = CreateElement("Frame", {
        Name = "ClosePopUp", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Active = true, ZIndex = 100, Theme = {BackgroundColor3 = "Overlay"}
    }, {CreateCorner(16), K})
    local T = CreateElement("Frame", {
        Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 1.5, 0), Size = UDim2.new(0, g, 0, j), Visible = false, Active = true, Theme = {BackgroundColor3 = "Background"}, Parent = f
    }, {
        CreateCorner(16), CreateStroke("StrokeAccent"), p, CreateElement("UIAspectRatioConstraint", {AspectRatio = (g / j), DominantAxis = Enum.DominantAxis.Width}), x, B, CreateElement("Frame", {
            Name = "SidebarDivider", Position = UDim2.new(0, 200, 0, 52), Size = UDim2.new(0, 1, 1, - 108), Theme = {BackgroundColor3 = "Stroke"}
        }), E, I, L
    })
    local V = CreateElement("TextLabel", {
        Name = "Label", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, FontFace = Fonts.Bold, TextSize = 14, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
    })
    local D = BindLocalizedText(V, function()
        return TranslateFormat((o.Open and "Close") or "Open")
    end)
    local V = CreateElement("TextButton", {
        Name = "ToggleButton", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.new(0, 0, 0, 42), AutomaticSize = Enum.AutomaticSize.X, Theme = {BackgroundColor3 = "Surface"}, Parent = f
    }, {
        CreateCorner(21), CreateStroke("StrokeAccent"), s, CreatePadding(7, 0, 16, 0), CreateListLayout(8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center), CreateElement("ImageLabel", {
            Name = "Logo", Size = UDim2.new(0, 28, 0, 28), Image = Config.LogoIcon, LayoutOrder = 1
        }, {CreateCorner(14)}), V
    })
    local function X(a)
        local b = GetViewportSize(f)
        local c = ZapLib.Settings.Scale
        TweenHelper.Play(p, a or 0, {
            Scale = (math.clamp(math.min((b.X - 24) / g, (b.Y - 24) / j), 0.5, 1.25) * c)
        }, false, Enum.EasingStyle.Quint)
        TweenHelper.Play(s, a or 0, {
            Scale = (math.clamp(math.min(b.X / 900, b.Y / 650) + 0.2, 0.8, 1.2) * c)
        }, false, Enum.EasingStyle.Quint)
    end
    WatchSize(f, function()
        X()
    end)
    task.spawn(function()
        local a, b = pcall(Players.GetUserThumbnailAsync, Players, LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        if (a and H.Parent) then
            H.Image = b
        end
    end)
    local function a(a)
        if o.Open == a then
            return
        end
        o.Open = a
        RefreshLocBinding(D)
        if a then
            T.Visible = true
            TweenHelper.Play(T, Config.Slow, {Position = o.Position}, false, Enum.EasingStyle.Quint)
        else
            local a = UDim2.new(o.Position.X.Scale, o.Position.X.Offset, o.Position.Y.Scale + 1, o.Position.Y.Offset)
            SpawnTracked(function()
                TweenHelper.Play(T, Config.Slow, {Position = a}, true, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                if not o.Open then
                    T.Visible = false
                end
            end)
        end
    end
    local function g(a)
        o.PopupOpen = a
        if a then
            L.Visible = true
            TweenHelper.Play(L, Config.Normal, {BackgroundTransparency = 0.45})
            TweenHelper.Play(K, Config.Slow, {GroupTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0)}, false, Enum.EasingStyle.Quint)
        else
            TweenHelper.Play(K, Config.Normal, {GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 20)})
            SpawnTracked(function()
                TweenHelper.Play(L, Config.Normal, {BackgroundTransparency = 1}, true)
                if (not o.PopupOpen) then
                    L.Visible = false
                end
            end)
        end
    end
    local function i()
        o.Position = T.Position
    end
    MakeDraggable(x, T, nil, i)
    MakeDraggable(I, T, nil, i)
    MakeDraggable(V, V, function()
        a(not o.Open)
    end)
    table.insert(GlobalInputHooks.Began, function(b)
        if (b.KeyCode == Config.ToggleKey) and not UserInputService:GetFocusedTextBox() then
            a(not o.Open)
        end
    end)
    z.MouseButton1Click:Connect(function()
        a(false)
    end)
    u.MouseButton1Click:Connect(function()
        if not o.Closing then
            g(true)
        end
    end)
    Q.MouseButton1Click:Connect(function()
        g(false)
    end)
    S.MouseButton1Click:Connect(function()
        if o.Closing then
            return
        end
        o.Closing = true
        g(false)
        ZapLib:CreateNotification({Title = "Closing ZapHub", Content = "ZapHub is closing. All running functions and loops will be stopped immediately. To reopen it, re-execute your script."})
        DelayTracked(Config.CloseDelay, function()
            ZapLib:Destroy()
        end)
    end)
    local b
    local function c(a, c, d)
        o.Order += 1
        local e = {Name = a, Internal = d, Functions = {}, Count = 0}
        e.Page = CreateElement("Frame", {
            Name = "Page", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = E
        })
        e.Scroll = CreateElement("ScrollingFrame", {
            Name = "Scroll", Size = UDim2.new(1, 0, 1, 0), Parent = e.Page, Theme = {ScrollBarImageColor3 = "StrokeStrong"}
        }, {CreatePadding(14, 12, 16, 12), CreateListLayout(8)})
        if d then
            e.Style = function(a)
                AnimateThemeColor(J, "BackgroundColor3", (a and "SurfaceActive") or "Surface")
                AnimateThemeColor(G, "ImageColor3", (a and "AccentText") or "TextMuted")
            end
        else
            local c = CreateElement("ImageLabel", {
                Name = "Icon", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Image = (ResolveAssetId(c) or Config.DefaultIcon), Theme = {ImageColor3 = "TextMuted"}
            })
            local d = CreateElement("TextLabel", {
                Name = "Label", Position = UDim2.new(0, 44, 0, 0), Size = UDim2.new(1, - 54, 1, 0), FontFace = Fonts.SemiBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = {TextColor3 = "TextMuted"}
            })
            BindLocalizedText(d, function()
                return Translate(a)
            end)
            local a = CreateElement("Frame", {
                Name = "Bar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0, 3, 0, 18), BackgroundTransparency = 1, Theme = {BackgroundColor3 = "Accent"}
            }, {CreateCorner(2)})
            local f = CreateElement("TextButton", {
                Name = "Tab", Size = UDim2.new(1, 0, 0, 40), LayoutOrder = o.Order, Parent = B, Theme = {BackgroundColor3 = "Background"}
            }, {CreateCorner(10), a, c, d})
            e.Button = f
            e.Style = function(b)
                AnimateThemeColor(f, "BackgroundColor3", (b and "SurfaceActive") or "Background")
                AnimateThemeColor(d, "TextColor3", (b and "AccentText") or "TextMuted")
                AnimateThemeColor(c, "ImageColor3", (b and "AccentText") or "TextMuted")
                TweenHelper.Play(a, Config.Fast, {BackgroundTransparency = ((b and 0) or 1)})
            end
            f.MouseButton1Click:Connect(function()
                b(e)
            end)
            ConnectDesktopOnly(f.MouseEnter, function()
                if ZapLib.SelectedTab ~= e then
                    AnimateThemeColor(f, "BackgroundColor3", "SurfaceHover")
                end
            end)
            ConnectDesktopOnly(f.MouseLeave, function()
                if ZapLib.SelectedTab ~= e then
                    AnimateThemeColor(f, "BackgroundColor3", "Background")
                end
            end)
            table.insert(ZapLib.Tabs, e)
        end
        AttachTabControls(e)
        return e
    end
    function b(a)
        local b = ZapLib.SelectedTab
        if b == a then
            return
        end
        ZapLib.SelectedTab = a
        if b then
            b.Style(false)
            b.Page.Visible = false
        end
        a.Style(true)
        a.Page.Position = UDim2.new(0, 0, 0, 14)
        a.Page.Visible = true
        TweenHelper.Play(a.Page, Config.Slow, {Position = UDim2.new(0, 0, 0, 0)}, false, Enum.EasingStyle.Quint)
    end
    local g = c("Settings", Config.SettingsIcon, true)
    ConnectDesktopOnly(J.MouseEnter, function()
        if ZapLib.SelectedTab ~= g then
            AnimateThemeColor(J, "BackgroundColor3", "SurfaceHover")
        end
    end)
    ConnectDesktopOnly(J.MouseLeave, function()
        if ZapLib.SelectedTab ~= g then
            AnimateThemeColor(J, "BackgroundColor3", "Surface")
        end
    end)
    ConnectDesktopOnly(V.MouseEnter, function()
        AnimateThemeColor(V, "BackgroundColor3", "SurfaceHover")
    end)
    ConnectDesktopOnly(V.MouseLeave, function()
        AnimateThemeColor(V, "BackgroundColor3", "Surface")
    end)
    J.MouseButton1Click:Connect(function()
        if ZapLib.SelectedTab == g then
            b(o.LastTab or ZapLib.Tabs[1] or g)
        else
            o.LastTab = ZapLib.SelectedTab
            b(g)
        end
    end)
    n.CreateTab = function(a, a, d)
        local a = c(a or "Tab", d, false)
        if not o.LastTab then
            o.LastTab = a
        end
        if not ZapLib.SelectedTab then
            b(a)
        end
        return a.Functions
    end
    n.SetTitle = function(a, a)
        d = a or d
        RefreshLocBinding(y)
    end
    n.SaveConfig = function(a)
        Storage.Dirty = true
        Storage.Flush()
        return Storage.LastSaved
    end
    n.ExportConfig = function(a)
        return Storage.Encode()
    end
    n.LoadConfig = function(a, a)
        local a = Storage.Decode(a)
        if not a then
            ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Invalid configuration."})
            return false
        end
        Storage.Apply(a)
        ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Configuration loaded and applied."})
        return true
    end
    n.Load = function(b, b, c)
        if (type(c) == "string") and (c ~= "") then
            n:LoadConfig(c)
        end
        if b == "NoGUI" then
            f.Enabled = false
        elseif b == "GUI" then
            f.Enabled = true
            a(true)
        end
    end
    n.Toggle = function(b, b)
        if type(b) == "boolean" then
            a(b)
        else
            a(not o.Open)
        end
    end
    n.Destroy = function(a)
        ZapLib:Destroy()
    end
    ZapLib.Toggle = function(a, a)
        n:Toggle(a)
    end
    local b = ""
    local c = g.Functions
    c:CreateSection("Appearance")
    local d = c:CreateDropdown({
        Name = "Theme", Options = ZapLib:GetThemes(), CurrentOption = ActiveTheme.Name, Internal = true, Callback = function(a)
            if a ~= ActiveTheme.Name then
                ZapLib:SetTheme(a)
            end
        end
    })
    local f = c:CreateDropdown({
        Name = "Language", Options = ZapLib:GetLanguages(), CurrentOption = ZapLib.Settings.Language, Internal = true, Callback = function(a)
            if a ~= ZapLib.Settings.Language then
                ZapLib:SetLanguage(a)
            end
        end
    })
    c:CreateSection("Performance")
    local g = c:CreateDropdown({
        Name = "Animation Mode", Options = {"Smooth", "Basic"}, CurrentOption = ZapLib.Settings.AnimationMode, Internal = true, Callback = function(a)
            if a ~= ZapLib.Settings.AnimationMode then
                ZapLib:SetAnimationMode(a)
            end
        end
    })
    c:CreateParagraph({Title = "Animation Mode", Content = "Smooth uses animated transitions. Basic makes everything instant to save CPU and memory."})
    c:CreateSection("Interface")
    local i = c:CreateToggle({
        Name = "Show Notifications", CurrentValue = ZapLib.Settings.Notifications, Internal = true, Callback = function(a)
            if a ~= ZapLib.Settings.Notifications then
                ZapLib:SetNotificationsEnabled(a)
            end
        end
    })
    local j = c:CreateToggle({
        Name = "Show Quests", CurrentValue = ZapLib.Settings.Quests, Internal = true, Callback = function(a)
            if a ~= ZapLib.Settings.Quests then
                ZapLib:SetQuestsEnabled(a)
            end
        end
    })
    local m = c:CreateSlider({
        Name = "Interface Scale", Range = {0.5, 1.5}, Increment = 0.05, Suffix = "x", CurrentValue = ZapLib.Settings.Scale, Internal = true, CallbackOnRelease = true, Callback = function(a)
            if a ~= ZapLib.Settings.Scale then
                ZapLib:SetInterfaceScale(a)
            end
        end
    })
    c:CreateParagraph({Title = "Interface Scale", Content = "Multiplies the automatic screen scale. It is applied when you release the slider."})
    c:CreateSection("Configuration")
    c:CreateButton({
        Name = "Save Configuration", Callback = function()
            n:SaveConfig()
            ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Configuration saved."})
        end
    })
    c:CreateButton({
        Name = "Export Configuration", Callback = function()
            if ExecutorFS.SetClipboard then
                ExecutorFS.SetClipboard(n:ExportConfig())
                ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Configuration copied to the clipboard."})
            else
                ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Your executor does not support the clipboard."})
                warn("[ZapLib] Configuration: " .. n:ExportConfig())
            end
        end
    })
    c:CreateInput({
        Name = "Import Configuration", PlaceholderText = "Paste a configuration here", Internal = true, Callback = function(a)
            b = a
        end
    })
    c:CreateButton({Name = "Load Configuration", Callback = function()
        n:LoadConfig(b)
    end})
    ZapLib:OnSettingChanged(function(a, b)
        if a == "Theme" then
            d:SetValue(b, true)
        elseif a == "Themes" then
            d:SetOptions(ZapLib:GetThemes())
        elseif a == "Language" then
            f:SetValue(b, true)
        elseif a == "Languages" then
            f:SetOptions(ZapLib:GetLanguages())
        elseif a == "AnimationMode" then
            g:SetValue(b, true)
        elseif a == "Notifications" then
            i:Set(b)
        elseif a == "Quests" then
            j:Set(b)
        elseif a == "Scale" then
            m:Set(b)
            X(Config.Normal)
        end
    end)
    if e then
        ZapLib:CreateNotification({Title = "Configuration Manager", Content = "The saved configuration from a previous session has been loaded correctly."})
    else
        ZapLib:CreateNotification({Title = "Configuration Manager", Content = "Remember that the configuration is saved for future sessions."})
    end
    WrapDispatchMethods(n, {"CreateTab", "SetTitle", "SaveConfig", "LoadConfig", "Load", "Toggle", "Destroy"})
    WrapDispatchMethods(ZapLib, {"Toggle"})
    ZapLib.Window = n
    a(true)
    return n
end
local KeybindManager = {List = {}, Listening = nil, Connected = false}
local function ParseKeyCode(a)
    if typeof(a) == "EnumItem" then
        return a
    end
    if type(a) == "string" then
        local a = (string.gsub(a, "^Enum%.KeyCode%.", ""))
        local a, b = pcall(function()
            return Enum.KeyCode[a]
        end)
        if a then
            return b
        end
    end
    return nil
end
local function ConnectKeybindManager()
    if KeybindManager.Connected then
        return
    end
    KeybindManager.Connected = true
    table.insert(GlobalInputHooks.Began, function(b)
        if b.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end
        local d = KeybindManager.Listening
        if d then
            d.Finish(b.KeyCode)
            return
        end
        if UserInputService:GetFocusedTextBox() then
            return
        end
        for a, a in ipairs(KeybindManager.List) do
            if a.Key and (a.Key == b.KeyCode) and ((os.clock()- a.Cooldown) > Config.KeybindCooldown) then
                a.Press()
            end
        end
    end)
    table.insert(GlobalInputHooks.Ended, function(b)
        for a, a in ipairs(KeybindManager.List) do
            if a.Held and (a.Key == b.KeyCode) then
                a.Release()
            end
        end
    end)
end
local function NoOp()
end
local function CreateButtonState(a, b, d, e)
    local f = {Hovered = false, Pressed = false, Sources = {}}
    local function g(c)
        local b = b
        if f.Pressed and e then
            b = e
        elseif f.Hovered or (next(f.Sources) ~= nil) then
            b = d
        end
        AnimateThemeColor(a, "BackgroundColor3", b, c)
    end
    f.SetActive = function(a, b)
        if (f.Sources[a] == true) == (b == true) then
            return
        end
        f.Sources[a] = (b == true) or nil
        g()
    end
    f.Press = function(a)
        f.Pressed = true
        g(0.08)
        DragManager.Begin(a, NoOp, function()
            f.Pressed = false
            g()
        end)
    end
    ConnectDesktopOnly(a.MouseEnter, function()
        f.Hovered = true
        g()
    end)
    ConnectDesktopOnly(a.MouseLeave, function()
        f.Hovered = false
        g()
    end)
    f.Refresh = g
    return f
end
local function TablesEqual(a, b)
    for a in pairs(a) do
        if not b[a] then
            return false
        end
    end
    for b in pairs(b) do
        if not a[b] then
            return false
        end
    end
    return true
end
function AttachTabControls(b)
    local d = b.Functions
    local e = b.Scroll
    local function f()
        b.Count += 1
        return b.Count
    end
    local function b(a, b, c)
        if a.Flag and not a.Internal then
            ZapLib.Elements[a.Flag] = {Apply = b, Get = c}
        end
    end
    local function j(a, b, c, d, g)
        local c = CreateElement((c and "TextButton") or "Frame", {
            Name = "Row", Size = UDim2.new(1, 0, 0, b), LayoutOrder = f(), Parent = e, Theme = {BackgroundColor3 = "Surface"}
        }, {CreateCorner(10), CreateStroke("Stroke")})
        local b = CreateElement("TextLabel", {
            Name = "Label", Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, - (28 + (d or 70)), 0, g or b), FontFace = Fonts.Medium, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = c, Theme = {TextColor3 = "Text"}
        })
        local a = BindLocalizedText(b, function()
            return Translate(a.Name or "")
        end)
        local d = CreateButtonState(c, "Surface", "SurfaceHover", "SurfaceActive")
        return c, b, a, d
    end
    local function n(a)
        local b = a.Disabled
        a.Locked = (b == true) or ((type(b) == "table") and (b.Value == true))
        if a.Locked then
            a.Callback = nil
        end
        return a.Locked
    end
    local function q(a, b, c)
        if not c.Locked then
            return
        end
        local c = ((type(c.Disabled) == "table") and c.Disabled.Reason) or nil
        AnimateThemeColor(b, "TextColor3", "TextMuted")
        local b = CreateElement("ImageLabel", {
            Name = "DisabledImage", Size = UDim2.new(0, 18, 0, 18), Image = Config.LockIcon, ImageTransparency = 1, LayoutOrder = 1, Theme = {ImageColor3 = "AccentText"}
        })
        local d = CreateElement("TextLabel", {
            Name = "DisabledText", Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY, FontFace = Fonts.SemiBold, TextTransparency = 1, LayoutOrder = 2, Theme = {TextColor3 = "Text"}
        })
        BindLocalizedText(d, function()
            if c then
                return TranslateFormat("Disabled (%s)", Translate(c))
            end
            return TranslateFormat("Disabled")
        end)
        local c = CreateElement("Frame", {
            Name = "Content", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Size = UDim2.new(0, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1
        }, {
            CreateListLayout(8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center), b, d
        })
        local a = CreateElement("TextButton", {
            Name = "DisabledFrame", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 5, Parent = a, Theme = {BackgroundColor3 = "Raised"}
        }, {CreateCorner(10), c})
        local c = {Token = 0}
        local function e(c)
            TweenHelper.Play(a, Config.Fast, {BackgroundTransparency = ((c and 0.1) or 1)})
            TweenHelper.Play(d, Config.Fast, {TextTransparency = ((c and 0) or 1)})
            TweenHelper.Play(b, Config.Fast, {ImageTransparency = ((c and 0) or 1)})
        end
        ConnectDesktopOnly(a.MouseEnter, function()
            e(true)
        end)
        ConnectDesktopOnly(a.MouseLeave, function()
            e(false)
        end)
        a.InputBegan:Connect(function(a)
            if a.UserInputType ~= Enum.UserInputType.Touch then
                return
            end
            c.Token += 1
            local a = c.Token
            e(true)
            DelayTracked(2, function()
                if c.Token == a then
                    e(false)
                end
            end)
        end)
    end
    d.CreateSection = function(a, a)
        local a = {Name = a}
        local b = CreateElement("TextLabel", {
            Name = "Section", Size = UDim2.new(1, 0, 1, - 8), FontFace = Fonts.Bold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Bottom, Theme = {TextColor3 = "AccentText"}
        }, {CreatePadding(4, 0, 4, 0)})
        local c = BindLocalizedText(b, function()
            return Translate(a.Name or "")
        end)
        CreateElement("Frame", {
            Name = "SectionFrame", Size = UDim2.new(1, 0, 0, 34), LayoutOrder = f(), BackgroundTransparency = 1, Parent = e
        }, {
            b, CreateElement("Frame", {
                Name = "Line", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 1), Theme = {BackgroundColor3 = "StrokeAccent"}
            })
        })
        a.Set = function(b, b)
            a.Name = b or a.Name
            RefreshLocBinding(c)
        end
        return a
    end
    d.CreateButton = function(a, a)
        n(a)
        local b, c, d, e = j(a, 44, true)
        local f = CreateElement("ImageLabel", {
            Name = "Icon", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Image = Config.ClickIcon, Parent = b, Theme = {ImageColor3 = "TextMuted"}
        })
        q(b, c, a)
        b.InputBegan:Connect(function(b)
            if IsPrimaryInput(b) and not a.Locked then
                e.Press(b)
            end
        end)
        b.MouseButton1Click:Connect(function()
            if a.Locked then
                return
            end
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback)
            AnimateThemeColor(f, "ImageColor3", "AccentText", 0.08)
            DelayTracked(0.25, function()
                AnimateThemeColor(f, "ImageColor3", "TextMuted", 0.3)
            end)
        end)
        a.Set = function(b, b)
            a.Name = b or a.Name
            RefreshLocBinding(d)
        end
        return a
    end
    d.CreateToggle = function(a, a)
        n(a)
        local c = (not a.Locked and a.Flag) or nil
        local d, e, f, f = j(a, 44, true)
        local g = CreateStroke("Stroke")
        local i = CreateElement("Frame", {
            Name = "Knob", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Theme = {BackgroundColor3 = "TextDim"}
        }, {CreateCorner(9)})
        local j = CreateElement("Frame", {
            Name = "Checkbox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.new(0, 42, 0, 24), Parent = d, Theme = {BackgroundColor3 = "Raised"}
        }, {CreateCorner(12), g, i})
        q(d, e, a)
        local e = false
        if c and (type(ZapLib.Flags[c]) == "boolean") then
            e = ZapLib.Flags[c]
        elseif type(a.CurrentValue) == "boolean" then
            e = a.CurrentValue
        end
        local function k(a)
            AnimateThemeColor(j, "BackgroundColor3", (e and "Accent") or "Raised", a)
            AnimateThemeColor(g, "Color", (e and "Accent") or "Stroke", a)
            AnimateThemeColor(i, "BackgroundColor3", (e and "Knob") or "TextDim", a)
            TweenHelper.Play(i, a, {
                Position = UDim2.new(0, (e and 21) or 3, 0.5, 0)
            })
        end
        local function g(b, d, f)
            b = b == true
            if (b == e) and not f then
                return
            end
            e = b
            k(Config.Fast)
            if c and not a.Internal then
                ZapLib.Flags[c] = e
                Storage.Request()
            end
            if d then
                SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, e)
            end
        end
        k(0)
        if c and (ZapLib.Flags[c] == nil) then
            ZapLib.Flags[c] = e
        end
        b(a, g, function()
            return e
        end)
        d.InputBegan:Connect(function(b)
            if IsPrimaryInput(b) and not a.Locked then
                f.Press(b)
            end
        end)
        d.MouseButton1Click:Connect(function()
            if not a.Locked then
                g(not e, true)
            end
        end)
        if not a.Internal then
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, e)
        end
        a.Set = function(a, a)
            g(a, true)
        end
        a.Get = function(a)
            return e
        end
        return a
    end
    d.CreateSlider = function(a, a)
        n(a)
        local c = (not a.Locked and a.Flag) or nil
        local d = a.Range or {0, 100}
        local f = d[1]
        local d = d[2]
        local g = a.Increment or 1
        local i = math.max(CountDecimals(g), CountDecimals(f))
        local j, k, n, n = j(a, 66, true, 150, 40)
        local m = CreateElement("TextLabel", {
            Name = "SliderValue", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 14, 0, 0), Size = UDim2.new(0, 140, 0, 40), FontFace = Fonts.Bold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right, Parent = j, Theme = {TextColor3 = "TextMuted"}
        })
        local r = CreateElement("Frame", {
            Name = "Bar", Size = UDim2.new(0, 0, 1, 0), Theme = {BackgroundColor3 = "Accent"}
        }, {CreateCorner(3)})
        local s = CreateElement("Frame", {
            Name = "Knob", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0, 16, 0, 16), Theme = {BackgroundColor3 = "Knob"}
        }, {CreateCorner(8), CreateStroke("Accent", 2)})
        local u = CreateElement("Frame", {
            Name = "MainBar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 21, 0, 49), Size = UDim2.new(1, - 42, 0, 6), Parent = j, Theme = {BackgroundColor3 = "Raised"}
        }, {CreateCorner(3), r, s})
        q(j, k, a)
        local k = math.clamp(tonumber(a.CurrentValue) or f, f, d)
        if c and tonumber(ZapLib.Flags[c]) then
            k = math.clamp(tonumber(ZapLib.Flags[c]), f, d)
        end
        local function q(a)
            local a = f + (math.floor(((a - f) / g) + 0.5) * g)
            a = tonumber(string.format("%." .. i .. "f", a))
            return math.clamp(a, f, d)
        end
        local function g()
            local b = ((i > 0) and string.format("%." .. i .. "f", k)) or string.format("%d", k)
            return (a.Suffix and (a.Suffix ~= "") and (b .. " " .. Translate(a.Suffix))) or b
        end
        local g = BindLocalizedText(m, g)
        local function i(a)
            local b = ((d == f) and 0) or ((k - f) / (d - f))
            TweenHelper.Play(r, a, {Size = UDim2.new(b, 0, 1, 0)})
            TweenHelper.Play(s, a, {Position = UDim2.new(b, 0, 0.5, 0)})
            RefreshLocBinding(g)
        end
        local function g(b, d, e, f, g)
            b = q(tonumber(b) or k)
            if (b == k) and not e then
                return
            end
            k = b
            i(f or Config.Normal)
            if c and not a.Internal then
                ZapLib.Flags[c] = k
                if g then
                    Storage.Dirty = true
                else
                    Storage.Request()
                end
            end
            if d then
                SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, k)
            end
        end
        i(0)
        if c and (ZapLib.Flags[c] == nil) then
            ZapLib.Flags[c] = k
        end
        b(a, g, function()
            return k
        end)
        local function b(b, c)
            local b = math.clamp((b - u.AbsolutePosition.X) / math.max(u.AbsoluteSize.X, 1), 0, 1)
            g(f + (b * (d - f)), not a.CallbackOnRelease, false, c, true)
        end
        j.InputBegan:Connect(function(c)
            if a.Locked or not IsPrimaryInput(c) then
                return
            end
            local d = k
            e.ScrollingEnabled = false
            n.SetActive("Drag", true)
            b(c.Position.X, Config.Normal)
            DragManager.Begin(c, function(a)
                b(a.X, Config.Fast)
            end, function()
                e.ScrollingEnabled = true
                n.SetActive("Drag", false)
                if (a.CallbackOnRelease and (k ~= d)) then
                    SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, k)
                end
                if Storage.Dirty then
                    Storage.Request()
                end
            end)
        end)
        if not a.Internal then
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, k)
        end
        a.Set = function(a, a)
            g(a, true, true)
        end
        a.Get = function(a)
            return k
        end
        return a
    end
    d.CreateInput = function(a, a)
        n(a)
        local c = (not a.Locked and a.Flag) or nil
        local d, e, f, f = j(a, 44, false, 230)
        local g = CreateStroke("Stroke")
        local i = CreateElement("TextBox", {
            Name = "TextBox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 10, 0.5, 0), Size = UDim2.new(0, 210, 0, 30), TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Parent = d, LocPlaceholder = function()
                return Translate(a.PlaceholderText or "")
            end, Theme = {BackgroundColor3 = "Raised", TextColor3 = "Text", PlaceholderColor3 = "TextDim"}
        }, {CreateCorner(8), g, CreatePadding(10, 0, 10, 0)})
        q(d, e, a)
        i.TextEditable = not a.Locked
        if c and (type(ZapLib.Flags[c]) == "string") then
            i.Text = ZapLib.Flags[c]
        end
        local function d(b, d)
            b = tostring(b or "")
            i.Text = b
            if c and not a.Internal then
                ZapLib.Flags[c] = b
                Storage.Request()
            end
            if d then
                SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, b)
            end
        end
        b(a, d, function()
            return i.Text
        end)
        i.Focused:Connect(function()
            if a.Locked then
                return
            end
            AnimateThemeColor(g, "Color", "Accent")
            f.SetActive("Focus", true)
        end)
        i.FocusLost:Connect(function()
            AnimateThemeColor(g, "Color", "Stroke")
            f.SetActive("Focus", false)
            local b = i.Text
            if c and not a.Internal then
                ZapLib.Flags[c] = b
                Storage.Request()
            end
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, b)
            if (a.RemoveTextAfterFocusLost) then
                i.Text = ""
            end
        end)
        if c and (ZapLib.Flags[c] == nil) then
            ZapLib.Flags[c] = i.Text
        end
        if not a.Internal and (i.Text ~= "") then
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, i.Text)
        end
        a.Set = function(a, a)
            d(a, true)
        end
        a.Get = function(a)
            return i.Text
        end
        return a
    end
    d.CreateKeybind = function(c, c)
        ConnectKeybindManager()
        n(c)
        local d = (not c.Locked and c.Flag) or nil
        local e, f, i, i = j(c, 44, false, 150)
        local j = CreateStroke("Stroke")
        local k = CreateElement("TextButton", {
            Name = "KeyBox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 10, 0.5, 0), Size = UDim2.new(0, 124, 0, 30), FontFace = Fonts.SemiBold, Parent = e, Theme = {BackgroundColor3 = "Raised", TextColor3 = "Text"}
        }, {CreateCorner(8), j})
        q(e, f, c)
        local e = {
            Key = ParseKeyCode(c.CurrentKeybind),
            Cooldown = 0,
            Held = false,
            Toggled = false
        }
        if d and (ZapLib.Flags[d] ~= nil) then
            e.Key = ParseKeyCode(ZapLib.Flags[d]) or e.Key
        end
        local f = BindLocalizedText(k, function()
            if KeybindManager.Listening == e then
                return TranslateFormat("Select a Key")
            end
            return (e.Key and e.Key.Name) or "None"
        end)
        local function l()
            RefreshLocBinding(f)
            local a = KeybindManager.Listening == e
            i.SetActive("Listen", a)
            AnimateThemeColor(j, "Color", ((a or e.Held) and "Accent") or "Stroke")
            AnimateThemeColor(k, "TextColor3", (a and "TextDim") or (e.Held and "AccentText") or "Text")
        end
        local function f()
            if d and e.Key and not c.Internal then
                ZapLib.Flags[d] = e.Key.Name
                Storage.Request()
            end
        end
        e.Press = function()
            if c.HoldToInteract then
                if e.Held then
                    return
                end
                e.Held = true
                l()
                SpawnTracked(InvokeCallbackSafe, c.Name, c.Callback, true)
            else
                e.Toggled = not e.Toggled
                SpawnTracked(InvokeCallbackSafe, c.Name, c.Callback, e.Toggled)
                AnimateThemeColor(j, "Color", "Accent", 0.08)
                AnimateThemeColor(k, "TextColor3", "AccentText", 0.08)
                DelayTracked(0.2, function()
                    l()
                end)
            end
        end
        e.Release = function()
            if not e.Held then
                return
            end
            e.Held = false
            l()
            SpawnTracked(InvokeCallbackSafe, c.Name, c.Callback, false)
        end
        e.Finish = function(b)
            if (b.Name ~= "Unknown") and (b ~= Enum.KeyCode.Escape) then
                e.Key = b
                f()
            end
            KeybindManager.Listening = nil
            e.Cooldown = os.clock()
            l()
        end
        if not c.Locked then
            table.insert(KeybindManager.List, e)
        end
        l()
        f()
        b(c, function(a)
            local a = ParseKeyCode(a)
            if (a) then
                e.Key = a
                f()
                l()
            end
        end, function()
            return (e.Key and e.Key.Name) or nil
        end)
        k.MouseButton1Click:Connect(function()
            if c.Locked then
                return
            end
            local b = KeybindManager.Listening
            if b and (b ~= e) then
                b.Finish(Enum.KeyCode.Escape)
            end
            KeybindManager.Listening = e
            l()
        end)
        c.Set = function(a, a)
            if typeof(a) ~= "EnumItem" then
                warn("[ZapLib] Tip: Please use Enum.KeyCode: From '" .. tostring(c.Name) .. "' - ZapLib")
            end
            local a = ParseKeyCode(a)
            if a then
                if e.Held then
                    e.Release()
                end
                e.Key = a
                f()
                l()
            end
        end
        c.Get = function(a)
            return e.Key
        end
        return c
    end
    local function a(a, d)
        n(a)
        local g = (not a.Locked and a.Flag) or nil
        local i = table.clone(a.Options or {})
        local j = (d and {}) or nil
        local n = false
        local o = {}
        local p
        local e = CreateElement("Frame", {
            Name = ((d and "MultiDropdownMain") or "DropdownMain"), Size = UDim2.new(1, 0, 0, 44), ClipsDescendants = true, LayoutOrder = f(), Parent = e, Theme = {BackgroundColor3 = "Surface"}
        }, {CreateCorner(10), CreateStroke("Stroke")})
        local f = CreateElement("TextButton", {
            Name = "Header", Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Parent = e
        })
        local r = CreateElement("TextLabel", {
            Name = "NameText", Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(0.5, - 14, 1, 0), FontFace = Fonts.Medium, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = f, Theme = {TextColor3 = "Text"}
        })
        BindLocalizedText(r, function()
            return Translate(a.Name or "")
        end)
        local s = CreateElement("TextLabel", {
            Name = "OptionText", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 42, 0, 0), Size = UDim2.new(0.5, - 50, 1, 0), TextSize = 13, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = f, Theme = {TextColor3 = "TextMuted"}
        })
        local u = CreateElement("ImageLabel", {
            Name = "Icon", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Image = Config.ChevronIcon, Parent = f, Theme = {ImageColor3 = "TextMuted"}
        })
        q(e, r, a)
        local k = CreateButtonState(e, "Surface", "SurfaceHover")
        local q = CreateStroke("Stroke")
        local r = CreateElement("Frame", {
            Name = "Body", Position = UDim2.new(0, 0, 0, 44), Size = UDim2.new(1, 0, 0, 100), BackgroundTransparency = 1, Parent = e
        }, {CreatePadding(10, 2, 10, 10), CreateListLayout(6)})
        local x = CreateElement("TextBox", {
            Name = "Search", Size = UDim2.new(1, 0, 0, 32), TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = r, LocPlaceholder = "Search...", Theme = {BackgroundColor3 = "Raised", TextColor3 = "Text", PlaceholderColor3 = "TextDim"}
        }, {CreateCorner(8), q, CreatePadding(10, 0, 10, 0)})
        local y = CreateElement("ScrollingFrame", {
            Name = "List", Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3, BackgroundTransparency = 0, Parent = r, Theme = {BackgroundColor3 = "Background", ScrollBarImageColor3 = "StrokeStrong"}
        }, {CreateCorner(8), CreatePadding(4), CreateListLayout(2)})
        local z
        local A
        local B
        if d then
            A = CreateStroke("Stroke")
            z = CreateElement("Frame", {
                Name = "Checkbox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 10, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Theme = {BackgroundColor3 = "Raised"}
            }, {CreateCorner(5), A})
            B = CreateElement("TextButton", {
                Name = "TurnAll", Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 2, Parent = r, Theme = {BackgroundColor3 = "Raised"}
            }, {
                CreateCorner(8), CreateElement("TextLabel", {
                    Name = "Text", Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(1, - 44, 1, 0), Loc = "Turn All", FontFace = Fonts.SemiBold, TextXAlignment = Enum.TextXAlignment.Left, Theme = {TextColor3 = "Text"}
                }), z
            })
        end
        local function m(a)
            if d then
                return j[a] == true
            end
            return j == a
        end
        local function E()
            if not d then
                return j
            end
            local a = {}
            for b, b in ipairs(i) do
                if j[b] then
                    table.insert(a, b)
                end
            end
            return a
        end
        local function F()
            if d then
                local a = 0
                for b in pairs(j) do
                    a += 1
                end
                if a == 0 then
                    return TranslateFormat("Select options")
                end
                if a == 1 then
                    return TranslateFormat("An option selected")
                end
                if a == #i then
                    return TranslateFormat("All options selected")
                end
                return TranslateFormat("Options selected")
            end
            return (j and Translate(j)) or TranslateFormat("Select an option")
        end
        local s = BindLocalizedText(s, F)
        local function D()
            local a = 0
            for b, b in ipairs(o) do
                local c = m(b.Name)
                if c then
                    a += 1
                end
                AnimateThemeColor(b.Box, "BackgroundColor3", (c and "Accent") or "Raised")
                AnimateThemeColor(b.BoxStroke, "Color", (c and "Accent") or "Stroke")
                AnimateThemeColor(b.Label, "TextColor3", (c and "AccentText") or "Text")
            end
            if d then
                local a = (#i > 0) and (a == #i)
                AnimateThemeColor(z, "BackgroundColor3", (a and "Accent") or "Raised")
                AnimateThemeColor(A, "Color", (a and "Accent") or "Stroke")
            end
            RefreshLocBinding(s)
        end
        local function m(b)
            local c = E()
            if g and not a.Internal then
                ZapLib.Flags[g] = (d and table.clone(c)) or c
                Storage.Request()
            end
            if b and (d or (c ~= nil)) then
                SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, (d and table.clone(c)) or c)
            end
        end
        local function s()
            return math.clamp((#i * 34) + 8, 42, 178)
        end
        local function v()
            return 44 + 2 + 32 + 6 + ((d and 40) or 0) + s() + 10
        end
        local function z()
            y.Size = UDim2.new(1, 0, 0, s())
            r.Size = UDim2.new(1, 0, 0, v()- 44)
            if n then
                TweenHelper.Play(e, Config.Normal, {Size = UDim2.new(1, 0, 0, v())})
            end
        end
        local function r(a)
            n = a
            k.SetActive("Open", a)
            TweenHelper.Play(u, Config.Normal, {Rotation = ((a and 180) or 0)})
            TweenHelper.Play(e, Config.Slow, {
                Size = UDim2.new(1, 0, 0, (a and v()) or 44)
            }, false, Enum.EasingStyle.Quint)
        end
        local function e(a)
            local b = CreateElement("TextLabel", {
                Name = "Text", Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(1, - 44, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Theme = {TextColor3 = "Text"}
            })
            BindLocalizedText(b, function()
                return Translate(a)
            end)
            local c = CreateStroke("Stroke")
            local d = CreateElement("Frame", {
                Name = "Checkbox", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 10, 0.5, 0), Size = UDim2.new(0, 18, 0, 18), Theme = {BackgroundColor3 = "Raised"}
            }, {CreateCorner((d and 5) or 9), c})
            local e = CreateElement("TextButton", {
                Name = "Option", Size = UDim2.new(1, 0, 0, 32), LayoutOrder = (#o + 1), Parent = y, Theme = {BackgroundColor3 = "Background"}
            }, {CreateCorner(8), b, d})
            ConnectDesktopOnly(e.MouseEnter, function()
                AnimateThemeColor(e, "BackgroundColor3", "SurfaceHover")
            end)
            ConnectDesktopOnly(e.MouseLeave, function()
                AnimateThemeColor(e, "BackgroundColor3", "Background")
            end)
            e.MouseButton1Click:Connect(function()
                p(a)
            end)
            table.insert(o, {
                Name = a, Button = e, Label = b, Box = d, BoxStroke = c
            })
        end
        local function l()
            for a, a in ipairs(o) do
                a.Button:Destroy()
            end
            table.clear(o)
            x.Text = ""
            for a, a in ipairs(i) do
                e(a)
            end
            z()
            D()
        end
        function p(b)
            if a.Locked then
                return
            end
            if d then
                j[b] = not j[b] or nil
                D()
                m(true)
            else
                local a = j ~= b
                j = b
                D()
                if a then
                    m(true)
                end
                r(false)
            end
        end
        local function e(a, b, e)
            if d then
                if type(a) ~= "table" then
                    return
                end
                local d = {}
                for a, a in ipairs(a) do
                    if table.find(i, a) then
                        d[a] = true
                    end
                end
                if not e and TablesEqual(j, d) then
                    return
                end
                j = d
                D()
                m(b)
            else
                if (a == nil) or not table.find(i, a) then
                    return
                end
                if (a == j) and not e then
                    return
                end
                j = a
                D()
                m(b)
            end
        end
        local function c(a)
            if type(a) ~= "table" then
                return
            end
            i = table.clone(a)
            local a = false
            if d then
                for b in pairs(j) do
                    if not table.find(i, b) then
                        j[b] = nil
                        a = true
                    end
                end
            elseif (j ~= nil) and not table.find(i, j) then
                j = nil
            end
            l()
            if a then
                m(true)
            end
        end
        x:GetPropertyChangedSignal("Text"):Connect(function()
            local a = string.lower(x.Text)
            for b, b in ipairs(o) do
                b.Button.Visible = (a == "") or (string.find(string.lower(b.Name), a, 1, true) ~= nil) or (string.find(string.lower(Translate(b.Name)), a, 1, true) ~= nil)
            end
        end)
        x.Focused:Connect(function()
            if a.Locked then
                return
            end
            AnimateThemeColor(q, "Color", "Accent")
            k.SetActive("Search", true)
        end)
        x.FocusLost:Connect(function()
            AnimateThemeColor(q, "Color", "Stroke")
            k.SetActive("Search", false)
        end)
        f.MouseButton1Click:Connect(function()
            if not a.Locked then
                r(not n)
            end
        end)
        if d then
            ConnectDesktopOnly(B.MouseEnter, function()
                AnimateThemeColor(B, "BackgroundColor3", "SurfaceActive")
            end)
            ConnectDesktopOnly(B.MouseLeave, function()
                AnimateThemeColor(B, "BackgroundColor3", "Raised")
            end)
            B.MouseButton1Click:Connect(function()
                if a.Locked then
                    return
                end
                local a = 0
                for b in pairs(j) do
                    a += 1
                end
                if (#i > 0) and (a == #i) then
                    table.clear(j)
                else
                    for a, a in ipairs(i) do
                        j[a] = true
                    end
                end
                D()
                m(true)
            end)
        end
        local f = a.CurrentOption
        if g and (ZapLib.Flags[g] ~= nil) then
            f = ZapLib.Flags[g]
        end
        if d then
            for a, a in ipairs(((type(f) == "table") and f) or {}) do
                if table.find(i, a) then
                    j[a] = true
                end
            end
        elseif (f ~= nil) and table.find(i, f) then
            j = f
        end
        l()
        b(a, function(a, b, c)
            e(a, b, c)
        end, function()
            local a = E()
            return (d and table.clone(a)) or a
        end)
        if g and (ZapLib.Flags[g] == nil) and (d or (j ~= nil)) then
            ZapLib.Flags[g] = (d and table.clone(E())) or j
        end
        if not a.Internal and (d or (j ~= nil)) then
            SpawnTracked(InvokeCallbackSafe, a.Name, a.Callback, (d and table.clone(E())) or j)
        end
        a.Set = function(a, a)
            if type(a) == "table" then
                c(a)
            elseif not d then
                e(a, true, true)
            end
        end
        a.SetOptions = function(a, a)
            c(a)
        end
        a.SetValue = function(a, a, b)
            e(a, not b, true)
        end
        a.Get = function(a)
            local a = E()
            return (d and table.clone(a)) or a
        end
        return a
    end
    d.CreateDropdown = function(b, b)
        return a(b, false)
    end
    d.CreateMultiDropdown = function(b, b)
        return a(b, true)
    end
    d.CreateParagraph = function(a, a)
        local b = CreateElement("TextLabel", {
            Name = "Title", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Fonts.Bold, TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 1, Theme = {TextColor3 = "Text"}
        })
        local c = CreateElement("TextLabel", {
            Name = "Content", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2, Theme = {TextColor3 = "TextMuted"}
        })
        CreateElement("Frame", {
            Name = "Paragraph", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = f(), Parent = e, Theme = {BackgroundColor3 = "Surface"}
        }, {
            CreateCorner(10), CreateStroke("Stroke"), CreatePadding(14, 12, 14, 12), CreateListLayout(4), b, c
        })
        local b = BindLocalizedText(b, function()
            return Translate(a.Title or "")
        end)
        local c = BindLocalizedText(c, function()
            return Translate(a.Content or "")
        end)
        a.Set = function(d, d)
            if type(d) ~= "table" then
                return
            end
            a.Title = d.Title or a.Title
            a.Content = d.Content or a.Content
            RefreshLocBinding(b)
            RefreshLocBinding(c)
        end
        return a
    end
    d.CreateLabel = function(a, a)
        local a = {Text = a}
        local b = CreateElement("TextLabel", {
            Name = "TextLabel", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Theme = {TextColor3 = "TextMuted"}
        })
        CreateElement("Frame", {
            Name = "Label", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = f(), Parent = e, Theme = {BackgroundColor3 = "Surface"}
        }, {
            CreateCorner(10), CreateStroke("Stroke"), CreatePadding(14, 12, 14, 12), b
        })
        local b = BindLocalizedText(b, function()
            return Translate(a.Text or "")
        end)
        a.Set = function(c, c)
            a.Text = c or a.Text
            RefreshLocBinding(b)
        end
        return a
    end
    local a = ZapLib.Generation
    for b, c in pairs(d) do
        d[b] = function(...)
            if ZapLib.Generation ~= a then
                return nil
            end
            local a = RunOnDispatchThread(c, ...)
            if type(a) == "table" then
                WrapDispatchMethods(a, {"Set", "SetValue", "SetOptions"})
            end
            return a
        end
    end
end
local function CleanupUI(c)
    Storage.Flush()
    DragManager.Active = nil
    for a, a in ipairs(Connections) do
        pcall(function()
            a:Disconnect()
        end)
    end
    table.clear(Connections)
    local e = coroutine.running()
    for a in pairs(ActiveThreads) do
        if (a ~= e) and (c or (a ~= DispatchQueue.Thread)) then
            pcall(task.cancel, a)
            ActiveThreads[a] = nil
        end
    end
    TweenHelper.CancelAll()
    local c = {UIState.Gui, UIState.KaitunGui, UIState.KeyGui, UIState.KeyBlur}
    UIState.Gui = nil
    UIState.KaitunGui = nil
    UIState.KeyGui = nil
    UIState.KeyBlur = nil
    UIState.Notifications = nil
    UIState.NotificationScale = nil
    UIState.Quests = nil
    UIState.Active = {}
    for a, a in pairs(c) do
        pcall(function()
            a:Destroy()
        end)
    end
    table.clear(ThemeBindings)
    table.clear(LocBindings)
    table.clear(SettingListeners)
    table.clear(GlobalInputHooks.Began)
    table.clear(GlobalInputHooks.Ended)
    table.clear(KeybindManager.List)
    table.clear(ZapLib.Elements)
    table.clear(ZapLib.Tabs)
    table.clear(ZapLib.Flags)
    KeybindManager.Listening = nil
    KeybindManager.Connected = false
    BindingGC.Count = 0
    Storage.Dirty = false
    Storage.FlagsLoaded = false
    ZapLib.Initialized = false
    ZapLib.SelectedTab = nil
    ZapLib.Window = nil
    ZapLib.Kaitun = nil
    ZapLib.KaitunActive = false
    ZapLib.Generation += 1
end
ZapLib.CreateWindow = function(a, a)
    if ZapLib.Destroyed then
        return
    end
    a = ((type(a) == "table") and a) or {}
    if ZapLib.Window or ZapLib.Kaitun then
        CleanupUI(false)
    end
    if a.Kaitun then
        ZapLib.KaitunActive = true
    end
    InitializeZapLib()
    local b = Storage.Read()
    local b = (b and (type(b[Config.ReservedKey]) == "table") and b[Config.ReservedKey]) or {}
    if a.Language and not b.Language then
        ZapLib:SetLanguage(a.Language)
    end
    if a.Theme and not b.Theme then
        ZapLib:SetTheme(a.Theme)
    end
    if a.AnimationMode and not b.AnimationMode then
        ZapLib:SetAnimationMode(a.AnimationMode)
    elseif a.Kaitun and not b.AnimationMode then
        ZapLib.Settings.AnimationMode = "Basic"
    end
    if a.Kaitun then
        ZapLib.Kaitun = CreateKaitunWindow(a)
        return ZapLib.Kaitun
    end
    return CreateStandardWindow(a)
end
ZapLib.Reset = function(a)
    if ZapLib.Destroyed then
        return
    end
    CleanupUI(false)
end
ZapLib.Destroy = function(a)
    if ZapLib.Destroyed then
        return
    end
    ZapLib.Destroyed = true
    CleanupUI(true)
    DispatchQueue.Thread = nil
    table.clear(DispatchQueue.Queue)
end
WrapDispatchMethods(ZapLib, {
    "CreateWindow", "Reset", "Destroy", "CreateNotification", "CreateQuest", "SetTheme", "RegisterTheme", "SetLanguage", "AddLanguage", "AddTranslations", "SetAnimationMode", "SetNotificationsEnabled", "SetQuestsEnabled", "SetInterfaceScale"
}, true)
DispatchQueue.Start(GetGuiParent())
local PreviousZapLib = _G.ZapLib
if (type(PreviousZapLib) == "table") and (PreviousZapLib ~= ZapLib) and (type(PreviousZapLib.Destroy) == "function") then
    pcall(PreviousZapLib.Destroy, PreviousZapLib)
end
_G.ZapLib = ZapLib
return ZapLib
