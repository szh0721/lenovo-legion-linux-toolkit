// SPDX-License-Identifier: GPL-2.0
/*
 * Custom mode (255) limit min/max value offsets backed by lenovo_legion kernel module parameters
 * (/sys/module/lenovo_legion/parameters/{min,max}_value_offset), matching Lenovo Legion Toolkit
 * GodMode MinValueOffset / MaxValueOffset semantics.
 */
#pragma once

#include "SysFsDataProvider.h"

#include <google/protobuf/descriptor.h>
#include <google/protobuf/message.h>

#include <algorithm>
#include <filesystem>

namespace LenovoLegionDaemon::Kit::LimitOffsets {

inline constexpr int OFFSET_MIN          = -255;
inline constexpr int OFFSET_MAX          = 255;
inline constexpr int THERMAL_MODE_CUSTOM = 255;

inline const std::filesystem::path MIN_OFFSET_PATH = "/sys/module/lenovo_legion/parameters/min_value_offset";
inline const std::filesystem::path MAX_OFFSET_PATH = "/sys/module/lenovo_legion/parameters/max_value_offset";

inline bool available()
{
    std::error_code ec;
    return std::filesystem::exists(MIN_OFFSET_PATH, ec) && std::filesystem::exists(MAX_OFFSET_PATH, ec);
}

inline int readOffset(const std::filesystem::path& path)
{
    if(const auto raw = SysFsDataProvider::getOptionalData(path); raw.has_value())
    {
        bool ok = false;
        const int val = raw->trimmed().toInt(&ok);
        if(ok)
        {
            return std::clamp(val, OFFSET_MIN, OFFSET_MAX);
        }
    }

    return 0;
}

inline int readMinOffset() { return readOffset(MIN_OFFSET_PATH); }
inline int readMaxOffset() { return readOffset(MAX_OFFSET_PATH); }

template<class Descriptor>
void applyToDescriptor(Descriptor& descriptor, int minOffset, int maxOffset)
{
    /*
     * Only apply offsets to range-based limits (same rule as Lenovo Legion Toolkit GodModeController:
     * discrete firmware steps are not offset).
     */
    if(descriptor.steps_size() > 0 || (descriptor.min_value() == 0 && descriptor.max_value() == 0))
    {
        return;
    }

    qint64 effMin = std::max<qint64>(0, static_cast<qint64>(descriptor.min_value()) + minOffset);
    qint64 effMax = std::max<qint64>(0, static_cast<qint64>(descriptor.max_value()) + maxOffset);

    if(effMin > effMax)
    {
        effMin = effMax;
    }

    descriptor.set_min_value(static_cast<quint32>(effMin));
    descriptor.set_max_value(static_cast<quint32>(effMax));
}

template<class Limit, class Message>
void applyToCustomMode(Message& message, int minOffset, int maxOffset)
{
    if(minOffset == 0 && maxOffset == 0)
    {
        return;
    }

    const google::protobuf::Descriptor* type       = message.GetDescriptor();
    const google::protobuf::Reflection* reflection = message.GetReflection();

    for(int i = 0; i < type->field_count(); ++i)
    {
        const google::protobuf::FieldDescriptor* field = type->field(i);

        if(field->is_repeated() || field->message_type() != Limit::descriptor() || !reflection->HasField(message, field))
        {
            continue;
        }

        auto* limit = static_cast<Limit*>(reflection->MutableMessage(&message, field));
        auto* map   = limit->mutable_mode_descriptor_map();
        auto  it    = map->find(THERMAL_MODE_CUSTOM);

        if(it != map->end())
        {
            applyToDescriptor(it->second, minOffset, maxOffset);
        }
    }
}

}
