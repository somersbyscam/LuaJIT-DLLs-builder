# 🌙 LuaJIT DLL Builder

[![Build LuaJIT](../../actions/workflows/release.yml/badge.svg)](../../actions/workflows/release.yml)

Автоматическая сборка `lua51.dll` для Windows из ветки [LuaJIT v2.1](https://github.com/LuaJIT/LuaJIT/tree/v2.1) с помощью GitHub Actions.

### [⬇️ Скачать последнюю сборку](../../releases/latest)

## 📦 Что внутри архива

| Файл | Назначение |
|---|---|
| `x64/lua51.dll` | для 64-битных программ |
| `x86/lua51.dll` | для 32-битных программ |
| `build_info.txt` | дата сборки и последние коммиты LuaJIT |

DLL собираются без дополнительных флагов возможностей LuaJIT, `libgcc` линкуется статически.

## 🚀 Установка

1. Узнайте разрядность **программы** (не Windows) и возьмите подходящую DLL.
2. Сделайте резервную копию оригинального файла.
3. Замените его, при необходимости переименовав DLL под имя оригинала.

> [!WARNING]
> Замена подходит только программам, совместимым с Lua 5.1 и LuaJIT. Прирост скорости не гарантирован. Не подменяйте DLL в играх с античитом и в мультиплеере.

<details>
<summary><b>Пример: Sid Meier’s Civilization V</b></summary>

1. Переименуйте в папке игры `lua51_Win32.dll` в `lua51_Win32.dll.bak`.
2. Скопируйте туда `x86/lua51.dll`.
3. Переименуйте её в `lua51_Win32.dll`.

Если появятся ошибки или вылеты, верните оригинал.
</details>

## 🛠️ Сборка

**В GitHub:** откройте **Actions → Build LuaJIT → Run workflow**. Релиз публикуется при сборке из ветки `main`.

**Локально (Ubuntu):**

```bash
sudo apt-get update
sudo apt-get install -y build-essential git zip gcc-multilib \
    gcc-mingw-w64-x86-64 gcc-mingw-w64-i686
bash luajit_builder.sh
```

Другую ветку или коммит (полный хэш) можно указать так:

```bash
LUAJIT_REF=<ветка-или-хэш> bash luajit_builder.sh
```

## 📄 Лицензия

[LuaJIT](https://luajit.org) разработан Майком Паллом и распространяется по лицензии [MIT](https://github.com/LuaJIT/LuaJIT/blob/v2.1/COPYRIGHT).

