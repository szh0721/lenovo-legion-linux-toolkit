// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright Jaroslav Bolek 2026
 */
#include "Translator.h"

#include <Core/LoggerHolder.h>

#include <QCoreApplication>
#include <QLocale>

namespace LenovoLegionGui {

Translator::Translator(QObject *parent) :
    QObject(parent)
{}

Translator *Translator::instance()
{
    static Translator s_instance;
    return &s_instance;
}

QString Translator::resolveLanguage(const QString &settingValue)
{
    if(settingValue == QLatin1String("zh_CN") || settingValue == QLatin1String("en"))
    {
        return settingValue;
    }

    const QLocale sys = QLocale::system();
    if(sys.name().startsWith(QLatin1String("zh"), Qt::CaseInsensitive))
    {
        return QStringLiteral("zh_CN");
    }

    for(const QString& uiLang : sys.uiLanguages())
    {
        if(uiLang.startsWith(QLatin1String("zh"), Qt::CaseInsensitive))
        {
            return QStringLiteral("zh_CN");
        }
    }

    return QStringLiteral("en");
}

void Translator::applyLanguage(const QString &settingValue)
{
    const QString resolved = resolveLanguage(settingValue);

    if(m_translator)
    {
        QCoreApplication::removeTranslator(m_translator.get());
        m_translator.reset();
    }

    if(resolved == QLatin1String("zh_CN"))
    {
        auto translator = std::make_unique<QTranslator>();
        if(translator->load(QStringLiteral(":/i18n/lenovolegion_zh_CN.qm")))
        {
            QCoreApplication::installTranslator(translator.get());
            m_translator = std::move(translator);
            LOG_I(QStringLiteral("Translator: loaded zh_CN translation"));
        }
        else
        {
            LOG_W(QStringLiteral("Translator: failed to load :/i18n/lenovolegion_zh_CN.qm"));
        }
    }
    else
    {
        LOG_I(QStringLiteral("Translator: using default English UI"));
    }

    m_language = resolved;
    emit languageChanged();
}

QString Translator::trProto(const QString &text)
{
    if(text.isEmpty())
    {
        return text;
    }

    const QByteArray utf8 = text.toUtf8();
    return QCoreApplication::translate("ProtoUi", utf8.constData());
}

QString Translator::trProto(const std::string &text)
{
    if(text.empty())
    {
        return {};
    }

    return QCoreApplication::translate("ProtoUi", text.c_str());
}

}
