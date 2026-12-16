// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright Jaroslav Bolek 2026
 *
 * Author(s):
 *   Jaroslav Bolek <jaroslav.bolek@gmail.com>
 */
#include "Theme.h"

#include <QFont>
#include <QGuiApplication>
#include <QPalette>

namespace LenovoLegionGui {

Theme::Theme(ApplicationSettings::ThemeType theme, QObject *parent) :
    QObject(parent)
{
    setTheme(theme);
}

void Theme::setTheme(ApplicationSettings::ThemeType theme)
{
    m_styled        = theme != ApplicationSettings::ThemeType::NoTheme;
    m_dark          = true;
    m_radius        = 8;
    m_inputRadius   = 6;
    m_fontPixelSize = 13;
    m_modified      = QColor("#f59e0b");

    auto mix = [](const QColor& a, const QColor& b, double ratio) {
        return QColor::fromRgbF(a.redF()   * ratio + b.redF()   * (1.0 - ratio),
                                a.greenF() * ratio + b.greenF() * (1.0 - ratio),
                                a.blueF()  * ratio + b.blueF()  * (1.0 - ratio));
    };

    switch(theme)
    {
    case ApplicationSettings::ThemeType::FluentDarkTheme:
        /*
         * Windows 11 Fluent Dark palette inspired by Lenovo Legion Toolkit (WPF-UI / Mica Dark)
         */
        m_dark               = true;
        m_window             = QColor("#18181b");
        m_sidebar            = QColor("#121215");
        m_text               = QColor("#f4f4f6");
        m_subtext            = QColor("#a1a1aa");
        m_base               = QColor("#25252b");
        m_groupBackground    = QColor("#202025");
        m_cardHover          = QColor("#28282f");
        m_groupBorder        = QColor("#2f2f38");
        m_titleBackground    = QColor("#202025");
        m_titleBackgroundEnd = QColor("#202025");
        m_titleText          = QColor("#f4f4f6");
        m_accent             = QColor("#4cc2ff");
        m_accentHover        = QColor("#70d0ff");
        m_accentPressed      = QColor("#2da7e6");
        m_accentText         = QColor("#0b1218");
        m_buttonBackground   = QColor("#2b2b33");
        m_buttonText         = QColor("#f4f4f6");
        m_buttonChecked      = QColor("#4cc2ff");
        m_disabledBackground = QColor("#24242a");
        m_disabledText       = QColor("#676775");
        m_inputDisabledBackground = QColor("#1d1d22");
        m_inputDisabledBorder     = QColor("#2a2a32");
        m_popupBackground         = QColor("#23232a");
        m_itemHoverBackground     = QColor("#2d2d36");
        m_itemHoverText           = QColor("#ffffff");
        m_trackBackground         = QColor("#1a1a1f");
        m_sliderGroove            = QColor("#3a3a46");
        m_sliderHandle            = QColor("#f4f4f6");
        m_tabBackground           = QColor("#202025");
        m_paneBorder              = QColor("#2f2f38");
        m_tabText                 = QColor("#a1a1aa");
        m_listBackground          = QColor("#1c1c21");
        m_listItemBackground      = QColor("#24242b");
        m_listItemBorder          = QColor("#30303a");
        m_listItemHover           = QColor("#2d2d36");
        m_listItemSelected        = QColor("#263544");
        m_listText                = QColor("#f0f0f4");
        m_listSelectedText        = QColor("#ffffff");
        m_chartBackground         = QColor("#16161b");
        m_chartGrid               = QColor("#282832");
        m_chartAxisText           = QColor("#828290");
        m_modified                = QColor("#f59e0b");
        break;

    case ApplicationSettings::ThemeType::WhiteTheme:
        /*
         * Clean Fluent Light palette
         */
        m_dark               = false;
        m_window             = QColor("#f3f4f6");
        m_sidebar            = QColor("#ebedf0");
        m_text               = QColor("#18181b");
        m_subtext            = QColor("#52525b");
        m_base               = QColor("#ffffff");
        m_groupBackground    = QColor("#ffffff");
        m_cardHover          = QColor("#f8f9fb");
        m_groupBorder        = QColor("#e2e4e9");
        m_titleBackground    = QColor("#ffffff");
        m_titleBackgroundEnd = QColor("#ffffff");
        m_titleText          = QColor("#18181b");
        m_accent             = QColor("#0067c0");
        m_accentHover        = QColor("#1478ce");
        m_accentPressed      = QColor("#00539c");
        m_accentText         = QColor("#ffffff");
        m_buttonBackground   = QColor("#ffffff");
        m_buttonText         = QColor("#18181b");
        m_buttonChecked      = QColor("#0067c0");
        m_disabledBackground = QColor("#e5e7eb");
        m_disabledText       = QColor("#9ca3af");
        m_inputDisabledBackground = QColor("#f3f4f6");
        m_inputDisabledBorder     = QColor("#d1d5db");
        m_popupBackground         = QColor("#ffffff");
        m_itemHoverBackground     = QColor("#eff1f5");
        m_itemHoverText           = QColor("#111827");
        m_trackBackground         = QColor("#e5e7eb");
        m_sliderGroove            = QColor("#d1d5db");
        m_sliderHandle            = QColor("#ffffff");
        m_tabBackground           = QColor("#ebedf0");
        m_paneBorder              = QColor("#e2e4e9");
        m_tabText                 = QColor("#52525b");
        m_listBackground          = QColor("#f3f4f6");
        m_listItemBackground      = QColor("#ffffff");
        m_listItemBorder          = QColor("#e5e7eb");
        m_listItemHover           = QColor("#f3f4f6");
        m_listItemSelected        = QColor("#dbeafe");
        m_listText                = QColor("#18181b");
        m_listSelectedText        = QColor("#004b8d");
        m_chartBackground         = QColor("#f8fafc");
        m_chartGrid               = QColor("#e2e8f0");
        m_chartAxisText           = QColor("#64748b");
        m_modified                = QColor("#d97706");
        break;

    case ApplicationSettings::ThemeType::GrayTheme:
        m_dark               = true;
        m_window             = QColor("#2c2f33");
        m_sidebar            = QColor("#232629");
        m_text               = QColor("#eceff4");
        m_subtext            = QColor("#aeb6bf");
        m_base               = QColor("#383c42");
        m_groupBackground    = QColor("#33373d");
        m_cardHover          = QColor("#3c4148");
        m_groupBorder        = QColor("#454a52");
        m_titleBackground    = QColor("#33373d");
        m_titleBackgroundEnd = QColor("#33373d");
        m_titleText          = QColor("#eceff4");
        m_accent             = QColor("#4ea86d");
        m_accentHover        = QColor("#62bd81");
        m_accentPressed      = QColor("#3b8c57");
        m_accentText         = QColor("#0b160f");
        m_buttonBackground   = QColor("#3d4249");
        m_buttonText         = QColor("#eceff4");
        m_buttonChecked      = QColor("#4ea86d");
        m_disabledBackground = QColor("#2e3237");
        m_disabledText       = QColor("#7c848e");
        m_inputDisabledBackground = QColor("#2c3035");
        m_inputDisabledBorder     = QColor("#3e434a");
        m_popupBackground         = QColor("#34383e");
        m_itemHoverBackground     = QColor("#40464e");
        m_itemHoverText           = QColor("#ffffff");
        m_trackBackground         = QColor("#26292d");
        m_sliderGroove            = QColor("#4c525c");
        m_sliderHandle            = QColor("#eceff4");
        m_tabBackground           = QColor("#2d3136");
        m_paneBorder              = QColor("#454a52");
        m_tabText                 = QColor("#aeb6bf");
        m_listBackground          = QColor("#2a2d31");
        m_listItemBackground      = QColor("#363a40");
        m_listItemBorder          = QColor("#464b54");
        m_listItemHover           = QColor("#40464e");
        m_listItemSelected        = QColor("#31463b");
        m_listText                = QColor("#eceff4");
        m_listSelectedText        = QColor("#ffffff");
        m_chartBackground         = QColor("#25282c");
        m_chartGrid               = QColor("#393e46");
        m_chartAxisText           = QColor("#9aa3ad");
        m_modified                = QColor("#f59e0b");
        break;

    case ApplicationSettings::ThemeType::DarkTheme:
        /*
         * Refined Legion Dark (warm amber accent on deep obsidian)
         */
        m_dark               = true;
        m_window             = QColor("#1b1b1e");
        m_sidebar            = QColor("#141417");
        m_text               = QColor("#f0f0f2");
        m_subtext            = QColor("#a0a0ab");
        m_base               = QColor("#28282d");
        m_groupBackground    = QColor("#232327");
        m_cardHover          = QColor("#2b2b31");
        m_groupBorder        = QColor("#33333b");
        m_titleBackground    = QColor("#232327");
        m_titleBackgroundEnd = QColor("#232327");
        m_titleText          = QColor("#f0f0f2");
        m_accent             = QColor("#ff8c1a");
        m_accentHover        = QColor("#ffa347");
        m_accentPressed      = QColor("#e07200");
        m_accentText         = QColor("#140d04");
        m_buttonBackground   = QColor("#2d2d33");
        m_buttonText         = QColor("#f0f0f2");
        m_buttonChecked      = QColor("#ff8c1a");
        m_disabledBackground = QColor("#252529");
        m_disabledText       = QColor("#6b6b76");
        m_inputDisabledBackground = QColor("#1f1f23");
        m_inputDisabledBorder     = QColor("#2d2d35");
        m_popupBackground         = QColor("#25252b");
        m_itemHoverBackground     = QColor("#303038");
        m_itemHoverText           = QColor("#ffffff");
        m_trackBackground         = QColor("#19191d");
        m_sliderGroove            = QColor("#3c3c46");
        m_sliderHandle            = QColor("#f0f0f2");
        m_tabBackground           = QColor("#222226");
        m_paneBorder              = QColor("#33333b");
        m_tabText                 = QColor("#a0a0ab");
        m_listBackground          = QColor("#1e1e22");
        m_listItemBackground      = QColor("#27272d");
        m_listItemBorder          = QColor("#34343d");
        m_listItemHover           = QColor("#31313a");
        m_listItemSelected        = QColor("#3c2e1f");
        m_listText                = QColor("#ececef");
        m_listSelectedText        = QColor("#ffffff");
        m_chartBackground         = QColor("#17171a");
        m_chartGrid               = QColor("#2b2b33");
        m_chartAxisText           = QColor("#858591");
        m_modified                = QColor("#fb923c");
        break;

    case ApplicationSettings::ThemeType::NoTheme:
    default:
    {
        const QPalette palette = QGuiApplication::palette();
        const QColor   win     = palette.color(QPalette::Window);
        const QColor   txt     = palette.color(QPalette::WindowText);
        const QColor   baseCol = palette.color(QPalette::Base);
        const QColor   border  = mix(txt, baseCol, 0.22);

        m_dark               = win.lightnessF() < 0.5;
        m_window             = win;
        m_sidebar            = m_dark ? win.darker(115) : win.darker(104);
        m_text               = txt;
        m_subtext            = mix(txt, win, 0.65);
        m_base               = baseCol;
        m_groupBackground    = m_dark ? mix(baseCol, win, 0.45) : baseCol;
        m_cardHover          = m_dark ? m_groupBackground.lighter(115) : m_groupBackground.darker(103);
        m_groupBorder        = border;
        m_titleBackground    = m_groupBackground;
        m_titleBackgroundEnd = m_groupBackground;
        m_titleText          = txt;
        m_accent             = palette.color(QPalette::Highlight);
        m_accentText         = palette.color(QPalette::HighlightedText);
        m_buttonBackground   = palette.color(QPalette::Button);
        m_buttonText         = palette.color(QPalette::ButtonText);
        m_disabledBackground = palette.color(QPalette::Disabled, QPalette::Button);
        m_disabledText       = palette.color(QPalette::Disabled, QPalette::WindowText);
        m_accentHover        = m_dark ? m_accent.lighter(115) : m_accent.darker(108);
        m_inputDisabledBackground = palette.color(QPalette::Disabled, QPalette::Base);
        m_inputDisabledBorder     = mix(txt, baseCol, 0.14);
        m_buttonChecked           = m_accent;
        m_popupBackground         = baseCol;
        m_itemHoverBackground     = m_dark ? mix(txt, win, 0.10) : mix(txt, baseCol, 0.08);
        m_itemHoverText           = txt;
        m_accentPressed           = m_accent.darker(120);
        m_trackBackground         = m_dark ? win.darker(115) : win.darker(108);
        m_sliderGroove            = border;
        m_sliderHandle            = palette.color(QPalette::Button);
        m_tabBackground           = palette.color(QPalette::Button);
        m_paneBorder              = border;
        m_tabText                 = m_subtext;
        m_listBackground          = baseCol;
        m_listItemBackground      = baseCol;
        m_listItemBorder          = border;
        m_listItemHover           = m_itemHoverBackground;
        m_listItemSelected        = mix(m_accent, baseCol, 0.25);
        m_listText                = txt;
        m_listSelectedText        = txt;
        m_chartBackground         = m_dark ? win.darker(118) : baseCol;
        m_chartGrid               = mix(txt, m_chartBackground, 0.14);
        m_chartAxisText           = mix(txt, m_chartBackground, 0.55);
        m_modified                = m_dark ? QColor("#f59e0b") : QColor("#d97706");
        m_radius             = 8;
        m_inputRadius        = 6;
        m_fontPixelSize      = QGuiApplication::font().pixelSize() > 0 ? QGuiApplication::font().pixelSize() : 13;
        break;
    }
    }

    emit changed();
}

}
