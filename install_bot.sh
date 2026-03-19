#!/bin/bash
# Скрипт установки для Telegram бота - Генератора творческих идей

echo "==================================="
echo "🚀 Установка бота-генератора идей"
echo "==================================="

# Обновление pip
echo "📦 Обновление pip..."
python -m pip install --upgrade pip

# Создание requirements.txt со всеми необходимыми библиотеками
echo "📝 Создание файла зависимостей..."
cat > requirements.txt << 'EOF'
# Основные библиотеки для Telegram бота
python-telegram-bot==20.7
python-dotenv==1.0.0

# Для работы с базой данных (сохранение статистики)
sqlalchemy==2.0.23
aiosqlite==0.19.0

# Для логирования и отладки
colorama==0.4.6
loguru==0.7.2

# Для работы со временем
pytz==2023.3

# Дополнительные утилиты
emoji==2.8.0  # для красивых эмодзи в ответах
EOF

# Установка зависимостей
echo "📥 Установка зависимостей..."
pip install -r requirements.txt

# Создание структуры проекта
echo "📁 Создание структуры проекта..."
mkdir -p src
mkdir -p src/handlers
mkdir -p src/utils
mkdir -p src/keyboards
mkdir -p data
mkdir -p logs
mkdir -p tests

# Создание __init__.py файлов
touch src/__init__.py
touch src/handlers/__init__.py
touch src/utils/__init__.py
touch src/keyboards/__init__.py
touch tests/__init__.py

# Создание файла с идеями и заданиями
echo "💡 Создание базы идей и заданий..."
cat > data/ideas.py << 'EOF'
# База творческих идей для команды /getidea
IDEAS = [
    "🎨 Нарисуй абстракцию, используя только круги и линии.",
    "📝 Придумай короткий рассказ о предмете, который ожил на одну ночь.",
    "🎭 Напиши диалог между дождем и солнечным лучом.",
    "📸 Сделай фото тени и придумай ей историю.",
    "🎵 Сочини мелодию из звуков, которые тебя окружают прямо сейчас.",
    "📖 Придумай название для книги, которой не существует, и напиши её аннотацию.",
    "🎪 Опиши цирк, где все артисты - животные в человеческой одежде.",
    "🌆 Нарисуй город будущего, где дома растут как деревья.",
    "📜 Напиши стихотворение из 4 строк о том, что ты видишь за окном.",
    "🎬 Придумай сюжет для короткометражного фильма длительностью 1 минута.",
    "🧩 Создай паттерн (узор) из повторяющихся элементов, которые тебя окружают.",
    "📔 Напиши первый абзац романа, который начинается со слов 'Она никогда не думала, что...'",
    "🎨 Нарисуй портрет человека будущего.",
    "📝 Придумай 10 необычных способов использования обычной канцелярской скрепки.",
    "🎭 Напиши монолог от лица потерянной перчатки.",
    "🌌 Опиши, как выглядит инопланетный закат.",
    "📸 Сделай серию фото одного объекта с разных ракурсов.",
    "🎵 Придумай текст песни для робота-пылесоса.",
    "📖 Напиши рецепт 'зелья вдохновения'.",
    "🎪 Опиши свои ощущения, если бы ты был каплей дождя."
]

# База вдохновляющих заданий для команды /getchallenge
CHALLENGES = [
    "⏱️ В течение 10 минут записывай любые мысли, не останавливаясь. Затем выбери одну и развей её в мини-историю.",
    "📸 Сделай фото необычного ракурса привычного объекта и придумай к нему подпись.",
    "🎨 Возьми 3 любых предмета со своего стола и придумай, какими суперспособностями они могли бы обладать.",
    "📝 Опиши сегодняшний день в жанре детектива.",
    "🎭 Придумай и разыграй перед зеркалом эмоцию, которую ты редко испытываешь.",
    "📖 Напиши письмо себе в будущее на 5 лет.",
    "🌆 Выйди на улицу и найди 5 отражений, сфотографируй их.",
    "🎵 Напой мелодию, которая у тебя в голове, и запиши на диктофон.",
    "📜 Составь список из 10 вещей, которые тебя вдохновляют.",
    "🎬 Посмотри на облака и придумай историю про самое интересное облако.",
    "🧩 Разложи вещи на столе по цветам и создай композицию.",
    "📔 Напиши инструкцию по применению 'радости'.",
    "🎨 Нарисуй свою мечту не используя конкретные формы, только цвета и линии.",
    "📝 Придумай новый праздник и опиши, как его отмечать.",
    "🎭 Изобрази трех разных людей, которых ты видел сегодня.",
    "🌌 Закрой глаза и опиши, что ты 'видишь'.",
    "📸 Сделай фото текстуры, которая тебя окружает (стена, дерево, ткань).",
    "🎵 Придумай звук для 'тишины'.",
    "📖 Напиши хокку (3 строки) о текущем моменте.",
    "🎪 Представь, что ты можешь разговаривать с животными. О чем бы ты спросил бездомную кошку?"
]

WELCOME_MESSAGE = """
🌟 Добро пожаловать в бота-генератора идей! 🌟

Я помогу тебе преодолеть творческий застой и найти вдохновение.

🎯 Доступные команды:
/getidea - получить случайную творческую идею
/getchallenge - получить вдохновляющее задание

Просто выбери команду и твори! ✨
"""

UNKNOWN_COMMAND_MESSAGE = """
🤔 Я не совсем понял твое сообщение.

Воспользуйся командами:
/getidea 🎨 - для получения творческой идеи
/getchallenge ⚡ - для вдохновляющего задания
"""
EOF

# Создание основного файла бота
echo "🤖 Создание основного файла бота..."
cat > src/bot.py << 'EOF'
import os
import logging
import random
from datetime import datetime
from telegram import Update, ReplyKeyboardMarkup
from telegram.ext import Application, CommandHandler, MessageHandler, filters, ContextTypes
from dotenv import load_dotenv
from data.ideas import IDEAS, CHALLENGES, WELCOME_MESSAGE, UNKNOWN_COMMAND_MESSAGE

# Загрузка переменных окружения
load_dotenv()

# Настройка логирования
logging.basicConfig(
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    level=logging.INFO,
    filename='logs/bot.log'
)
logger = logging.getLogger(__name__)

# Получение токена
TOKEN = os.getenv('BOT_TOKEN')
if not TOKEN:
    raise ValueError("BOT_TOKEN не найден в переменных окружения!")

# Создание клавиатуры для удобства
def get_main_keyboard():
    keyboard = [
        ['/getidea 🎨', '/getchallenge ⚡']
    ]
    return ReplyKeyboardMarkup(keyboard, resize_keyboard=True)

async def start(update: Update, context: ContextTypes.DEFAULT_TYPE):
    """Обработчик команды /start"""
    user = update.effective_user
    logger.info(f"Пользователь {user.id} ({user.first_name}) запустил бота")
    
    await update.message.reply_text(
        f"Привет, {user.first_name}! {WELCOME_MESSAGE}",
        reply_markup=get_main_keyboard()
    )

async def get_idea(update: Update, context: ContextTypes.DEFAULT_TYPE):
    """Обработчик команды /getidea"""
    user = update.effective_user
    idea = random.choice(IDEAS)
    logger.info(f"Пользователь {user.id} получил идею: {idea[:50]}...")
    
    await update.message.reply_text(
        f"🎨 **Твоя творческая идея:**\n\n{idea}\n\n"
        f"✨ Твори и вдохновляйся!",
        parse_mode='Markdown'
    )

async def get_challenge(update: Update, context: ContextTypes.DEFAULT_TYPE):
    """Обработчик команды /getchallenge"""
    user = update.effective_user
    challenge = random.choice(CHALLENGES)
    logger.info(f"Пользователь {user.id} получил задание: {challenge[:50]}...")
    
    await update.message.reply_text(
        f"⚡ **Твое вдохновляющее задание:**\n\n{challenge}\n\n"
        f"💪 У тебя получится!",
        parse_mode='Markdown'
    )

async def handle_message(update: Update, context: ContextTypes.DEFAULT_TYPE):
    """Обработчик любых текстовых сообщений"""
    user = update.effective_user
    text = update.message.text
    logger.info(f"Пользователь {user.id} отправил: {text[:50]}...")
    
    # Проверяем, не команда ли это (на случай если пользователь ввел /help или что-то еще)
    if text.startswith('/'):
        if text == '/getidea':
            await get_idea(update, context)
        elif text == '/getchallenge':
            await get_challenge(update, context)
        else:
            await update.message.reply_text(
                f"❌ Неизвестная команда.\n\n{UNKNOWN_COMMAND_MESSAGE}",
                reply_markup=get_main_keyboard()
            )
    else:
        # Любой другой текст
        await update.message.reply_text(
            UNKNOWN_COMMAND_MESSAGE,
            reply_markup=get_main_keyboard()
        )

async def error_handler(update: Update, context: ContextTypes.DEFAULT_TYPE):
    """Обработчик ошибок"""
    logger.error(f"Ошибка: {context.error}")
    if update and update.effective_message:
        await update.effective_message.reply_text(
            "😔 Произошла небольшая ошибка. Пожалуйста, попробуй еще раз!"
        )

def main():
    """Главная функция запуска бота"""
    print("🚀 Запуск бота-генератора идей...")
    
    # Создаем приложение
    application = Application.builder().token(TOKEN).build()

    # Регистрируем обработчики команд
    application.add_handler(CommandHandler("start", start))
    application.add_handler(CommandHandler("getidea", get_idea))
    application.add_handler(CommandHandler("getchallenge", get_challenge))
    
    # Регистрируем обработчик текстовых сообщений
    application.add_handler(MessageHandler(filters.TEXT & ~filters.COMMAND, handle_message))
    
    # Регистрируем обработчик ошибок
    application.add_error_handler(error_handler)

    # Запускаем бота
    print("✅ Бот успешно запущен!")
    application.run_polling(allowed_updates=Update.ALL_TYPES)

if __name__ == '__main__':
    main()
EOF

# Создание файла .env.example
echo "🔧 Создание примера файла конфигурации..."
cat > .env.example << 'EOF'
# Telegram Bot Token (получи у @BotFather)
BOT_TOKEN=1234567890:ABCdefGHIjklMNOpqrsTUVwxyz

# Режим отладки
DEBUG=True

# Часовой пояс
TZ=Europe/Moscow
EOF

# Создание README.md
echo "📖 Создание README..."
cat > README.md << 'EOF'
# 🎨 Telegram Bot - Генератор творческих идей

Бот помогает преодолеть творческий застой и найти вдохновение.

## Команды
- `/start` - приветствие и инструкция
- `/getidea` - получить случайную творческую идею
- `/getchallenge` - получить вдохновляющее задание

## Установка
1. Скопируйте `.env.example` в `.env`
2. Добавьте ваш токен бота в `.env`
3. Запустите: `python src/bot.py`

## Требования
- Python 3.8+
- Зависимости из requirements.txt
EOF

# Создание .gitignore
echo "🚫 Создание .gitignore..."
cat > .gitignore << 'EOF'
# Виртуальное окружение
venv/
env/
ENV/

# Файлы конфигурации
.env
.env.local

# Базы данных
*.db
*.sqlite
*.sqlite3

# Логи
logs/
*.log

# Кэш Python
__pycache__/
*.pyc
.pytest_cache/
.coverage
htmlcov/

# IDE
.vscode/
.idea/
*.swp
*.swo
*~
EOF

# Создание тестового файла
echo "🧪 Создание тестов..."
cat > tests/test_bot.py << 'EOF'
import unittest
import sys
import os

sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

class TestBotFunctions(unittest.TestCase):
    def test_imports(self):
        """Проверка импорта библиотек"""
        try:
            import telegram
            import dotenv
            from data.ideas import IDEAS, CHALLENGES
            self.assertTrue(True)
        except ImportError as e:
            self.fail(f"Ошибка импорта: {e}")
    
    def test_ideas_list(self):
        """Проверка списка идей"""
        from data.ideas import IDEAS
        self.assertGreater(len(IDEAS), 0, "Список идей не должен быть пустым")
    
    def test_challenges_list(self):
        """Проверка списка заданий"""
        from data.ideas import CHALLENGES
        self.assertGreater(len(CHALLENGES), 0, "Список заданий не должен быть пустым")

if __name__ == '__main__':
    unittest.main()
EOF

# Проверка установки
echo "🔍 Проверка установки..."
python -c "
import sys
print(f'✅ Python версия: {sys.version}')
try:
    import telegram
    print(f'✅ python-telegram-bot: {telegram.__version__}')
except:
    print('❌ python-telegram-bot не установлен')
    
try:
    import dotenv
    print(f'✅ python-dotenv: {dotenv.__version__}')
except:
    print('❌ python-dotenv не установлен')
    
try:
    from data.ideas import IDEAS, CHALLENGES
    print(f'✅ Загружено идей: {len(IDEAS)}')
    print(f'✅ Загружено заданий: {len(CHALLENGES)}')
except Exception as e:
    print(f'❌ Ошибка загрузки идей: {e}')
"

echo "==================================="
echo "✅ Установка завершена успешно!"
echo "==================================="
echo "📝 Дальнейшие действия:"
echo "1. Переименуйте .env.example в .env"
echo "2. Вставьте ваш токен бота в .env"
echo "3. Запустите бота: python src/bot.py"
echo "==================================="
