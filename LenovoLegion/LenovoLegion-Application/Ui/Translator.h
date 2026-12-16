// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright Jaroslav Bolek 2026
 */
#pragma once

#include <QObject>
#include <QString>
#include <QTranslator>

#include <memory>
#include <string>

namespace LenovoLegionGui {

/*
 * Application runtime i18n manager:
 *  - Loads embedded Qt .qm translations from :/i18n/lenovolegion_<lang>.qm,
 *  - Supports live language switching ("system", "zh_CN", "en") with QQmlEngine::retranslate(),
 *  - Translates Protobuf UI annotations (label, hint, tooltip, enum value_label/value_tooltip) under context "ProtoUi".
 */
class Translator : public QObject
{
    Q_OBJECT

    Q_PROPERTY(QString language READ language NOTIFY languageChanged)

public:

    static Translator* instance();

    QString language() const { return m_language; }

    void applyLanguage(const QString& settingValue);

    static QString resolveLanguage(const QString& settingValue);

    static QString trProto(const QString& text);
    static QString trProto(const std::string& text);

    Q_INVOKABLE QString translateProto(const QString& text) const { return trProto(text); }

signals:

    void languageChanged();

private:

    explicit Translator(QObject* parent = nullptr);

    QString                      m_language = QStringLiteral("en");
    std::unique_ptr<QTranslator> m_translator;
};

}
