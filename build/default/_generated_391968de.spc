
†^
ÿ]#version 330

layout(std140) uniform vs_uniforms
{
    mat4 view_proj;
} _605;

uniform sampler2D font_effects;

out vec2 var_texcoord0;
layout(location = 1) in vec2 texcoord0;
out vec4 var_effect;
layout(location = 7) in vec4 effect;
out vec4 var_face_color;
layout(location = 2) in vec4 face_color;
out vec4 var_outline_color;
layout(location = 3) in vec4 outline_color;
layout(location = 6) in vec3 layer_mask;
out vec2 var_decoration;
out vec4 var_layer_mask;
out vec4 var_shadow_color;
layout(location = 4) in vec4 shadow_color;
out float var_shadow_uses_face_coverage;
layout(location = 5) in vec4 sdf_params;
layout(location = 0) in vec4 position;
out float var_is_single_layer;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1691;
    vec4 _1692;
    if (_523.z < 0.0)
    {
        float _643 = abs(_523.z);
        vec4 _1672;
        if (_643 >= 0.5)
        {
            vec4 _952 = floor((textureLod(font_effects, vec2(0.0), 0.0) * 255.0) + vec4(0.5));
            float _954 = _952.w;
            float _958 = _952.z;
            float _961 = (mod(_954, 128.0) * 2.0) + floor(_958 * 0.0078125);
            float _973 = ((mod(_958, 128.0) + (_952.y * 0.00390625)) + (_952.x * 1.52587890625e-05)) * 0.0078125;
            float _1635;
            if (_954 < 128.0)
            {
                _1635 = 1.0 + _973;
            }
            else
            {
                _1635 = (-1.0) - _973;
            }
            vec2 _757 = vec2(0.03125, (floor(_643 + 0.5) + 0.5) * ((_961 == 0.0) ? 0.0 : (_1635 * exp2(_961 - 127.0))));
            vec4 _1002 = textureLod(font_effects, _757, 0.0);
            float _764 = floor((_1002.x * 255.0) + 0.5);
            bool _767 = _1002.z > 0.0;
            vec4 _1013 = textureLod(font_effects, _757 + vec2(0.0625, 0.0), 0.0);
            vec4 _1653;
            if (_764 > 0.5)
            {
                vec4 _1024 = textureLod(font_effects, _757 + vec2(0.125, 0.0), 0.0);
                vec4 _1035 = textureLod(font_effects, _757 + vec2(0.1875, 0.0), 0.0);
                vec4 _1046 = textureLod(font_effects, _757 + vec2(0.25, 0.0), 0.0);
                vec4 _1654;
                if (_764 > 2.5)
                {
                    vec2 _1652;
                    if (_767)
                    {
                        _1652 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1652 = _523.xy;
                    }
                    vec2 _806 = clamp(_1652, vec2(0.0), vec2(1.0));
                    vec4 _811 = vec4(_806.x);
                    _1654 = mix(mix(_1013, _1024, _811), mix(_1035, _1046, _811), vec4(_806.y));
                }
                else
                {
                    vec4 _1084 = floor((textureLod(font_effects, _757 + vec2(0.4375, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1086 = _1084.w;
                    float _1090 = _1084.z;
                    float _1093 = (mod(_1086, 128.0) * 2.0) + floor(_1090 * 0.0078125);
                    float _1105 = ((mod(_1090, 128.0) + (_1084.y * 0.00390625)) + (_1084.x * 1.52587890625e-05)) * 0.0078125;
                    float _1636;
                    if (_1086 < 128.0)
                    {
                        _1636 = 1.0 + _1105;
                    }
                    else
                    {
                        _1636 = (-1.0) - _1105;
                    }
                    vec4 _1147 = floor((textureLod(font_effects, _757 + vec2(0.5, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1149 = _1147.w;
                    float _1153 = _1147.z;
                    float _1156 = (mod(_1149, 128.0) * 2.0) + floor(_1153 * 0.0078125);
                    float _1168 = ((mod(_1153, 128.0) + (_1147.y * 0.00390625)) + (_1147.x * 1.52587890625e-05)) * 0.0078125;
                    float _1637;
                    if (_1149 < 128.0)
                    {
                        _1637 = 1.0 + _1168;
                    }
                    else
                    {
                        _1637 = (-1.0) - _1168;
                    }
                    vec2 _830 = vec2((_1093 == 0.0) ? 0.0 : (_1636 * exp2(_1093 - 127.0)), (_1156 == 0.0) ? 0.0 : (_1637 * exp2(_1156 - 127.0)));
                    vec4 _1210 = floor((textureLod(font_effects, _757 + vec2(0.5625, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1212 = _1210.w;
                    float _1216 = _1210.z;
                    float _1219 = (mod(_1212, 128.0) * 2.0) + floor(_1216 * 0.0078125);
                    float _1231 = ((mod(_1216, 128.0) + (_1210.y * 0.00390625)) + (_1210.x * 1.52587890625e-05)) * 0.0078125;
                    float _1638;
                    if (_1212 < 128.0)
                    {
                        _1638 = 1.0 + _1231;
                    }
                    else
                    {
                        _1638 = (-1.0) - _1231;
                    }
                    float _1250 = (_1219 == 0.0) ? 0.0 : (_1638 * exp2(_1219 - 127.0));
                    float _1642;
                    if (_764 < 1.5)
                    {
                        _1642 = dot(_523.xy, _830) + _1250;
                    }
                    else
                    {
                        vec4 _1273 = floor((textureLod(font_effects, _757 + vec2(0.625, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1275 = _1273.w;
                        float _1279 = _1273.z;
                        float _1282 = (mod(_1275, 128.0) * 2.0) + floor(_1279 * 0.0078125);
                        float _1294 = ((mod(_1279, 128.0) + (_1273.y * 0.00390625)) + (_1273.x * 1.52587890625e-05)) * 0.0078125;
                        float _1639;
                        if (_1275 < 128.0)
                        {
                            _1639 = 1.0 + _1294;
                        }
                        else
                        {
                            _1639 = (-1.0) - _1294;
                        }
                        vec4 _1336 = floor((textureLod(font_effects, _757 + vec2(0.6875, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1338 = _1336.w;
                        float _1342 = _1336.z;
                        float _1345 = (mod(_1338, 128.0) * 2.0) + floor(_1342 * 0.0078125);
                        float _1357 = ((mod(_1342, 128.0) + (_1336.y * 0.00390625)) + (_1336.x * 1.52587890625e-05)) * 0.0078125;
                        float _1640;
                        if (_1338 < 128.0)
                        {
                            _1640 = 1.0 + _1357;
                        }
                        else
                        {
                            _1640 = (-1.0) - _1357;
                        }
                        vec4 _1399 = floor((textureLod(font_effects, _757 + vec2(0.75, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1401 = _1399.w;
                        float _1405 = _1399.z;
                        float _1408 = (mod(_1401, 128.0) * 2.0) + floor(_1405 * 0.0078125);
                        float _1420 = ((mod(_1405, 128.0) + (_1399.y * 0.00390625)) + (_1399.x * 1.52587890625e-05)) * 0.0078125;
                        float _1641;
                        if (_1401 < 128.0)
                        {
                            _1641 = 1.0 + _1420;
                        }
                        else
                        {
                            _1641 = (-1.0) - _1420;
                        }
                        vec2 _859 = _523.xy - _830;
                        _1642 = length((_859 * vec2(_1250, (_1282 == 0.0) ? 0.0 : (_1639 * exp2(_1282 - 127.0)))) + (_859.yx * vec2((_1345 == 0.0) ? 0.0 : (_1640 * exp2(_1345 - 127.0)), (_1408 == 0.0) ? 0.0 : (_1641 * exp2(_1408 - 127.0)))));
                    }
                    float _1643;
                    if (_767)
                    {
                        _1643 = 1.0 - abs(mod(_1642 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1643 = clamp(_1642, 0.0, 1.0);
                    }
                    vec4 _1456 = textureLod(font_effects, _757 + vec2(0.3125, 0.0), 0.0);
                    vec4 _1467 = textureLod(font_effects, _757 + vec2(0.375, 0.0), 0.0);
                    float _1477 = (_1456.x * 0.996108949184417724609375) + (_1456.y * 0.00389105058275163173675537109375);
                    float _1486 = (_1456.z * 0.996108949184417724609375) + (_1456.w * 0.00389105058275163173675537109375);
                    float _1495 = (_1467.x * 0.996108949184417724609375) + (_1467.y * 0.00389105058275163173675537109375);
                    float _1504 = (_1467.z * 0.996108949184417724609375) + (_1467.w * 0.00389105058275163173675537109375);
                    float _1644;
                    if (_1486 <= _1477)
                    {
                        _1644 = step(_1486, _1643);
                    }
                    else
                    {
                        _1644 = clamp((_1643 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    vec4 _1647;
                    if (_1643 >= _1486)
                    {
                        float _1646;
                        if (_1495 <= _1486)
                        {
                            _1646 = step(_1495, _1643);
                        }
                        else
                        {
                            _1646 = clamp((_1643 - _1486) / (_1495 - _1486), 0.0, 1.0);
                        }
                        _1647 = mix(_1024, _1035, vec4(_1646));
                    }
                    else
                    {
                        _1647 = mix(_1013, _1024, vec4(_1644));
                    }
                    vec4 _1651;
                    if (_1643 >= _1495)
                    {
                        float _1650;
                        if (_1504 <= _1495)
                        {
                            _1650 = step(_1504, _1643);
                        }
                        else
                        {
                            _1650 = clamp((_1643 - _1495) / (_1504 - _1495), 0.0, 1.0);
                        }
                        _1651 = mix(_1035, _1046, vec4(_1650));
                    }
                    else
                    {
                        _1651 = _1647;
                    }
                    _1654 = _1651;
                }
                _1653 = _1654;
            }
            else
            {
                _1653 = _1013;
            }
            _1672 = vec4(_1653.xyz * 1.0, min(face_color.w, _1653.w));
        }
        else
        {
            _1672 = face_color;
        }
        vec4 _1634 = _523;
        _1634.z = 0.0;
        _1692 = _1634;
        _1691 = _1672;
    }
    else
    {
        _1692 = _523;
        _1691 = face_color;
    }
    var_effect = _1692;
    var_face_color = _1691;
    var_outline_color = outline_color;
    bool _537 = layer_mask.z < 0.0;
    vec2 _1693;
    if (_537)
    {
        _1693 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1693 = vec2(0.0);
    }
    var_decoration = _1693;
    float _555 = step(1.5, layer_mask.x);
    float _562 = step(2.5, layer_mask.x);
    vec3 _568 = vec3(1.0 - _555, _555 * (1.0 - _562), _562);
    bvec3 _574 = bvec3(_537);
    vec3 _575 = vec3(_574.x ? _568.x : layer_mask.x, _574.y ? _568.y : layer_mask.y, _574.z ? _568.z : layer_mask.z);
    var_layer_mask.x = _575.x;
    var_layer_mask.y = _575.y;
    var_layer_mask.z = _575.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    var_shadow_color = shadow_color;
    var_shadow_uses_face_coverage = step(1.25, sdf_params.w);
    gl_Position = _605.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
ÚQ
ÓQ#version 330

uniform sampler2D font_effects;
uniform sampler2D texture_sampler;

in vec2 var_decoration;
in vec4 var_effect;
in vec4 var_face_color;
in vec4 var_layer_mask;
in vec2 var_texcoord0;
in vec4 var_outline_color;
in float var_shadow_uses_face_coverage;
in vec4 var_shadow_color;
layout(location = 0) out vec4 out_fragColor;

void main()
{
    float _634 = abs(var_effect.z);
    vec4 _1682;
    if (_634 >= 0.5)
    {
        vec4 _740 = texture(font_effects, vec2(0.0));
        vec4 _943 = floor((_740 * 255.0) + vec4(0.5));
        float _945 = _943.w;
        float _949 = _943.z;
        float _952 = (mod(_945, 128.0) * 2.0) + floor(_949 * 0.0078125);
        float _964 = ((mod(_949, 128.0) + (_943.y * 0.00390625)) + (_943.x * 1.52587890625e-05)) * 0.0078125;
        float _1645;
        if (_945 < 128.0)
        {
            _1645 = 1.0 + _964;
        }
        else
        {
            _1645 = (-1.0) - _964;
        }
        vec2 _748 = vec2(0.03125, (floor(_634 + 0.5) + 0.5) * ((_952 == 0.0) ? 0.0 : (_1645 * exp2(_952 - 127.0))));
        vec4 _993 = texture(font_effects, _748);
        float _755 = floor((_993.x * 255.0) + 0.5);
        bool _758 = _993.z > 0.0;
        vec4 _1004 = texture(font_effects, _748 + vec2(0.0625, 0.0));
        vec4 _1663;
        if (_755 > 0.5)
        {
            vec4 _1015 = texture(font_effects, _748 + vec2(0.125, 0.0));
            vec4 _1026 = texture(font_effects, _748 + vec2(0.1875, 0.0));
            vec4 _1037 = texture(font_effects, _748 + vec2(0.25, 0.0));
            vec4 _1664;
            if (_755 > 2.5)
            {
                vec2 _1662;
                if (_758)
                {
                    _1662 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1662 = var_effect.xy;
                }
                vec2 _797 = clamp(_1662, vec2(0.0), vec2(1.0));
                vec4 _802 = vec4(_797.x);
                _1664 = mix(mix(_1004, _1015, _802), mix(_1026, _1037, _802), vec4(_797.y));
            }
            else
            {
                vec4 _1062 = texture(font_effects, _748 + vec2(0.4375, 0.0));
                vec4 _1075 = floor((_1062 * 255.0) + vec4(0.5));
                float _1077 = _1075.w;
                float _1081 = _1075.z;
                float _1084 = (mod(_1077, 128.0) * 2.0) + floor(_1081 * 0.0078125);
                float _1096 = ((mod(_1081, 128.0) + (_1075.y * 0.00390625)) + (_1075.x * 1.52587890625e-05)) * 0.0078125;
                float _1646;
                if (_1077 < 128.0)
                {
                    _1646 = 1.0 + _1096;
                }
                else
                {
                    _1646 = (-1.0) - _1096;
                }
                vec4 _1125 = texture(font_effects, _748 + vec2(0.5, 0.0));
                vec4 _1138 = floor((_1125 * 255.0) + vec4(0.5));
                float _1140 = _1138.w;
                float _1144 = _1138.z;
                float _1147 = (mod(_1140, 128.0) * 2.0) + floor(_1144 * 0.0078125);
                float _1159 = ((mod(_1144, 128.0) + (_1138.y * 0.00390625)) + (_1138.x * 1.52587890625e-05)) * 0.0078125;
                float _1647;
                if (_1140 < 128.0)
                {
                    _1647 = 1.0 + _1159;
                }
                else
                {
                    _1647 = (-1.0) - _1159;
                }
                vec2 _821 = vec2((_1084 == 0.0) ? 0.0 : (_1646 * exp2(_1084 - 127.0)), (_1147 == 0.0) ? 0.0 : (_1647 * exp2(_1147 - 127.0)));
                vec4 _1188 = texture(font_effects, _748 + vec2(0.5625, 0.0));
                vec4 _1201 = floor((_1188 * 255.0) + vec4(0.5));
                float _1203 = _1201.w;
                float _1207 = _1201.z;
                float _1210 = (mod(_1203, 128.0) * 2.0) + floor(_1207 * 0.0078125);
                float _1222 = ((mod(_1207, 128.0) + (_1201.y * 0.00390625)) + (_1201.x * 1.52587890625e-05)) * 0.0078125;
                float _1648;
                if (_1203 < 128.0)
                {
                    _1648 = 1.0 + _1222;
                }
                else
                {
                    _1648 = (-1.0) - _1222;
                }
                float _1241 = (_1210 == 0.0) ? 0.0 : (_1648 * exp2(_1210 - 127.0));
                float _1652;
                if (_755 < 1.5)
                {
                    _1652 = dot(var_effect.xy, _821) + _1241;
                }
                else
                {
                    vec4 _1251 = texture(font_effects, _748 + vec2(0.625, 0.0));
                    vec4 _1264 = floor((_1251 * 255.0) + vec4(0.5));
                    float _1266 = _1264.w;
                    float _1270 = _1264.z;
                    float _1273 = (mod(_1266, 128.0) * 2.0) + floor(_1270 * 0.0078125);
                    float _1285 = ((mod(_1270, 128.0) + (_1264.y * 0.00390625)) + (_1264.x * 1.52587890625e-05)) * 0.0078125;
                    float _1649;
                    if (_1266 < 128.0)
                    {
                        _1649 = 1.0 + _1285;
                    }
                    else
                    {
                        _1649 = (-1.0) - _1285;
                    }
                    vec4 _1314 = texture(font_effects, _748 + vec2(0.6875, 0.0));
                    vec4 _1327 = floor((_1314 * 255.0) + vec4(0.5));
                    float _1329 = _1327.w;
                    float _1333 = _1327.z;
                    float _1336 = (mod(_1329, 128.0) * 2.0) + floor(_1333 * 0.0078125);
                    float _1348 = ((mod(_1333, 128.0) + (_1327.y * 0.00390625)) + (_1327.x * 1.52587890625e-05)) * 0.0078125;
                    float _1650;
                    if (_1329 < 128.0)
                    {
                        _1650 = 1.0 + _1348;
                    }
                    else
                    {
                        _1650 = (-1.0) - _1348;
                    }
                    vec4 _1377 = texture(font_effects, _748 + vec2(0.75, 0.0));
                    vec4 _1390 = floor((_1377 * 255.0) + vec4(0.5));
                    float _1392 = _1390.w;
                    float _1396 = _1390.z;
                    float _1399 = (mod(_1392, 128.0) * 2.0) + floor(_1396 * 0.0078125);
                    float _1411 = ((mod(_1396, 128.0) + (_1390.y * 0.00390625)) + (_1390.x * 1.52587890625e-05)) * 0.0078125;
                    float _1651;
                    if (_1392 < 128.0)
                    {
                        _1651 = 1.0 + _1411;
                    }
                    else
                    {
                        _1651 = (-1.0) - _1411;
                    }
                    vec2 _850 = var_effect.xy - _821;
                    _1652 = length((_850 * vec2(_1241, (_1273 == 0.0) ? 0.0 : (_1649 * exp2(_1273 - 127.0)))) + (_850.yx * vec2((_1336 == 0.0) ? 0.0 : (_1650 * exp2(_1336 - 127.0)), (_1399 == 0.0) ? 0.0 : (_1651 * exp2(_1399 - 127.0)))));
                }
                float _1653;
                if (_758)
                {
                    _1653 = 1.0 - abs(mod(_1652 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1653 = clamp(_1652, 0.0, 1.0);
                }
                vec4 _1447 = texture(font_effects, _748 + vec2(0.3125, 0.0));
                vec4 _1458 = texture(font_effects, _748 + vec2(0.375, 0.0));
                float _1468 = (_1447.x * 0.996108949184417724609375) + (_1447.y * 0.00389105058275163173675537109375);
                float _1477 = (_1447.z * 0.996108949184417724609375) + (_1447.w * 0.00389105058275163173675537109375);
                float _1486 = (_1458.x * 0.996108949184417724609375) + (_1458.y * 0.00389105058275163173675537109375);
                float _1495 = (_1458.z * 0.996108949184417724609375) + (_1458.w * 0.00389105058275163173675537109375);
                float _1654;
                if (_1477 <= _1468)
                {
                    _1654 = step(_1477, _1653);
                }
                else
                {
                    _1654 = clamp((_1653 - _1468) / (_1477 - _1468), 0.0, 1.0);
                }
                vec4 _1657;
                if (_1653 >= _1477)
                {
                    float _1656;
                    if (_1486 <= _1477)
                    {
                        _1656 = step(_1486, _1653);
                    }
                    else
                    {
                        _1656 = clamp((_1653 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    _1657 = mix(_1015, _1026, vec4(_1656));
                }
                else
                {
                    _1657 = mix(_1004, _1015, vec4(_1654));
                }
                vec4 _1661;
                if (_1653 >= _1486)
                {
                    float _1660;
                    if (_1495 <= _1486)
                    {
                        _1660 = step(_1495, _1653);
                    }
                    else
                    {
                        _1660 = clamp((_1653 - _1486) / (_1495 - _1486), 0.0, 1.0);
                    }
                    _1661 = mix(_1026, _1037, vec4(_1660));
                }
                else
                {
                    _1661 = _1657;
                }
                _1664 = _1661;
            }
            _1663 = _1664;
        }
        else
        {
            _1663 = _1004;
        }
        _1682 = vec4(_1663.xyz * 1.0, min(var_face_color.w, _1663.w));
    }
    else
    {
        _1682 = var_face_color;
    }
    vec4 _533 = texture(texture_sampler, var_texcoord0);
    float _539 = _533.x;
    float _540 = _1682.w * _539;
    float _556 = min(var_outline_color.w * _533.y, 1.0 - (_540 * var_layer_mask.w));
    float _1683;
    if (var_decoration.y > 0.0)
    {
        _1683 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1683 = 1.0;
    }
    out_fragColor = ((((vec4(_1682.xyz, 1.0) * var_layer_mask.x) * _540) + ((vec4(var_outline_color.xyz, 1.0) * var_layer_mask.y) * _556)) + ((vec4(var_shadow_color.xyz, 1.0) * var_layer_mask.z) * min(var_shadow_color.w * mix(_533.z, _539, var_shadow_uses_face_coverage), 1.0 - ((_540 + _556) * var_layer_mask.w)))) * _1683;
}


»l
´l#version 300 es

layout(std140) uniform vs_uniforms
{
    mat4 view_proj;
} _605;

uniform mediump sampler2D font_effects;

out mediump vec2 var_texcoord0;
layout(location = 1) in mediump vec2 texcoord0;
out vec4 var_effect;
layout(location = 7) in vec4 effect;
out mediump vec4 var_face_color;
layout(location = 2) in mediump vec4 face_color;
out mediump vec4 var_outline_color;
layout(location = 3) in mediump vec4 outline_color;
layout(location = 6) in mediump vec3 layer_mask;
out vec2 var_decoration;
out mediump vec4 var_layer_mask;
out mediump vec4 var_shadow_color;
layout(location = 4) in mediump vec4 shadow_color;
out mediump float var_shadow_uses_face_coverage;
layout(location = 5) in mediump vec4 sdf_params;
layout(location = 0) in mediump vec4 position;
out mediump float var_is_single_layer;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1691;
    vec4 _1692;
    if (_523.z < 0.0)
    {
        float _643 = abs(_523.z);
        vec4 _1672;
        if (_643 >= 0.5)
        {
            mediump vec4 _749 = textureLod(font_effects, vec2(0.0), 0.0);
            vec4 hp_copy_749 = _749;
            vec4 _952 = floor((hp_copy_749 * 255.0) + vec4(0.5));
            float _954 = _952.w;
            float _958 = _952.z;
            float _961 = (mod(_954, 128.0) * 2.0) + floor(_958 * 0.0078125);
            float _973 = ((mod(_958, 128.0) + (_952.y * 0.00390625)) + (_952.x * 1.52587890625e-05)) * 0.0078125;
            float _1635;
            if (_954 < 128.0)
            {
                _1635 = 1.0 + _973;
            }
            else
            {
                _1635 = (-1.0) - _973;
            }
            vec2 _757 = vec2(0.03125, (floor(_643 + 0.5) + 0.5) * ((_961 == 0.0) ? 0.0 : (_1635 * exp2(_961 - 127.0))));
            mediump vec4 _1002 = textureLod(font_effects, _757, 0.0);
            mediump float _761 = _1002.x;
            float hp_copy_761 = _761;
            float _764 = floor((hp_copy_761 * 255.0) + 0.5);
            bool _767 = _1002.z > 0.0;
            mediump vec4 _1013 = textureLod(font_effects, _757 + vec2(0.0625, 0.0), 0.0);
            vec4 _1653;
            if (_764 > 0.5)
            {
                mediump vec4 _1024 = textureLod(font_effects, _757 + vec2(0.125, 0.0), 0.0);
                mediump vec4 _1035 = textureLod(font_effects, _757 + vec2(0.1875, 0.0), 0.0);
                mediump vec4 _1046 = textureLod(font_effects, _757 + vec2(0.25, 0.0), 0.0);
                vec4 _1654;
                if (_764 > 2.5)
                {
                    vec2 _1652;
                    if (_767)
                    {
                        _1652 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1652 = _523.xy;
                    }
                    vec2 _806 = clamp(_1652, vec2(0.0), vec2(1.0));
                    vec4 _811 = vec4(_806.x);
                    _1654 = mix(mix(_1013, _1024, _811), mix(_1035, _1046, _811), vec4(_806.y));
                }
                else
                {
                    mediump vec4 _1071 = textureLod(font_effects, _757 + vec2(0.4375, 0.0), 0.0);
                    vec4 hp_copy_1071 = _1071;
                    vec4 _1084 = floor((hp_copy_1071 * 255.0) + vec4(0.5));
                    float _1086 = _1084.w;
                    float _1090 = _1084.z;
                    float _1093 = (mod(_1086, 128.0) * 2.0) + floor(_1090 * 0.0078125);
                    float _1105 = ((mod(_1090, 128.0) + (_1084.y * 0.00390625)) + (_1084.x * 1.52587890625e-05)) * 0.0078125;
                    float _1636;
                    if (_1086 < 128.0)
                    {
                        _1636 = 1.0 + _1105;
                    }
                    else
                    {
                        _1636 = (-1.0) - _1105;
                    }
                    mediump vec4 _1134 = textureLod(font_effects, _757 + vec2(0.5, 0.0), 0.0);
                    vec4 hp_copy_1134 = _1134;
                    vec4 _1147 = floor((hp_copy_1134 * 255.0) + vec4(0.5));
                    float _1149 = _1147.w;
                    float _1153 = _1147.z;
                    float _1156 = (mod(_1149, 128.0) * 2.0) + floor(_1153 * 0.0078125);
                    float _1168 = ((mod(_1153, 128.0) + (_1147.y * 0.00390625)) + (_1147.x * 1.52587890625e-05)) * 0.0078125;
                    float _1637;
                    if (_1149 < 128.0)
                    {
                        _1637 = 1.0 + _1168;
                    }
                    else
                    {
                        _1637 = (-1.0) - _1168;
                    }
                    vec2 _830 = vec2((_1093 == 0.0) ? 0.0 : (_1636 * exp2(_1093 - 127.0)), (_1156 == 0.0) ? 0.0 : (_1637 * exp2(_1156 - 127.0)));
                    mediump vec4 _1197 = textureLod(font_effects, _757 + vec2(0.5625, 0.0), 0.0);
                    vec4 hp_copy_1197 = _1197;
                    vec4 _1210 = floor((hp_copy_1197 * 255.0) + vec4(0.5));
                    float _1212 = _1210.w;
                    float _1216 = _1210.z;
                    float _1219 = (mod(_1212, 128.0) * 2.0) + floor(_1216 * 0.0078125);
                    float _1231 = ((mod(_1216, 128.0) + (_1210.y * 0.00390625)) + (_1210.x * 1.52587890625e-05)) * 0.0078125;
                    float _1638;
                    if (_1212 < 128.0)
                    {
                        _1638 = 1.0 + _1231;
                    }
                    else
                    {
                        _1638 = (-1.0) - _1231;
                    }
                    float _1250 = (_1219 == 0.0) ? 0.0 : (_1638 * exp2(_1219 - 127.0));
                    float _1642;
                    if (_764 < 1.5)
                    {
                        _1642 = dot(_523.xy, _830) + _1250;
                    }
                    else
                    {
                        mediump vec4 _1260 = textureLod(font_effects, _757 + vec2(0.625, 0.0), 0.0);
                        vec4 hp_copy_1260 = _1260;
                        vec4 _1273 = floor((hp_copy_1260 * 255.0) + vec4(0.5));
                        float _1275 = _1273.w;
                        float _1279 = _1273.z;
                        float _1282 = (mod(_1275, 128.0) * 2.0) + floor(_1279 * 0.0078125);
                        float _1294 = ((mod(_1279, 128.0) + (_1273.y * 0.00390625)) + (_1273.x * 1.52587890625e-05)) * 0.0078125;
                        float _1639;
                        if (_1275 < 128.0)
                        {
                            _1639 = 1.0 + _1294;
                        }
                        else
                        {
                            _1639 = (-1.0) - _1294;
                        }
                        mediump vec4 _1323 = textureLod(font_effects, _757 + vec2(0.6875, 0.0), 0.0);
                        vec4 hp_copy_1323 = _1323;
                        vec4 _1336 = floor((hp_copy_1323 * 255.0) + vec4(0.5));
                        float _1338 = _1336.w;
                        float _1342 = _1336.z;
                        float _1345 = (mod(_1338, 128.0) * 2.0) + floor(_1342 * 0.0078125);
                        float _1357 = ((mod(_1342, 128.0) + (_1336.y * 0.00390625)) + (_1336.x * 1.52587890625e-05)) * 0.0078125;
                        float _1640;
                        if (_1338 < 128.0)
                        {
                            _1640 = 1.0 + _1357;
                        }
                        else
                        {
                            _1640 = (-1.0) - _1357;
                        }
                        mediump vec4 _1386 = textureLod(font_effects, _757 + vec2(0.75, 0.0), 0.0);
                        vec4 hp_copy_1386 = _1386;
                        vec4 _1399 = floor((hp_copy_1386 * 255.0) + vec4(0.5));
                        float _1401 = _1399.w;
                        float _1405 = _1399.z;
                        float _1408 = (mod(_1401, 128.0) * 2.0) + floor(_1405 * 0.0078125);
                        float _1420 = ((mod(_1405, 128.0) + (_1399.y * 0.00390625)) + (_1399.x * 1.52587890625e-05)) * 0.0078125;
                        float _1641;
                        if (_1401 < 128.0)
                        {
                            _1641 = 1.0 + _1420;
                        }
                        else
                        {
                            _1641 = (-1.0) - _1420;
                        }
                        vec2 _859 = _523.xy - _830;
                        _1642 = length((_859 * vec2(_1250, (_1282 == 0.0) ? 0.0 : (_1639 * exp2(_1282 - 127.0)))) + (_859.yx * vec2((_1345 == 0.0) ? 0.0 : (_1640 * exp2(_1345 - 127.0)), (_1408 == 0.0) ? 0.0 : (_1641 * exp2(_1408 - 127.0)))));
                    }
                    float _1643;
                    if (_767)
                    {
                        _1643 = 1.0 - abs(mod(_1642 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1643 = clamp(_1642, 0.0, 1.0);
                    }
                    mediump vec4 _1456 = textureLod(font_effects, _757 + vec2(0.3125, 0.0), 0.0);
                    mediump vec4 _1467 = textureLod(font_effects, _757 + vec2(0.375, 0.0), 0.0);
                    mediump float _1472 = _1456.x;
                    float hp_copy_1472 = _1472;
                    mediump float _1475 = _1456.y;
                    float hp_copy_1475 = _1475;
                    float _1477 = (hp_copy_1472 * 0.996108949184417724609375) + (hp_copy_1475 * 0.00389105058275163173675537109375);
                    mediump float _1481 = _1456.z;
                    float hp_copy_1481 = _1481;
                    mediump float _1484 = _1456.w;
                    float hp_copy_1484 = _1484;
                    float _1486 = (hp_copy_1481 * 0.996108949184417724609375) + (hp_copy_1484 * 0.00389105058275163173675537109375);
                    mediump float _1490 = _1467.x;
                    float hp_copy_1490 = _1490;
                    mediump float _1493 = _1467.y;
                    float hp_copy_1493 = _1493;
                    float _1495 = (hp_copy_1490 * 0.996108949184417724609375) + (hp_copy_1493 * 0.00389105058275163173675537109375);
                    mediump float _1499 = _1467.z;
                    float hp_copy_1499 = _1499;
                    mediump float _1502 = _1467.w;
                    float hp_copy_1502 = _1502;
                    float _1504 = (hp_copy_1499 * 0.996108949184417724609375) + (hp_copy_1502 * 0.00389105058275163173675537109375);
                    float _1644;
                    if (_1486 <= _1477)
                    {
                        _1644 = step(_1486, _1643);
                    }
                    else
                    {
                        _1644 = clamp((_1643 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    vec4 _1647;
                    if (_1643 >= _1486)
                    {
                        float _1646;
                        if (_1495 <= _1486)
                        {
                            _1646 = step(_1495, _1643);
                        }
                        else
                        {
                            _1646 = clamp((_1643 - _1486) / (_1495 - _1486), 0.0, 1.0);
                        }
                        _1647 = mix(_1024, _1035, vec4(_1646));
                    }
                    else
                    {
                        _1647 = mix(_1013, _1024, vec4(_1644));
                    }
                    vec4 _1651;
                    if (_1643 >= _1495)
                    {
                        float _1650;
                        if (_1504 <= _1495)
                        {
                            _1650 = step(_1504, _1643);
                        }
                        else
                        {
                            _1650 = clamp((_1643 - _1495) / (_1504 - _1495), 0.0, 1.0);
                        }
                        _1651 = mix(_1035, _1046, vec4(_1650));
                    }
                    else
                    {
                        _1651 = _1647;
                    }
                    _1654 = _1651;
                }
                _1653 = _1654;
            }
            else
            {
                _1653 = _1013;
            }
            _1672 = vec4(_1653.xyz * 1.0, min(face_color.w, _1653.w));
        }
        else
        {
            _1672 = face_color;
        }
        vec4 _1634 = _523;
        _1634.z = 0.0;
        _1692 = _1634;
        _1691 = _1672;
    }
    else
    {
        _1692 = _523;
        _1691 = face_color;
    }
    var_effect = _1692;
    var_face_color = _1691;
    var_outline_color = outline_color;
    bool _537 = layer_mask.z < 0.0;
    mediump vec2 _1693;
    if (_537)
    {
        _1693 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1693 = vec2(0.0);
    }
    var_decoration = _1693;
    mediump float _555 = step(1.5, layer_mask.x);
    mediump float _562 = step(2.5, layer_mask.x);
    mediump vec3 _568 = vec3(1.0 - _555, _555 * (1.0 - _562), _562);
    bvec3 _574 = bvec3(_537);
    vec3 _575 = vec3(_574.x ? _568.x : layer_mask.x, _574.y ? _568.y : layer_mask.y, _574.z ? _568.z : layer_mask.z);
    var_layer_mask.x = _575.x;
    var_layer_mask.y = _575.y;
    var_layer_mask.z = _575.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    var_shadow_color = shadow_color;
    var_shadow_uses_face_coverage = step(1.25, sdf_params.w);
    gl_Position = _605.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
Ça
Àa#version 300 es
precision mediump float;
precision highp int;

uniform mediump sampler2D font_effects;
uniform mediump sampler2D texture_sampler;

in highp vec2 var_decoration;
in highp vec4 var_effect;
in vec4 var_face_color;
in vec4 var_layer_mask;
in vec2 var_texcoord0;
in vec4 var_outline_color;
in float var_shadow_uses_face_coverage;
in vec4 var_shadow_color;
layout(location = 0) out highp vec4 out_fragColor;

void main()
{
    highp float _634 = abs(var_effect.z);
    highp vec4 _1682;
    if (_634 >= 0.5)
    {
        vec4 _740 = texture(font_effects, vec2(0.0));
        highp vec4 hp_copy_740 = _740;
        highp vec4 _943 = floor((hp_copy_740 * 255.0) + vec4(0.5));
        highp float _945 = _943.w;
        highp float _949 = _943.z;
        highp float _952 = (mod(_945, 128.0) * 2.0) + floor(_949 * 0.0078125);
        highp float _964 = ((mod(_949, 128.0) + (_943.y * 0.00390625)) + (_943.x * 1.52587890625e-05)) * 0.0078125;
        highp float _1645;
        if (_945 < 128.0)
        {
            _1645 = 1.0 + _964;
        }
        else
        {
            _1645 = (-1.0) - _964;
        }
        highp vec2 _748 = vec2(0.03125, (floor(_634 + 0.5) + 0.5) * ((_952 == 0.0) ? 0.0 : (_1645 * exp2(_952 - 127.0))));
        vec4 _993 = texture(font_effects, _748);
        float _752 = _993.x;
        highp float hp_copy_752 = _752;
        highp float _755 = floor((hp_copy_752 * 255.0) + 0.5);
        bool _758 = _993.z > 0.0;
        vec4 _1004 = texture(font_effects, _748 + vec2(0.0625, 0.0));
        highp vec4 _1663;
        if (_755 > 0.5)
        {
            vec4 _1015 = texture(font_effects, _748 + vec2(0.125, 0.0));
            vec4 _1026 = texture(font_effects, _748 + vec2(0.1875, 0.0));
            vec4 _1037 = texture(font_effects, _748 + vec2(0.25, 0.0));
            highp vec4 _1664;
            if (_755 > 2.5)
            {
                highp vec2 _1662;
                if (_758)
                {
                    _1662 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1662 = var_effect.xy;
                }
                highp vec2 _797 = clamp(_1662, vec2(0.0), vec2(1.0));
                highp vec4 _802 = vec4(_797.x);
                _1664 = mix(mix(_1004, _1015, _802), mix(_1026, _1037, _802), vec4(_797.y));
            }
            else
            {
                vec4 _1062 = texture(font_effects, _748 + vec2(0.4375, 0.0));
                highp vec4 hp_copy_1062 = _1062;
                highp vec4 _1075 = floor((hp_copy_1062 * 255.0) + vec4(0.5));
                highp float _1077 = _1075.w;
                highp float _1081 = _1075.z;
                highp float _1084 = (mod(_1077, 128.0) * 2.0) + floor(_1081 * 0.0078125);
                highp float _1096 = ((mod(_1081, 128.0) + (_1075.y * 0.00390625)) + (_1075.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1646;
                if (_1077 < 128.0)
                {
                    _1646 = 1.0 + _1096;
                }
                else
                {
                    _1646 = (-1.0) - _1096;
                }
                vec4 _1125 = texture(font_effects, _748 + vec2(0.5, 0.0));
                highp vec4 hp_copy_1125 = _1125;
                highp vec4 _1138 = floor((hp_copy_1125 * 255.0) + vec4(0.5));
                highp float _1140 = _1138.w;
                highp float _1144 = _1138.z;
                highp float _1147 = (mod(_1140, 128.0) * 2.0) + floor(_1144 * 0.0078125);
                highp float _1159 = ((mod(_1144, 128.0) + (_1138.y * 0.00390625)) + (_1138.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1647;
                if (_1140 < 128.0)
                {
                    _1647 = 1.0 + _1159;
                }
                else
                {
                    _1647 = (-1.0) - _1159;
                }
                highp vec2 _821 = vec2((_1084 == 0.0) ? 0.0 : (_1646 * exp2(_1084 - 127.0)), (_1147 == 0.0) ? 0.0 : (_1647 * exp2(_1147 - 127.0)));
                vec4 _1188 = texture(font_effects, _748 + vec2(0.5625, 0.0));
                highp vec4 hp_copy_1188 = _1188;
                highp vec4 _1201 = floor((hp_copy_1188 * 255.0) + vec4(0.5));
                highp float _1203 = _1201.w;
                highp float _1207 = _1201.z;
                highp float _1210 = (mod(_1203, 128.0) * 2.0) + floor(_1207 * 0.0078125);
                highp float _1222 = ((mod(_1207, 128.0) + (_1201.y * 0.00390625)) + (_1201.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1648;
                if (_1203 < 128.0)
                {
                    _1648 = 1.0 + _1222;
                }
                else
                {
                    _1648 = (-1.0) - _1222;
                }
                highp float _1241 = (_1210 == 0.0) ? 0.0 : (_1648 * exp2(_1210 - 127.0));
                highp float _1652;
                if (_755 < 1.5)
                {
                    _1652 = dot(var_effect.xy, _821) + _1241;
                }
                else
                {
                    vec4 _1251 = texture(font_effects, _748 + vec2(0.625, 0.0));
                    highp vec4 hp_copy_1251 = _1251;
                    highp vec4 _1264 = floor((hp_copy_1251 * 255.0) + vec4(0.5));
                    highp float _1266 = _1264.w;
                    highp float _1270 = _1264.z;
                    highp float _1273 = (mod(_1266, 128.0) * 2.0) + floor(_1270 * 0.0078125);
                    highp float _1285 = ((mod(_1270, 128.0) + (_1264.y * 0.00390625)) + (_1264.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1649;
                    if (_1266 < 128.0)
                    {
                        _1649 = 1.0 + _1285;
                    }
                    else
                    {
                        _1649 = (-1.0) - _1285;
                    }
                    vec4 _1314 = texture(font_effects, _748 + vec2(0.6875, 0.0));
                    highp vec4 hp_copy_1314 = _1314;
                    highp vec4 _1327 = floor((hp_copy_1314 * 255.0) + vec4(0.5));
                    highp float _1329 = _1327.w;
                    highp float _1333 = _1327.z;
                    highp float _1336 = (mod(_1329, 128.0) * 2.0) + floor(_1333 * 0.0078125);
                    highp float _1348 = ((mod(_1333, 128.0) + (_1327.y * 0.00390625)) + (_1327.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1650;
                    if (_1329 < 128.0)
                    {
                        _1650 = 1.0 + _1348;
                    }
                    else
                    {
                        _1650 = (-1.0) - _1348;
                    }
                    vec4 _1377 = texture(font_effects, _748 + vec2(0.75, 0.0));
                    highp vec4 hp_copy_1377 = _1377;
                    highp vec4 _1390 = floor((hp_copy_1377 * 255.0) + vec4(0.5));
                    highp float _1392 = _1390.w;
                    highp float _1396 = _1390.z;
                    highp float _1399 = (mod(_1392, 128.0) * 2.0) + floor(_1396 * 0.0078125);
                    highp float _1411 = ((mod(_1396, 128.0) + (_1390.y * 0.00390625)) + (_1390.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1651;
                    if (_1392 < 128.0)
                    {
                        _1651 = 1.0 + _1411;
                    }
                    else
                    {
                        _1651 = (-1.0) - _1411;
                    }
                    highp vec2 _850 = var_effect.xy - _821;
                    _1652 = length((_850 * vec2(_1241, (_1273 == 0.0) ? 0.0 : (_1649 * exp2(_1273 - 127.0)))) + (_850.yx * vec2((_1336 == 0.0) ? 0.0 : (_1650 * exp2(_1336 - 127.0)), (_1399 == 0.0) ? 0.0 : (_1651 * exp2(_1399 - 127.0)))));
                }
                highp float _1653;
                if (_758)
                {
                    _1653 = 1.0 - abs(mod(_1652 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1653 = clamp(_1652, 0.0, 1.0);
                }
                vec4 _1447 = texture(font_effects, _748 + vec2(0.3125, 0.0));
                vec4 _1458 = texture(font_effects, _748 + vec2(0.375, 0.0));
                float _1463 = _1447.x;
                highp float hp_copy_1463 = _1463;
                float _1466 = _1447.y;
                highp float hp_copy_1466 = _1466;
                highp float _1468 = (hp_copy_1463 * 0.996108949184417724609375) + (hp_copy_1466 * 0.00389105058275163173675537109375);
                float _1472 = _1447.z;
                highp float hp_copy_1472 = _1472;
                float _1475 = _1447.w;
                highp float hp_copy_1475 = _1475;
                highp float _1477 = (hp_copy_1472 * 0.996108949184417724609375) + (hp_copy_1475 * 0.00389105058275163173675537109375);
                float _1481 = _1458.x;
                highp float hp_copy_1481 = _1481;
                float _1484 = _1458.y;
                highp float hp_copy_1484 = _1484;
                highp float _1486 = (hp_copy_1481 * 0.996108949184417724609375) + (hp_copy_1484 * 0.00389105058275163173675537109375);
                float _1490 = _1458.z;
                highp float hp_copy_1490 = _1490;
                float _1493 = _1458.w;
                highp float hp_copy_1493 = _1493;
                highp float _1495 = (hp_copy_1490 * 0.996108949184417724609375) + (hp_copy_1493 * 0.00389105058275163173675537109375);
                highp float _1654;
                if (_1477 <= _1468)
                {
                    _1654 = step(_1477, _1653);
                }
                else
                {
                    _1654 = clamp((_1653 - _1468) / (_1477 - _1468), 0.0, 1.0);
                }
                highp vec4 _1657;
                if (_1653 >= _1477)
                {
                    highp float _1656;
                    if (_1486 <= _1477)
                    {
                        _1656 = step(_1486, _1653);
                    }
                    else
                    {
                        _1656 = clamp((_1653 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    _1657 = mix(_1015, _1026, vec4(_1656));
                }
                else
                {
                    _1657 = mix(_1004, _1015, vec4(_1654));
                }
                highp vec4 _1661;
                if (_1653 >= _1486)
                {
                    highp float _1660;
                    if (_1495 <= _1486)
                    {
                        _1660 = step(_1495, _1653);
                    }
                    else
                    {
                        _1660 = clamp((_1653 - _1486) / (_1495 - _1486), 0.0, 1.0);
                    }
                    _1661 = mix(_1026, _1037, vec4(_1660));
                }
                else
                {
                    _1661 = _1657;
                }
                _1664 = _1661;
            }
            _1663 = _1664;
        }
        else
        {
            _1663 = _1004;
        }
        _1682 = vec4(_1663.xyz * 1.0, min(var_face_color.w, _1663.w));
    }
    else
    {
        _1682 = var_face_color;
    }
    vec4 _533 = texture(texture_sampler, var_texcoord0);
    float _539 = _533.x;
    highp float _540 = _1682.w * _539;
    highp float _556 = min(var_outline_color.w * _533.y, 1.0 - (_540 * var_layer_mask.w));
    float _564 = mix(_533.z, _539, var_shadow_uses_face_coverage);
    highp float hp_copy_564 = _564;
    float _568 = var_shadow_color.w;
    highp float hp_copy_568 = _568;
    highp vec4 _593 = (vec4(_1682.xyz, 1.0) * var_layer_mask.x) * _540;
    vec4 mp_copy_593 = _593;
    highp vec4 _605 = (vec4(var_outline_color.xyz, 1.0) * var_layer_mask.y) * _556;
    vec4 mp_copy_605 = _605;
    highp vec4 _617 = (vec4(var_shadow_color.xyz, 1.0) * var_layer_mask.z) * min(hp_copy_568 * hp_copy_564, 1.0 - ((_540 + _556) * var_layer_mask.w));
    vec4 mp_copy_617 = _617;
    highp float _1683;
    if (var_decoration.y > 0.0)
    {
        _1683 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1683 = 1.0;
    }
    out_fragColor = ((mp_copy_593 + mp_copy_605) + mp_copy_617) * _1683;
}


ä_
İ_#version 430

layout(binding = 1, std140) uniform vs_uniforms
{
    mat4 view_proj;
} _605;

layout(binding = 0) uniform sampler2D font_effects;

layout(location = 1) out vec2 var_texcoord0;
layout(location = 1) in vec2 texcoord0;
layout(location = 0) out vec4 var_effect;
layout(location = 7) in vec4 effect;
layout(location = 2) out vec4 var_face_color;
layout(location = 2) in vec4 face_color;
layout(location = 3) out vec4 var_outline_color;
layout(location = 3) in vec4 outline_color;
layout(location = 6) in vec3 layer_mask;
layout(location = 7) out vec2 var_decoration;
layout(location = 5) out vec4 var_layer_mask;
layout(location = 4) out vec4 var_shadow_color;
layout(location = 4) in vec4 shadow_color;
layout(location = 6) out float var_shadow_uses_face_coverage;
layout(location = 5) in vec4 sdf_params;
layout(location = 0) in vec4 position;
layout(location = 8) out float var_is_single_layer;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1691;
    vec4 _1692;
    if (_523.z < 0.0)
    {
        float _643 = abs(_523.z);
        vec4 _1672;
        if (_643 >= 0.5)
        {
            vec4 _952 = floor((textureLod(font_effects, vec2(0.0), 0.0) * 255.0) + vec4(0.5));
            float _954 = _952.w;
            float _958 = _952.z;
            float _961 = (mod(_954, 128.0) * 2.0) + floor(_958 * 0.0078125);
            float _973 = ((mod(_958, 128.0) + (_952.y * 0.00390625)) + (_952.x * 1.52587890625e-05)) * 0.0078125;
            float _1635;
            if (_954 < 128.0)
            {
                _1635 = 1.0 + _973;
            }
            else
            {
                _1635 = (-1.0) - _973;
            }
            vec2 _757 = vec2(0.03125, (floor(_643 + 0.5) + 0.5) * ((_961 == 0.0) ? 0.0 : (_1635 * exp2(_961 - 127.0))));
            vec4 _1002 = textureLod(font_effects, _757, 0.0);
            float _764 = floor((_1002.x * 255.0) + 0.5);
            bool _767 = _1002.z > 0.0;
            vec4 _1013 = textureLod(font_effects, _757 + vec2(0.0625, 0.0), 0.0);
            vec4 _1653;
            if (_764 > 0.5)
            {
                vec4 _1024 = textureLod(font_effects, _757 + vec2(0.125, 0.0), 0.0);
                vec4 _1035 = textureLod(font_effects, _757 + vec2(0.1875, 0.0), 0.0);
                vec4 _1046 = textureLod(font_effects, _757 + vec2(0.25, 0.0), 0.0);
                vec4 _1654;
                if (_764 > 2.5)
                {
                    vec2 _1652;
                    if (_767)
                    {
                        _1652 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1652 = _523.xy;
                    }
                    vec2 _806 = clamp(_1652, vec2(0.0), vec2(1.0));
                    vec4 _811 = vec4(_806.x);
                    _1654 = mix(mix(_1013, _1024, _811), mix(_1035, _1046, _811), vec4(_806.y));
                }
                else
                {
                    vec4 _1084 = floor((textureLod(font_effects, _757 + vec2(0.4375, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1086 = _1084.w;
                    float _1090 = _1084.z;
                    float _1093 = (mod(_1086, 128.0) * 2.0) + floor(_1090 * 0.0078125);
                    float _1105 = ((mod(_1090, 128.0) + (_1084.y * 0.00390625)) + (_1084.x * 1.52587890625e-05)) * 0.0078125;
                    float _1636;
                    if (_1086 < 128.0)
                    {
                        _1636 = 1.0 + _1105;
                    }
                    else
                    {
                        _1636 = (-1.0) - _1105;
                    }
                    vec4 _1147 = floor((textureLod(font_effects, _757 + vec2(0.5, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1149 = _1147.w;
                    float _1153 = _1147.z;
                    float _1156 = (mod(_1149, 128.0) * 2.0) + floor(_1153 * 0.0078125);
                    float _1168 = ((mod(_1153, 128.0) + (_1147.y * 0.00390625)) + (_1147.x * 1.52587890625e-05)) * 0.0078125;
                    float _1637;
                    if (_1149 < 128.0)
                    {
                        _1637 = 1.0 + _1168;
                    }
                    else
                    {
                        _1637 = (-1.0) - _1168;
                    }
                    vec2 _830 = vec2((_1093 == 0.0) ? 0.0 : (_1636 * exp2(_1093 - 127.0)), (_1156 == 0.0) ? 0.0 : (_1637 * exp2(_1156 - 127.0)));
                    vec4 _1210 = floor((textureLod(font_effects, _757 + vec2(0.5625, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1212 = _1210.w;
                    float _1216 = _1210.z;
                    float _1219 = (mod(_1212, 128.0) * 2.0) + floor(_1216 * 0.0078125);
                    float _1231 = ((mod(_1216, 128.0) + (_1210.y * 0.00390625)) + (_1210.x * 1.52587890625e-05)) * 0.0078125;
                    float _1638;
                    if (_1212 < 128.0)
                    {
                        _1638 = 1.0 + _1231;
                    }
                    else
                    {
                        _1638 = (-1.0) - _1231;
                    }
                    float _1250 = (_1219 == 0.0) ? 0.0 : (_1638 * exp2(_1219 - 127.0));
                    float _1642;
                    if (_764 < 1.5)
                    {
                        _1642 = dot(_523.xy, _830) + _1250;
                    }
                    else
                    {
                        vec4 _1273 = floor((textureLod(font_effects, _757 + vec2(0.625, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1275 = _1273.w;
                        float _1279 = _1273.z;
                        float _1282 = (mod(_1275, 128.0) * 2.0) + floor(_1279 * 0.0078125);
                        float _1294 = ((mod(_1279, 128.0) + (_1273.y * 0.00390625)) + (_1273.x * 1.52587890625e-05)) * 0.0078125;
                        float _1639;
                        if (_1275 < 128.0)
                        {
                            _1639 = 1.0 + _1294;
                        }
                        else
                        {
                            _1639 = (-1.0) - _1294;
                        }
                        vec4 _1336 = floor((textureLod(font_effects, _757 + vec2(0.6875, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1338 = _1336.w;
                        float _1342 = _1336.z;
                        float _1345 = (mod(_1338, 128.0) * 2.0) + floor(_1342 * 0.0078125);
                        float _1357 = ((mod(_1342, 128.0) + (_1336.y * 0.00390625)) + (_1336.x * 1.52587890625e-05)) * 0.0078125;
                        float _1640;
                        if (_1338 < 128.0)
                        {
                            _1640 = 1.0 + _1357;
                        }
                        else
                        {
                            _1640 = (-1.0) - _1357;
                        }
                        vec4 _1399 = floor((textureLod(font_effects, _757 + vec2(0.75, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1401 = _1399.w;
                        float _1405 = _1399.z;
                        float _1408 = (mod(_1401, 128.0) * 2.0) + floor(_1405 * 0.0078125);
                        float _1420 = ((mod(_1405, 128.0) + (_1399.y * 0.00390625)) + (_1399.x * 1.52587890625e-05)) * 0.0078125;
                        float _1641;
                        if (_1401 < 128.0)
                        {
                            _1641 = 1.0 + _1420;
                        }
                        else
                        {
                            _1641 = (-1.0) - _1420;
                        }
                        vec2 _859 = _523.xy - _830;
                        _1642 = length((_859 * vec2(_1250, (_1282 == 0.0) ? 0.0 : (_1639 * exp2(_1282 - 127.0)))) + (_859.yx * vec2((_1345 == 0.0) ? 0.0 : (_1640 * exp2(_1345 - 127.0)), (_1408 == 0.0) ? 0.0 : (_1641 * exp2(_1408 - 127.0)))));
                    }
                    float _1643;
                    if (_767)
                    {
                        _1643 = 1.0 - abs(mod(_1642 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1643 = clamp(_1642, 0.0, 1.0);
                    }
                    vec4 _1456 = textureLod(font_effects, _757 + vec2(0.3125, 0.0), 0.0);
                    vec4 _1467 = textureLod(font_effects, _757 + vec2(0.375, 0.0), 0.0);
                    float _1477 = (_1456.x * 0.996108949184417724609375) + (_1456.y * 0.00389105058275163173675537109375);
                    float _1486 = (_1456.z * 0.996108949184417724609375) + (_1456.w * 0.00389105058275163173675537109375);
                    float _1495 = (_1467.x * 0.996108949184417724609375) + (_1467.y * 0.00389105058275163173675537109375);
                    float _1504 = (_1467.z * 0.996108949184417724609375) + (_1467.w * 0.00389105058275163173675537109375);
                    float _1644;
                    if (_1486 <= _1477)
                    {
                        _1644 = step(_1486, _1643);
                    }
                    else
                    {
                        _1644 = clamp((_1643 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    vec4 _1647;
                    if (_1643 >= _1486)
                    {
                        float _1646;
                        if (_1495 <= _1486)
                        {
                            _1646 = step(_1495, _1643);
                        }
                        else
                        {
                            _1646 = clamp((_1643 - _1486) / (_1495 - _1486), 0.0, 1.0);
                        }
                        _1647 = mix(_1024, _1035, vec4(_1646));
                    }
                    else
                    {
                        _1647 = mix(_1013, _1024, vec4(_1644));
                    }
                    vec4 _1651;
                    if (_1643 >= _1495)
                    {
                        float _1650;
                        if (_1504 <= _1495)
                        {
                            _1650 = step(_1504, _1643);
                        }
                        else
                        {
                            _1650 = clamp((_1643 - _1495) / (_1504 - _1495), 0.0, 1.0);
                        }
                        _1651 = mix(_1035, _1046, vec4(_1650));
                    }
                    else
                    {
                        _1651 = _1647;
                    }
                    _1654 = _1651;
                }
                _1653 = _1654;
            }
            else
            {
                _1653 = _1013;
            }
            _1672 = vec4(_1653.xyz * 1.0, min(face_color.w, _1653.w));
        }
        else
        {
            _1672 = face_color;
        }
        vec4 _1634 = _523;
        _1634.z = 0.0;
        _1692 = _1634;
        _1691 = _1672;
    }
    else
    {
        _1692 = _523;
        _1691 = face_color;
    }
    var_effect = _1692;
    var_face_color = _1691;
    var_outline_color = outline_color;
    bool _537 = layer_mask.z < 0.0;
    vec2 _1693;
    if (_537)
    {
        _1693 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1693 = vec2(0.0);
    }
    var_decoration = _1693;
    float _555 = step(1.5, layer_mask.x);
    float _562 = step(2.5, layer_mask.x);
    vec3 _568 = vec3(1.0 - _555, _555 * (1.0 - _562), _562);
    bvec3 _574 = bvec3(_537);
    vec3 _575 = vec3(_574.x ? _568.x : layer_mask.x, _574.y ? _568.y : layer_mask.y, _574.z ? _568.z : layer_mask.z);
    var_layer_mask.x = _575.x;
    var_layer_mask.y = _575.y;
    var_layer_mask.z = _575.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    var_shadow_color = shadow_color;
    var_shadow_uses_face_coverage = step(1.25, sdf_params.w);
    gl_Position = _605.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
ªS
£S#version 430

layout(binding = 0) uniform sampler2D font_effects;
layout(binding = 1) uniform sampler2D texture_sampler;

layout(location = 7) in vec2 var_decoration;
layout(location = 0) in vec4 var_effect;
layout(location = 2) in vec4 var_face_color;
layout(location = 5) in vec4 var_layer_mask;
layout(location = 1) in vec2 var_texcoord0;
layout(location = 3) in vec4 var_outline_color;
layout(location = 6) in float var_shadow_uses_face_coverage;
layout(location = 4) in vec4 var_shadow_color;
layout(location = 0) out vec4 out_fragColor;

void main()
{
    float _634 = abs(var_effect.z);
    vec4 _1682;
    if (_634 >= 0.5)
    {
        vec4 _740 = texture(font_effects, vec2(0.0));
        vec4 _943 = floor((_740 * 255.0) + vec4(0.5));
        float _945 = _943.w;
        float _949 = _943.z;
        float _952 = (mod(_945, 128.0) * 2.0) + floor(_949 * 0.0078125);
        float _964 = ((mod(_949, 128.0) + (_943.y * 0.00390625)) + (_943.x * 1.52587890625e-05)) * 0.0078125;
        float _1645;
        if (_945 < 128.0)
        {
            _1645 = 1.0 + _964;
        }
        else
        {
            _1645 = (-1.0) - _964;
        }
        vec2 _748 = vec2(0.03125, (floor(_634 + 0.5) + 0.5) * ((_952 == 0.0) ? 0.0 : (_1645 * exp2(_952 - 127.0))));
        vec4 _993 = texture(font_effects, _748);
        float _755 = floor((_993.x * 255.0) + 0.5);
        bool _758 = _993.z > 0.0;
        vec4 _1004 = texture(font_effects, _748 + vec2(0.0625, 0.0));
        vec4 _1663;
        if (_755 > 0.5)
        {
            vec4 _1015 = texture(font_effects, _748 + vec2(0.125, 0.0));
            vec4 _1026 = texture(font_effects, _748 + vec2(0.1875, 0.0));
            vec4 _1037 = texture(font_effects, _748 + vec2(0.25, 0.0));
            vec4 _1664;
            if (_755 > 2.5)
            {
                vec2 _1662;
                if (_758)
                {
                    _1662 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1662 = var_effect.xy;
                }
                vec2 _797 = clamp(_1662, vec2(0.0), vec2(1.0));
                vec4 _802 = vec4(_797.x);
                _1664 = mix(mix(_1004, _1015, _802), mix(_1026, _1037, _802), vec4(_797.y));
            }
            else
            {
                vec4 _1062 = texture(font_effects, _748 + vec2(0.4375, 0.0));
                vec4 _1075 = floor((_1062 * 255.0) + vec4(0.5));
                float _1077 = _1075.w;
                float _1081 = _1075.z;
                float _1084 = (mod(_1077, 128.0) * 2.0) + floor(_1081 * 0.0078125);
                float _1096 = ((mod(_1081, 128.0) + (_1075.y * 0.00390625)) + (_1075.x * 1.52587890625e-05)) * 0.0078125;
                float _1646;
                if (_1077 < 128.0)
                {
                    _1646 = 1.0 + _1096;
                }
                else
                {
                    _1646 = (-1.0) - _1096;
                }
                vec4 _1125 = texture(font_effects, _748 + vec2(0.5, 0.0));
                vec4 _1138 = floor((_1125 * 255.0) + vec4(0.5));
                float _1140 = _1138.w;
                float _1144 = _1138.z;
                float _1147 = (mod(_1140, 128.0) * 2.0) + floor(_1144 * 0.0078125);
                float _1159 = ((mod(_1144, 128.0) + (_1138.y * 0.00390625)) + (_1138.x * 1.52587890625e-05)) * 0.0078125;
                float _1647;
                if (_1140 < 128.0)
                {
                    _1647 = 1.0 + _1159;
                }
                else
                {
                    _1647 = (-1.0) - _1159;
                }
                vec2 _821 = vec2((_1084 == 0.0) ? 0.0 : (_1646 * exp2(_1084 - 127.0)), (_1147 == 0.0) ? 0.0 : (_1647 * exp2(_1147 - 127.0)));
                vec4 _1188 = texture(font_effects, _748 + vec2(0.5625, 0.0));
                vec4 _1201 = floor((_1188 * 255.0) + vec4(0.5));
                float _1203 = _1201.w;
                float _1207 = _1201.z;
                float _1210 = (mod(_1203, 128.0) * 2.0) + floor(_1207 * 0.0078125);
                float _1222 = ((mod(_1207, 128.0) + (_1201.y * 0.00390625)) + (_1201.x * 1.52587890625e-05)) * 0.0078125;
                float _1648;
                if (_1203 < 128.0)
                {
                    _1648 = 1.0 + _1222;
                }
                else
                {
                    _1648 = (-1.0) - _1222;
                }
                float _1241 = (_1210 == 0.0) ? 0.0 : (_1648 * exp2(_1210 - 127.0));
                float _1652;
                if (_755 < 1.5)
                {
                    _1652 = dot(var_effect.xy, _821) + _1241;
                }
                else
                {
                    vec4 _1251 = texture(font_effects, _748 + vec2(0.625, 0.0));
                    vec4 _1264 = floor((_1251 * 255.0) + vec4(0.5));
                    float _1266 = _1264.w;
                    float _1270 = _1264.z;
                    float _1273 = (mod(_1266, 128.0) * 2.0) + floor(_1270 * 0.0078125);
                    float _1285 = ((mod(_1270, 128.0) + (_1264.y * 0.00390625)) + (_1264.x * 1.52587890625e-05)) * 0.0078125;
                    float _1649;
                    if (_1266 < 128.0)
                    {
                        _1649 = 1.0 + _1285;
                    }
                    else
                    {
                        _1649 = (-1.0) - _1285;
                    }
                    vec4 _1314 = texture(font_effects, _748 + vec2(0.6875, 0.0));
                    vec4 _1327 = floor((_1314 * 255.0) + vec4(0.5));
                    float _1329 = _1327.w;
                    float _1333 = _1327.z;
                    float _1336 = (mod(_1329, 128.0) * 2.0) + floor(_1333 * 0.0078125);
                    float _1348 = ((mod(_1333, 128.0) + (_1327.y * 0.00390625)) + (_1327.x * 1.52587890625e-05)) * 0.0078125;
                    float _1650;
                    if (_1329 < 128.0)
                    {
                        _1650 = 1.0 + _1348;
                    }
                    else
                    {
                        _1650 = (-1.0) - _1348;
                    }
                    vec4 _1377 = texture(font_effects, _748 + vec2(0.75, 0.0));
                    vec4 _1390 = floor((_1377 * 255.0) + vec4(0.5));
                    float _1392 = _1390.w;
                    float _1396 = _1390.z;
                    float _1399 = (mod(_1392, 128.0) * 2.0) + floor(_1396 * 0.0078125);
                    float _1411 = ((mod(_1396, 128.0) + (_1390.y * 0.00390625)) + (_1390.x * 1.52587890625e-05)) * 0.0078125;
                    float _1651;
                    if (_1392 < 128.0)
                    {
                        _1651 = 1.0 + _1411;
                    }
                    else
                    {
                        _1651 = (-1.0) - _1411;
                    }
                    vec2 _850 = var_effect.xy - _821;
                    _1652 = length((_850 * vec2(_1241, (_1273 == 0.0) ? 0.0 : (_1649 * exp2(_1273 - 127.0)))) + (_850.yx * vec2((_1336 == 0.0) ? 0.0 : (_1650 * exp2(_1336 - 127.0)), (_1399 == 0.0) ? 0.0 : (_1651 * exp2(_1399 - 127.0)))));
                }
                float _1653;
                if (_758)
                {
                    _1653 = 1.0 - abs(mod(_1652 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1653 = clamp(_1652, 0.0, 1.0);
                }
                vec4 _1447 = texture(font_effects, _748 + vec2(0.3125, 0.0));
                vec4 _1458 = texture(font_effects, _748 + vec2(0.375, 0.0));
                float _1468 = (_1447.x * 0.996108949184417724609375) + (_1447.y * 0.00389105058275163173675537109375);
                float _1477 = (_1447.z * 0.996108949184417724609375) + (_1447.w * 0.00389105058275163173675537109375);
                float _1486 = (_1458.x * 0.996108949184417724609375) + (_1458.y * 0.00389105058275163173675537109375);
                float _1495 = (_1458.z * 0.996108949184417724609375) + (_1458.w * 0.00389105058275163173675537109375);
                float _1654;
                if (_1477 <= _1468)
                {
                    _1654 = step(_1477, _1653);
                }
                else
                {
                    _1654 = clamp((_1653 - _1468) / (_1477 - _1468), 0.0, 1.0);
                }
                vec4 _1657;
                if (_1653 >= _1477)
                {
                    float _1656;
                    if (_1486 <= _1477)
                    {
                        _1656 = step(_1486, _1653);
                    }
                    else
                    {
                        _1656 = clamp((_1653 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    _1657 = mix(_1015, _1026, vec4(_1656));
                }
                else
                {
                    _1657 = mix(_1004, _1015, vec4(_1654));
                }
                vec4 _1661;
                if (_1653 >= _1486)
                {
                    float _1660;
                    if (_1495 <= _1486)
                    {
                        _1660 = step(_1495, _1653);
                    }
                    else
                    {
                        _1660 = clamp((_1653 - _1486) / (_1495 - _1486), 0.0, 1.0);
                    }
                    _1661 = mix(_1026, _1037, vec4(_1660));
                }
                else
                {
                    _1661 = _1657;
                }
                _1664 = _1661;
            }
            _1663 = _1664;
        }
        else
        {
            _1663 = _1004;
        }
        _1682 = vec4(_1663.xyz * 1.0, min(var_face_color.w, _1663.w));
    }
    else
    {
        _1682 = var_face_color;
    }
    vec4 _533 = texture(texture_sampler, var_texcoord0);
    float _539 = _533.x;
    float _540 = _1682.w * _539;
    float _556 = min(var_outline_color.w * _533.y, 1.0 - (_540 * var_layer_mask.w));
    float _1683;
    if (var_decoration.y > 0.0)
    {
        _1683 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1683 = 1.0;
    }
    out_fragColor = ((((vec4(_1682.xyz, 1.0) * var_layer_mask.x) * _540) + ((vec4(var_outline_color.xyz, 1.0) * var_layer_mask.y) * _556)) + ((vec4(var_shadow_color.xyz, 1.0) * var_layer_mask.z) * min(var_shadow_color.w * mix(_533.z, _539, var_shadow_uses_face_coverage), 1.0 - ((_540 + _556) * var_layer_mask.w)))) * _1683;
}


Ëk
Äk#     ·                GLSL.std.450                      main    ÿ          	          9  P  Q  S  U  Y  c  l       Œ        main      7   font_effects      ÿ  var_texcoord0       texcoord0       var_effect      effect      var_face_color    	  face_color      var_outline_color       outline_color       layer_mask      var_decoration    9  var_layer_mask    P  var_shadow_color      Q  shadow_color     
 S  var_shadow_uses_face_coverage     U  sdf_params    Y  gl_Position   [  vs_uniforms   [      view_proj     ]        c  position      l  var_is_single_layer G  7       G  7   !       G  7   "       G  ÿ      G  ÿ        G        G          G        G           G          G        G          G  	      G  	        G        G        G          G        G          G        G        G          G        G          G         G  #      G  $      G  *      G  +      G  ,      G  2      G  3      G  4      G  8      G  9      G  9        G  <      G  H      G  J      G  K      G  M      G  N      G  P      G  P        G  Q      G  Q        G  R      G  S      G  S        G  U      G  U        G  W      G  X      G  Y         G  [     H  [         H  [            H  [      #       G  ]  !      G  ]  "       G  c      G  c         G  e      G  g      G  i      G  j      G  l      G  l        G  ì      G  í      G  ä      G  ê      G  ï      G  õ      G  ú      G         G        G        G        G        G  )      G  /      G  h      G  n      G  §      G  ­      G  æ      G  ì      G  %      G  +      G  d      G  j      G  ª      G  °      G  µ      G  »      G             !                              
           '    	 4                              5   4      6       5   ;  6   7       +     ;     €=+     =         E           +  E   F       +     I   ÿ ?+  E   K      +     N   ÿ ;+     U     C+     W      ?+  E   \      +     _      C+     a      @+  E   c      +     j     €?+     p     €;+     u     €7+     x      <+     ˆ     şB,     ´   =   =   +     ¹      =+     í      @+     7    À?  ß           ş        ;  ş  ÿ                 ;                  
   ;                 
   ;         ;         ;    	     ;         ;                 ß  ;                    ;  ş       ;    9       =  '         @        ;    P     ;    Q     ;  @  S     +     T     ?;    U     ;    Y       Z  
        [  Z     \     [  ;  \  ]       ^         +  ^  _         `     Z  ;    c     ;  @  l     ,  
     W   W   W   W   ,     Ÿ  ;   =   +           >,     ¡     =   +     ¢    @>,     £  ¢  =   +     ¤    €>,     ¥  ¤  =   +     ¦    à>,     §  ¦  =   ,     ¨  j   j   ,     ©  W   =   +     ª    ?,     «  ª  =   +     ¬     ?,     ­  ¬  =   +     ®    0?,     ¯  ®  =   +     °     >,     ±  °  =   +     ²    À>,     ³  ²  =   +     ´    @?,     µ  ´  =   +     ¶    €¿6               ø     =         >  ÿ    =  
       >      =  
       =  
     	  Q     s       ¸  '   t  s  =   ÷  z      ú  t  u  z  ø  u       ƒ        s  ¾  '   „  ƒ  W   ÷  ˜      ú  „  …  ˜  ø  …  =  5   ì  7   X  
   í  ì  ´      =     
   µ  í  U     
   ·  µ      
   ¸        ·  Q     º  ¸          »  º  _   …     ¼  »  a   Q     ¾  ¸     …     ¿  ¾  x        À        ¿       Á  ¼  À       Ä  ¾  _   Q     Æ  ¸     …     Ç  Æ  p        È  Ä  Ç  Q     Ê  ¸      …     Ë  Ê  u        Ì  È  Ë  …     Í  Ì  x        Î  j   Í  ¸  '   Ñ  º  _   ÷  ×      ú  Ñ  Ò  Ô  ø  Ò  ù  ×  ø  Ô  ƒ     Ö  ¶  Í  ù  ×  ø  ×  õ     c  Î  Ò  Ö  Ô  ƒ     Ú  Á  ˆ        Û        Ú  …     Ü  c  Û  ´  '   Ş  Á  =   ©     à  Ş  =   Ü       ğ  ƒ  W        ñ        ğ       ò  ñ  W   …     ô  ò  à  P     õ  ¹   ô  =  5   ä  7   X  
   ê  ä  õ     =   Q     ù  ê      …     ú  ù  U        û  ú  W        ü        û  Q     ş  ê     º  '   ÿ  ş  =   =  5   ï  7        ô  õ  Ÿ  X  
   õ  ï  ô     =   º  '     ü  W   ÷  «      ú      «  ø    =  5   ú  7        ÿ  õ  ¡  X  
      ú  ÿ     =   =  5     7        
  õ  £  X  
       
     =   =  5     7          õ  ¥  X  
            =   º  '     ü  í   ÷  ª      ú      7  ø    ÷  !      ú  ÿ      ø    Q             Q                                a   ƒ         j                  ƒ       j     Q                            "    a   ƒ     #  "  j        $        #  ƒ     %  j   $  P         %  ù  !  ø    O                   ù  !  ø  !  õ     t                &     +   t  ´   ¨  Q     *  &      P  
   +  *  *  *  *    
   ,     .   õ     +    
   2     .       +  Q     4  &     P  
   5  4  4  4  4    
   6     .   ,  2  5  ù  ª  ø  7  =  5   )  7        .  õ  §  X  
   /  )  .     =     
   9  /  U     
   ;  9      
   <        ;  Q     >  <          ?  >  _   …     @  ?  a   Q     B  <     …     C  B  x        D        C       E  @  D       H  B  _   Q     J  <     …     K  J  p        L  H  K  Q     N  <      …     O  N  u        P  L  O  …     Q  P  x        R  j   Q  ¸  '   U  >  _   ÷  [      ú  U  V  X  ø  V  ù  [  ø  X  ƒ     Z  ¶  Q  ù  [  ø  [  õ     d  R  V  Z  X  ƒ     ^  E  ˆ        _        ^  …     `  d  _  ´  '   b  E  =   ©     d  b  =   `  =  5   h  7        m  õ  ©  X  
   n  h  m     =     
   x  n  U     
   z  x      
   {        z  Q     }  {          ~  }  _   …       ~  a   Q       {     …     ‚    x        ƒ        ‚       „    ƒ       ‡    _   Q     ‰  {     …     Š  ‰  p        ‹  ‡  Š  Q       {      …         u          ‹    …         x        ‘  j     ¸  '   ”  }  _   ÷  š      ú  ”  •  —  ø  •  ù  š  ø  —  ƒ     ™  ¶    ù  š  ø  š  õ     e  ‘  •  ™  —  ƒ       „  ˆ                  …     Ÿ  e    ´  '   ¡  „  =   ©     £  ¡  =   Ÿ  P     >  d  £  =  5   §  7        ¬  õ  «  X  
   ­  §  ¬     =     
   ·  ­  U     
   ¹  ·      
   º        ¹  Q     ¼  º          ½  ¼  _   …     ¾  ½  a   Q     À  º     …     Á  À  x        Â        Á       Ã  ¾  Â       Æ  À  _   Q     È  º     …     É  È  p        Ê  Æ  É  Q     Ì  º      …     Í  Ì  u        Î  Ê  Í  …     Ï  Î  x        Ğ  j   Ï  ¸  '   Ó  ¼  _   ÷  Ù      ú  Ó  Ô  Ö  ø  Ô  ù  Ù  ø  Ö  ƒ     Ø  ¶  Ï  ù  Ù  ø  Ù  õ     f  Ğ  Ô  Ø  Ö  ƒ     Ü  Ã  ˆ        İ        Ü  …     Ş  f  İ  ´  '   à  Ã  =   ©     â  à  =   Ş  ¸  '   C  ü  7  ÷  e      ú  C  D  K  ø  D  O     F             ”     H  F  >       J  H  â  ù  e  ø  K  =  5   æ  7        ë  õ  ­  X  
   ì  æ  ë     =     
   ö  ì  U     
   ø  ö      
   ù        ø  Q     û  ù          ü  û  _   …     ı  ü  a   Q     ÿ  ù     …        ÿ  x                          ı           ÿ  _   Q       ù     …         p        	      Q       ù      …         u          	    …         x          j     ¸  '     û  _   ÷        ú        ø    ù    ø    ƒ       ¶    ù    ø    õ     g          ƒ         ˆ                  …       g    ´  '       =   ©     !    =     P     P  â  !  =  5   %  7        *  õ  ¯  X  
   +  %  *     =     
   5  +  U     
   7  5      
   8        7  Q     :  8          ;  :  _   …     <  ;  a   Q     >  8     …     ?  >  x        @        ?       A  <  @       D  >  _   Q     F  8     …     G  F  p        H  D  G  Q     J  8      …     K  J  u        L  H  K  …     M  L  x        N  j   M  ¸  '   Q  :  _   ÷  W      ú  Q  R  T  ø  R  ù  W  ø  T  ƒ     V  ¶  M  ù  W  ø  W  õ     h  N  R  V  T  ƒ     Z  A  ˆ        [        Z  …     \  h  [  ´  '   ^  A  =   ©     `  ^  =   \  =  5   d  7        i  õ  µ  X  
   j  d  i     =     
   t  j  U     
   v  t      
   w        v  Q     y  w          z  y  _   …     {  z  a   Q     }  w     …     ~  }  x                ~       €  {         ƒ  }  _   Q     …  w     …     †  …  p        ‡  ƒ  †  Q     ‰  w      …     Š  ‰  u        ‹  ‡  Š  …     Œ  ‹  x          j   Œ  ¸  '     y  _   ÷  –      ú    ‘  “  ø  ‘  ù  –  ø  “  ƒ     •  ¶  Œ  ù  –  ø  –  õ     i    ‘  •  “  ƒ     ™  €  ˆ        š        ™  …     ›  i  š  ´  '     €  =   ©     Ÿ    =   ›  P     W  `  Ÿ  O     Y             ƒ     [  Y  >  …     ^  [  P  O     `  [  [         …     b  `  W       c  ^  b       d     B   c  ù  e  ø  e  õ     j  J  D  d  –  ÷  p      ú  ÿ  g  m  ø  g  Q     j            k  j  j       £  k  a   ƒ     ¤  £  j        ¥        ¤  ƒ     ¦  j   ¥  ù  p  ø  m       o     +   j  =   j   ù  p  ø  p  õ     k  ¦  g  o  m  =  5   ª  7        ¯  õ  ±  X  
   °  ª  ¯     =   =  5   µ  7        º  õ  ³  X  
   »  µ  º     =   Q     À  °      …     Á  À  I   Q     Ã  °     …     Ä  Ã  N        Å  Á  Ä  Q     É  °     …     Ê  É  I   Q     Ì  °     …     Í  Ì  N        Î  Ê  Í  Q     Ò  »      …     Ó  Ò  I   Q     Õ  »     …     Ö  Õ  N        ×  Ó  Ö  Q     Û  »     …     Ü  Û  I   Q     Ş  »     …     ß  Ş  N        à  Ü  ß  ¼  '   æ  Î  Å  ÷  ô      ú  æ  ç  ë  ø  ç       ê     0   Î  k  ù  ô  ø  ë  ƒ     î  k  Å  ƒ     ñ  Î  Å  ˆ     ò  î  ñ       ó     +   ò  =   j   ù  ô  ø  ô  õ     l  ê  ç  ó  ë  P  
   ˆ  l  l  l  l    
   ‰     .   õ     ˆ  ¾  '   Œ  k  Î  ÷  ˜      ú  Œ    –  ø    ¼  '   û  ×  Î  ÷  	      ú  û  ü     ø  ü       ÿ     0   ×  k  ù  	  ø     ƒ       k  Î  ƒ       ×  Î  ˆ                     +     =   j   ù  	  ø  	  õ     n  ÿ  ü       P  
   ”  n  n  n  n    
   •     .        ”  ù  ˜  ø  –  ù  ˜  ø  ˜  õ  
   o  •  	  ‰  –  ¾  '   œ  k  ×  ÷  ¨      ú  œ    ¦  ø    ¼  '     à  ×  ÷        ú        ø              0   à  k  ù    ø    ƒ       k  ×  ƒ       à  ×  ˆ                     +     =   j   ù    ø    õ     r          P  
   ¤  r  r  r  r    
   ¥     .       ¤  ù  ¨  ø  ¦  ù  ¨  ø  ¨  õ  
   s  ¥    o  ¦  ù  ª  ø  ª  õ  
   v  6  !  s  ¨  ù  «  ø  «  õ  
   u  õ  ×  v  ª  Q     ‰       Q     ‹  u          Œ     %   ‰  ‹  O  ß    u  u              ß  ’    j   Q     ”  ’      Q     •  ’     Q     –  ’     P  
   —  ”  •  –  Œ  ù  ˜  ø  ˜  õ  
   ˆ    u  —  «  R  
   b  =        ù  z  ø  z  õ  
   œ       b  ˜  õ  
   ›       ˆ  ˜  >    œ  >    ›  =  
       >      A        c   =         ¸  '       =   ÷        ú      %  ø    A        K   =               #    P     $     #  ù    ø  %  ù    ø    õ       $    ´   %  >      A    )    F   =     *  )       +     0   7  *  ƒ     ,  j   +       2     0   í   *  ƒ     3  j   2  …     4  +  3  P  ß  8  ,  4  2  =  ß  <    P  =  >        ©  ß  ?  >  8  <  A  @  A  9  F   Q     B  ?      >  A  B  A  @  C  9  K   Q     D  ?     >  C  D  A  @  E  9  c   Q     F  ?     >  E  F  =     H  A  =     J  C  …     K  H  J  =     M  E  …     N  K  M  A  @  O  9  \   >  O  N  =  
   R  Q  >  P  R  A    V  U  \   =     W  V       X     0   T  W  >  S  X  A  `  a  ]  _  =  Z  b  a  A    d  c  F   =     e  d  A    f  c  K   =     g  f  A    h  c  c   =     i  h  P  
   j  e  g  i  j   ‘  
   k  b  j  >  Y  k  ı  8   
Ãd
¼d#     ­                GLSL.std.450                     main    í            2  6  k               Œ        main      5   font_effects      í  var_decoration      var_effect      var_face_color      var_layer_mask      texture_sampler     var_texcoord0       var_outline_color    
 2  var_shadow_uses_face_coverage     6  var_shadow_color      k  out_fragColor   G  5       G  5   !       G  5   "       G  í        G           G        G          G        G        G          G        G        G    !      G    "      G        G        G          G        G        G        G        G          G         G  "      G  #      G  /      G  2      G  2        G  3      G  4      G  6      G  6        G  8      G  H      G  T      G  U      G  W      G  X      G  Y      G  Z      G  [      G  `      G  a      G  c      G  d      G  e      G  f      G  g      G  k         G  n      G  p      G  ã      G  ä      G  Û      G  á      G  æ      G  ì      G  ñ      G  ÷      G  ü      G        G        G        G         G  &      G  _      G  e      G        G  ¤      G  İ      G  ã      G        G  "      G  [      G  a      G  ¡      G  §      G  ¬      G  ²           !                              
           '    	 2                              3   2      4       3   ;  4   5       +     9     €=+     ;         C           +  C   D       +     G   ÿ ?+  C   I      +     L   ÿ ;+     S     C+     U      ?+  C   Z      +     ]      C+     _      @+  C   a      +     h     €?+     n     €;+     s     €7+     v      <+     †     şB,     ²   ;   ;   +     ·      =+     ë      @+     5    À?  İ           ì        ;  ì  í        î                
   ;         ;         ;         ;  4         ;  ì       ;         ;  î  2     ;    6        j     
   ;  j  k     ,  
   ”  U   U   U   U   ,     •  9   ;   +     –     >,     —  –  ;   +     ˜    @>,     ™  ˜  ;   +     š    €>,     ›  š  ;   +     œ    à>,       œ  ;   ,       h   h   ,     Ÿ  U   ;   +          ?,     ¡     ;   +     ¢     ?,     £  ¢  ;   +     ¤    0?,     ¥  ¤  ;   +     ¦     >,     §  ¦  ;   +     ¨    À>,     ©  ¨  ;   +     ª    @?,     «  ª  ;   +     ¬    €¿6               ø     =  
       =  
       Q     y            z        y  ¾  '   {  z  U   ÷        ú  {  |    ø  |  =  3   ã  5   W  
   ä  ã  ²     
   ¬  ä  S     
   ®  ¬  ”    
   ¯        ®  Q     ±  ¯          ²  ±  ]   …     ³  ²  _   Q     µ  ¯     …     ¶  µ  v        ·        ¶       ¸  ³  ·       »  µ  ]   Q     ½  ¯     …     ¾  ½  n        ¿  »  ¾  Q     Á  ¯      …     Â  Á  s        Ã  ¿  Â  …     Ä  Ã  v        Å  h   Ä  ¸  '   È  ±  ]   ÷  Î      ú  È  É  Ë  ø  É  ù  Î  ø  Ë  ƒ     Í  ¬  Ä  ù  Î  ø  Î  õ     m  Å  É  Í  Ë  ƒ     Ñ  ¸  †        Ò        Ñ  …     Ó  m  Ò  ´  '   Õ  ¸  ;   ©     ×  Õ  ;   Ó       ç  z  U        è        ç       é  è  U   …     ë  é  ×  P     ì  ·   ë  =  3   Û  5   W  
   á  Û  ì  Q     ğ  á      …     ñ  ğ  S        ò  ñ  U        ó        ò  Q     õ  á     º  '   ö  õ  ;   =  3   æ  5        ë  ì  •  W  
   ì  æ  ë  º  '   ú  ó  U   ÷  ¢      ú  ú  û  ¢  ø  û  =  3   ñ  5        ö  ì  —  W  
   ÷  ñ  ö  =  3   ü  5          ì  ™  W  
     ü    =  3     5          ì  ›  W  
         º  '     ó  ë   ÷  ¡      ú      .  ø    ÷        ú  ö      ø    Q     	        Q                   	             _   ƒ         h                  ƒ       h     Q                                _   ƒ         h                  ƒ       h     P           ù    ø    O                  ù    ø    õ     ~                    +   ~  ²     Q     !        P  
   "  !  !  !  !    
   #     .   ì  ÷  "    
   )     .       "  Q     +       P  
   ,  +  +  +  +    
   -     .   #  )  ,  ù  ¡  ø  .  =  3      5        %  ì    W  
   &     %    
   0  &  S     
   2  0  ”    
   3        2  Q     5  3          6  5  ]   …     7  6  _   Q     9  3     …     :  9  v        ;        :       <  7  ;       ?  9  ]   Q     A  3     …     B  A  n        C  ?  B  Q     E  3      …     F  E  s        G  C  F  …     H  G  v        I  h   H  ¸  '   L  5  ]   ÷  R      ú  L  M  O  ø  M  ù  R  ø  O  ƒ     Q  ¬  H  ù  R  ø  R  õ     n  I  M  Q  O  ƒ     U  <  †        V        U  …     W  n  V  ´  '   Y  <  ;   ©     [  Y  ;   W  =  3   _  5        d  ì  Ÿ  W  
   e  _  d    
   o  e  S     
   q  o  ”    
   r        q  Q     t  r          u  t  ]   …     v  u  _   Q     x  r     …     y  x  v        z        y       {  v  z       ~  x  ]   Q     €  r     …       €  n        ‚  ~    Q     „  r      …     …  „  s        †  ‚  …  …     ‡  †  v        ˆ  h   ‡  ¸  '   ‹  t  ]   ÷  ‘      ú  ‹  Œ    ø  Œ  ù  ‘  ø    ƒ       ¬  ‡  ù  ‘  ø  ‘  õ     o  ˆ  Œ      ƒ     ”  {  †        •        ”  …     –  o  •  ´  '   ˜  {  ;   ©     š  ˜  ;   –  P     5  [  š  =  3     5        £  ì  ¡  W  
   ¤    £    
   ®  ¤  S     
   °  ®  ”    
   ±        °  Q     ³  ±          ´  ³  ]   …     µ  ´  _   Q     ·  ±     …     ¸  ·  v        ¹        ¸       º  µ  ¹       ½  ·  ]   Q     ¿  ±     …     À  ¿  n        Á  ½  À  Q     Ã  ±      …     Ä  Ã  s        Å  Á  Ä  …     Æ  Å  v        Ç  h   Æ  ¸  '   Ê  ³  ]   ÷  Ğ      ú  Ê  Ë  Í  ø  Ë  ù  Ğ  ø  Í  ƒ     Ï  ¬  Æ  ù  Ğ  ø  Ğ  õ     p  Ç  Ë  Ï  Í  ƒ     Ó  º  †        Ô        Ó  …     Õ  p  Ô  ´  '   ×  º  ;   ©     Ù  ×  ;   Õ  ¸  '   :  ó  5  ÷  \      ú  :  ;  B  ø  ;  O     =             ”     ?  =  5       A  ?  Ù  ù  \  ø  B  =  3   İ  5        â  ì  £  W  
   ã  İ  â    
   í  ã  S     
   ï  í  ”    
   ğ        ï  Q     ò  ğ          ó  ò  ]   …     ô  ó  _   Q     ö  ğ     …     ÷  ö  v        ø        ÷       ù  ô  ø       ü  ö  ]   Q     ş  ğ     …     ÿ  ş  n           ü  ÿ  Q       ğ      …         s               …         v          h     ¸  '   	  ò  ]   ÷        ú  	  
    ø  
  ù    ø    ƒ       ¬    ù    ø    õ     q    
      ƒ       ù  †                  …       q    ´  '     ù  ;   ©         ;     P     G  Ù    =  3     5        !  ì  ¥  W  
   "    !    
   ,  "  S     
   .  ,  ”    
   /        .  Q     1  /          2  1  ]   …     3  2  _   Q     5  /     …     6  5  v        7        6       8  3  7       ;  5  ]   Q     =  /     …     >  =  n        ?  ;  >  Q     A  /      …     B  A  s        C  ?  B  …     D  C  v        E  h   D  ¸  '   H  1  ]   ÷  N      ú  H  I  K  ø  I  ù  N  ø  K  ƒ     M  ¬  D  ù  N  ø  N  õ     r  E  I  M  K  ƒ     Q  8  †        R        Q  …     S  r  R  ´  '   U  8  ;   ©     W  U  ;   S  =  3   [  5        `  ì  «  W  
   a  [  `    
   k  a  S     
   m  k  ”    
   n        m  Q     p  n          q  p  ]   …     r  q  _   Q     t  n     …     u  t  v        v        u       w  r  v       z  t  ]   Q     |  n     …     }  |  n        ~  z  }  Q     €  n      …       €  s        ‚  ~    …     ƒ  ‚  v        „  h   ƒ  ¸  '   ‡  p  ]   ÷        ú  ‡  ˆ  Š  ø  ˆ  ù    ø  Š  ƒ     Œ  ¬  ƒ  ù    ø    õ     s  „  ˆ  Œ  Š  ƒ       w  †        ‘          …     ’  s  ‘  ´  '   ”  w  ;   ©     –  ”  ;   ’  P     N  W  –  O     P             ƒ     R  P  5  …     U  R  G  O     W  R  R         …     Y  W  N       Z  U  Y       [     B   Z  ù  \  ø  \  õ     t  A  ;  [    ÷  g      ú  ö  ^  d  ø  ^  Q     a            b  t  a       š  b  _   ƒ     ›  š  h        œ        ›  ƒ       h   œ  ù  g  ø  d       f     +   t  ;   h   ù  g  ø  g  õ     u    ^  f  d  =  3   ¡  5        ¦  ì  §  W  
   §  ¡  ¦  =  3   ¬  5        ±  ì  ©  W  
   ²  ¬  ±  Q     ·  §      …     ¸  ·  G   Q     º  §     …     »  º  L        ¼  ¸  »  Q     À  §     …     Á  À  G   Q     Ã  §     …     Ä  Ã  L        Å  Á  Ä  Q     É  ²      …     Ê  É  G   Q     Ì  ²     …     Í  Ì  L        Î  Ê  Í  Q     Ò  ²     …     Ó  Ò  G   Q     Õ  ²     …     Ö  Õ  L        ×  Ó  Ö  ¼  '   İ  Å  ¼  ÷  ë      ú  İ  Ş  â  ø  Ş       á     0   Å  u  ù  ë  ø  â  ƒ     å  u  ¼  ƒ     è  Å  ¼  ˆ     é  å  è       ê     +   é  ;   h   ù  ë  ø  ë  õ     v  á  Ş  ê  â  P  
     v  v  v  v    
   €     .   ì  ÷    ¾  '   ƒ  u  Å  ÷        ú  ƒ  „    ø  „  ¼  '   ò  Î  Å  ÷         ú  ò  ó  ÷  ø  ó       ö     0   Î  u  ù     ø  ÷  ƒ     ú  u  Å  ƒ     ı  Î  Å  ˆ     ş  ú  ı       ÿ     +   ş  ;   h   ù     ø     õ     x  ö  ó  ÿ  ÷  P  
   ‹  x  x  x  x    
   Œ     .   ÷    ‹  ù    ø    ù    ø    õ  
   y  Œ     €    ¾  '   “  u  Î  ÷  Ÿ      ú  “  ”    ø  ”  ¼  '     ×  Î  ÷        ú        ø              0   ×  u  ù    ø    ƒ       u  Î  ƒ       ×  Î  ˆ                     +     ;   h   ù    ø    õ     |          P  
   ›  |  |  |  |    
   œ     .       ›  ù  Ÿ  ø    ù  Ÿ  ø  Ÿ  õ  
   }  œ    y    ù  ¡  ø  ¡  õ  
   €  -    }  Ÿ  ù  ¢  ø  ¢  õ  
     ì  Î  €  ¡  Q     €       Q     ‚            ƒ     %   €  ‚  O  İ  …                  İ  ‰  …  h   Q     ‹  ‰      Q     Œ  ‰     Q       ‰     P  
     ‹  Œ    ƒ  ù    ø    õ  
   ’         ¢  A  î      Z   =         =  3       =         W  
         Q       ’     Q             …           A  î      Z   =          Q     "       …     #     "  …     '      ƒ     (  h   '       ,     %   #  (  Q     /       =     3  2       4     .   /    3  A  î  7  6  Z   =     8  7  …     :  8  4       >    ,  …     @  >    ƒ     A  h   @       E     %   :  A  A  î  G    D   =     H  G  Q     K  ’      Q     L  ’     Q     M  ’     P  
   N  K  L  M  h     
   O  N  H    
   Q  O    A  î  S    I   =     T  S  =  
   U    Q     W  U      Q     X  U     Q     Y  U     P  
   Z  W  X  Y  h     
   [  Z  T    
   ]  [  ,  A  î  _    a   =     `  _  =  
   a  6  Q     c  a      Q     d  a     Q     e  a     P  
   f  c  d  e  h     
   g  f  `    
   i  g  E    
   n  Q  ]    
   p  n  i  A  î    í  I   =         º  '       ;   ÷  &      ú      %  ø    A  î     í  D   =     !          "     
   !       #     0     "  ƒ     $  h   #  ù  &  ø  %  ù  &  ø  &  õ     “  $    h   %    
   r  p  “  >  k  r  ı  8  
m
äl#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

struct vs_uniforms
{
    float4x4 view_proj;
};

struct spvDescriptorSetBuffer0
{
    texture2d<float> font_effects [[id(0)]];
    sampler font_effectsSmplr [[id(1)]];
    constant vs_uniforms* m_605 [[id(2)]];
};

struct main0_out
{
    float4 var_effect [[user(locn0)]];
    float2 var_texcoord0 [[user(locn1)]];
    float4 var_face_color [[user(locn2)]];
    float4 var_outline_color [[user(locn3)]];
    float4 var_shadow_color [[user(locn4)]];
    float4 var_layer_mask [[user(locn5)]];
    float var_shadow_uses_face_coverage [[user(locn6)]];
    float2 var_decoration [[user(locn7)]];
    float var_is_single_layer [[user(locn8)]];
    float4 gl_Position [[position]];
};

struct main0_in
{
    float4 position [[attribute(0)]];
    float2 texcoord0 [[attribute(1)]];
    float4 face_color [[attribute(2)]];
    float4 outline_color [[attribute(3)]];
    float4 shadow_color [[attribute(4)]];
    float4 sdf_params [[attribute(5)]];
    float3 layer_mask [[attribute(6)]];
    float4 effect [[attribute(7)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant spvDescriptorSetBuffer0& spvDescriptorSet0 [[buffer(0)]])
{
    main0_out out = {};
    out.var_texcoord0 = in.texcoord0;
    out.var_effect = in.effect;
    float4 _523 = out.var_effect;
    float4 _1691;
    float4 _1692;
    if (_523.z < 0.0)
    {
        float _643 = abs(_523.z);
        float4 _1672;
        if (_643 >= 0.5)
        {
            float4 _952 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, float2(0.0), level(0.0)) * 255.0) + float4(0.5));
            float _954 = _952.w;
            float _958 = _952.z;
            float _961 = (mod(_954, 128.0) * 2.0) + floor(_958 * 0.0078125);
            float _973 = ((mod(_958, 128.0) + (_952.y * 0.00390625)) + (_952.x * 1.52587890625e-05)) * 0.0078125;
            float _1635;
            if (_954 < 128.0)
            {
                _1635 = 1.0 + _973;
            }
            else
            {
                _1635 = (-1.0) - _973;
            }
            float2 _757 = float2(0.03125, (floor(_643 + 0.5) + 0.5) * ((_961 == 0.0) ? 0.0 : (_1635 * exp2(_961 - 127.0))));
            float4 _1002 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, _757, level(0.0));
            float _764 = floor((_1002.x * 255.0) + 0.5);
            bool _767 = _1002.z > 0.0;
            float4 _1013 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.0625, 0.0)), level(0.0));
            float4 _1653;
            if (_764 > 0.5)
            {
                float4 _1024 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.125, 0.0)), level(0.0));
                float4 _1035 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.1875, 0.0)), level(0.0));
                float4 _1046 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.25, 0.0)), level(0.0));
                float4 _1654;
                if (_764 > 2.5)
                {
                    float2 _1652;
                    if (_767)
                    {
                        _1652 = float2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1652 = _523.xy;
                    }
                    float2 _806 = fast::clamp(_1652, float2(0.0), float2(1.0));
                    float4 _811 = float4(_806.x);
                    _1654 = mix(mix(_1013, _1024, _811), mix(_1035, _1046, _811), float4(_806.y));
                }
                else
                {
                    float4 _1084 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.4375, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1086 = _1084.w;
                    float _1090 = _1084.z;
                    float _1093 = (mod(_1086, 128.0) * 2.0) + floor(_1090 * 0.0078125);
                    float _1105 = ((mod(_1090, 128.0) + (_1084.y * 0.00390625)) + (_1084.x * 1.52587890625e-05)) * 0.0078125;
                    float _1636;
                    if (_1086 < 128.0)
                    {
                        _1636 = 1.0 + _1105;
                    }
                    else
                    {
                        _1636 = (-1.0) - _1105;
                    }
                    float4 _1147 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.5, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1149 = _1147.w;
                    float _1153 = _1147.z;
                    float _1156 = (mod(_1149, 128.0) * 2.0) + floor(_1153 * 0.0078125);
                    float _1168 = ((mod(_1153, 128.0) + (_1147.y * 0.00390625)) + (_1147.x * 1.52587890625e-05)) * 0.0078125;
                    float _1637;
                    if (_1149 < 128.0)
                    {
                        _1637 = 1.0 + _1168;
                    }
                    else
                    {
                        _1637 = (-1.0) - _1168;
                    }
                    float2 _830 = float2((_1093 == 0.0) ? 0.0 : (_1636 * exp2(_1093 - 127.0)), (_1156 == 0.0) ? 0.0 : (_1637 * exp2(_1156 - 127.0)));
                    float4 _1210 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.5625, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1212 = _1210.w;
                    float _1216 = _1210.z;
                    float _1219 = (mod(_1212, 128.0) * 2.0) + floor(_1216 * 0.0078125);
                    float _1231 = ((mod(_1216, 128.0) + (_1210.y * 0.00390625)) + (_1210.x * 1.52587890625e-05)) * 0.0078125;
                    float _1638;
                    if (_1212 < 128.0)
                    {
                        _1638 = 1.0 + _1231;
                    }
                    else
                    {
                        _1638 = (-1.0) - _1231;
                    }
                    float _1250 = (_1219 == 0.0) ? 0.0 : (_1638 * exp2(_1219 - 127.0));
                    float _1642;
                    if (_764 < 1.5)
                    {
                        _1642 = dot(_523.xy, _830) + _1250;
                    }
                    else
                    {
                        float4 _1273 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.625, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1275 = _1273.w;
                        float _1279 = _1273.z;
                        float _1282 = (mod(_1275, 128.0) * 2.0) + floor(_1279 * 0.0078125);
                        float _1294 = ((mod(_1279, 128.0) + (_1273.y * 0.00390625)) + (_1273.x * 1.52587890625e-05)) * 0.0078125;
                        float _1639;
                        if (_1275 < 128.0)
                        {
                            _1639 = 1.0 + _1294;
                        }
                        else
                        {
                            _1639 = (-1.0) - _1294;
                        }
                        float4 _1336 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.6875, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1338 = _1336.w;
                        float _1342 = _1336.z;
                        float _1345 = (mod(_1338, 128.0) * 2.0) + floor(_1342 * 0.0078125);
                        float _1357 = ((mod(_1342, 128.0) + (_1336.y * 0.00390625)) + (_1336.x * 1.52587890625e-05)) * 0.0078125;
                        float _1640;
                        if (_1338 < 128.0)
                        {
                            _1640 = 1.0 + _1357;
                        }
                        else
                        {
                            _1640 = (-1.0) - _1357;
                        }
                        float4 _1399 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.75, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1401 = _1399.w;
                        float _1405 = _1399.z;
                        float _1408 = (mod(_1401, 128.0) * 2.0) + floor(_1405 * 0.0078125);
                        float _1420 = ((mod(_1405, 128.0) + (_1399.y * 0.00390625)) + (_1399.x * 1.52587890625e-05)) * 0.0078125;
                        float _1641;
                        if (_1401 < 128.0)
                        {
                            _1641 = 1.0 + _1420;
                        }
                        else
                        {
                            _1641 = (-1.0) - _1420;
                        }
                        float2 _859 = _523.xy - _830;
                        _1642 = length((_859 * float2(_1250, (_1282 == 0.0) ? 0.0 : (_1639 * exp2(_1282 - 127.0)))) + (_859.yx * float2((_1345 == 0.0) ? 0.0 : (_1640 * exp2(_1345 - 127.0)), (_1408 == 0.0) ? 0.0 : (_1641 * exp2(_1408 - 127.0)))));
                    }
                    float _1643;
                    if (_767)
                    {
                        _1643 = 1.0 - abs(mod(_1642 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1643 = fast::clamp(_1642, 0.0, 1.0);
                    }
                    float4 _1456 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.3125, 0.0)), level(0.0));
                    float4 _1467 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_757 + float2(0.375, 0.0)), level(0.0));
                    float _1477 = (_1456.x * 0.996108949184417724609375) + (_1456.y * 0.00389105058275163173675537109375);
                    float _1486 = (_1456.z * 0.996108949184417724609375) + (_1456.w * 0.00389105058275163173675537109375);
                    float _1495 = (_1467.x * 0.996108949184417724609375) + (_1467.y * 0.00389105058275163173675537109375);
                    float _1504 = (_1467.z * 0.996108949184417724609375) + (_1467.w * 0.00389105058275163173675537109375);
                    float _1644;
                    if (_1486 <= _1477)
                    {
                        _1644 = step(_1486, _1643);
                    }
                    else
                    {
                        _1644 = fast::clamp((_1643 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    float4 _1647;
                    if (_1643 >= _1486)
                    {
                        float _1646;
                        if (_1495 <= _1486)
                        {
                            _1646 = step(_1495, _1643);
                        }
                        else
                        {
                            _1646 = fast::clamp((_1643 - _1486) / (_1495 - _1486), 0.0, 1.0);
                        }
                        _1647 = mix(_1024, _1035, float4(_1646));
                    }
                    else
                    {
                        _1647 = mix(_1013, _1024, float4(_1644));
                    }
                    float4 _1651;
                    if (_1643 >= _1495)
                    {
                        float _1650;
                        if (_1504 <= _1495)
                        {
                            _1650 = step(_1504, _1643);
                        }
                        else
                        {
                            _1650 = fast::clamp((_1643 - _1495) / (_1504 - _1495), 0.0, 1.0);
                        }
                        _1651 = mix(_1035, _1046, float4(_1650));
                    }
                    else
                    {
                        _1651 = _1647;
                    }
                    _1654 = _1651;
                }
                _1653 = _1654;
            }
            else
            {
                _1653 = _1013;
            }
            _1672 = float4(_1653.xyz * 1.0, fast::min(in.face_color.w, _1653.w));
        }
        else
        {
            _1672 = in.face_color;
        }
        float4 _1634 = _523;
        _1634.z = 0.0;
        _1692 = _1634;
        _1691 = _1672;
    }
    else
    {
        _1692 = _523;
        _1691 = in.face_color;
    }
    out.var_effect = _1692;
    out.var_face_color = _1691;
    out.var_outline_color = in.outline_color;
    bool _537 = in.layer_mask.z < 0.0;
    float2 _1693;
    if (_537)
    {
        _1693 = float2(in.layer_mask.y, -in.layer_mask.z);
    }
    else
    {
        _1693 = float2(0.0);
    }
    out.var_decoration = _1693;
    float _555 = step(1.5, in.layer_mask.x);
    float _562 = step(2.5, in.layer_mask.x);
    float3 _575 = select(in.layer_mask, float3(1.0 - _555, _555 * (1.0 - _562), _562), bool3(_537));
    out.var_layer_mask.x = _575.x;
    out.var_layer_mask.y = _575.y;
    out.var_layer_mask.z = _575.z;
    out.var_layer_mask.w = (out.var_layer_mask.x * out.var_layer_mask.y) * out.var_layer_mask.z;
    out.var_shadow_color = in.shadow_color;
    out.var_shadow_uses_face_coverage = step(1.25, in.sdf_params.w);
    out.gl_Position = (*spvDescriptorSet0.m_605).view_proj * float4(in.position.x, in.position.y, in.position.z, 1.0);
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

 	2óù–ïéÁğß#  2Œ¡ëğØ¬ÒæÓ    
¹a
a#pragma clang diagnostic ignored "-Wmissing-prototypes"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

// Implementation of the GLSL mod() function, which is slightly different than Metal fmod()
template<typename Tx, typename Ty>
inline Tx mod(Tx x, Ty y)
{
    return x - y * floor(x / y);
}

struct spvDescriptorSetBuffer0
{
    texture2d<float> font_effects [[id(0)]];
    sampler font_effectsSmplr [[id(1)]];
};

struct spvDescriptorSetBuffer1
{
    texture2d<float> texture_sampler [[id(0)]];
    sampler texture_samplerSmplr [[id(1)]];
};

struct main0_out
{
    float4 out_fragColor [[color(0)]];
};

struct main0_in
{
    float4 var_effect [[user(locn0)]];
    float2 var_texcoord0 [[user(locn1)]];
    float4 var_face_color [[user(locn2)]];
    float4 var_outline_color [[user(locn3)]];
    float4 var_shadow_color [[user(locn4)]];
    float4 var_layer_mask [[user(locn5)]];
    float var_shadow_uses_face_coverage [[user(locn6)]];
    float2 var_decoration [[user(locn7)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant spvDescriptorSetBuffer0& spvDescriptorSet0 [[buffer(0)]], constant spvDescriptorSetBuffer1& spvDescriptorSet1 [[buffer(1)]])
{
    main0_out out = {};
    float _634 = abs(in.var_effect.z);
    float4 _1682;
    if (_634 >= 0.5)
    {
        float4 _740 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, float2(0.0));
        float4 _943 = floor((_740 * 255.0) + float4(0.5));
        float _945 = _943.w;
        float _949 = _943.z;
        float _952 = (mod(_945, 128.0) * 2.0) + floor(_949 * 0.0078125);
        float _964 = ((mod(_949, 128.0) + (_943.y * 0.00390625)) + (_943.x * 1.52587890625e-05)) * 0.0078125;
        float _1645;
        if (_945 < 128.0)
        {
            _1645 = 1.0 + _964;
        }
        else
        {
            _1645 = (-1.0) - _964;
        }
        float2 _748 = float2(0.03125, (floor(_634 + 0.5) + 0.5) * ((_952 == 0.0) ? 0.0 : (_1645 * exp2(_952 - 127.0))));
        float4 _993 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, _748);
        float _755 = floor((_993.x * 255.0) + 0.5);
        bool _758 = _993.z > 0.0;
        float4 _1004 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.0625, 0.0)));
        float4 _1663;
        if (_755 > 0.5)
        {
            float4 _1015 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.125, 0.0)));
            float4 _1026 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.1875, 0.0)));
            float4 _1037 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.25, 0.0)));
            float4 _1664;
            if (_755 > 2.5)
            {
                float2 _1662;
                if (_758)
                {
                    _1662 = float2(1.0 - abs(mod(in.var_effect.x + in.var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(in.var_effect.y + in.var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1662 = in.var_effect.xy;
                }
                float2 _797 = fast::clamp(_1662, float2(0.0), float2(1.0));
                float4 _802 = float4(_797.x);
                _1664 = mix(mix(_1004, _1015, _802), mix(_1026, _1037, _802), float4(_797.y));
            }
            else
            {
                float4 _1062 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.4375, 0.0)));
                float4 _1075 = floor((_1062 * 255.0) + float4(0.5));
                float _1077 = _1075.w;
                float _1081 = _1075.z;
                float _1084 = (mod(_1077, 128.0) * 2.0) + floor(_1081 * 0.0078125);
                float _1096 = ((mod(_1081, 128.0) + (_1075.y * 0.00390625)) + (_1075.x * 1.52587890625e-05)) * 0.0078125;
                float _1646;
                if (_1077 < 128.0)
                {
                    _1646 = 1.0 + _1096;
                }
                else
                {
                    _1646 = (-1.0) - _1096;
                }
                float4 _1125 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.5, 0.0)));
                float4 _1138 = floor((_1125 * 255.0) + float4(0.5));
                float _1140 = _1138.w;
                float _1144 = _1138.z;
                float _1147 = (mod(_1140, 128.0) * 2.0) + floor(_1144 * 0.0078125);
                float _1159 = ((mod(_1144, 128.0) + (_1138.y * 0.00390625)) + (_1138.x * 1.52587890625e-05)) * 0.0078125;
                float _1647;
                if (_1140 < 128.0)
                {
                    _1647 = 1.0 + _1159;
                }
                else
                {
                    _1647 = (-1.0) - _1159;
                }
                float2 _821 = float2((_1084 == 0.0) ? 0.0 : (_1646 * exp2(_1084 - 127.0)), (_1147 == 0.0) ? 0.0 : (_1647 * exp2(_1147 - 127.0)));
                float4 _1188 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.5625, 0.0)));
                float4 _1201 = floor((_1188 * 255.0) + float4(0.5));
                float _1203 = _1201.w;
                float _1207 = _1201.z;
                float _1210 = (mod(_1203, 128.0) * 2.0) + floor(_1207 * 0.0078125);
                float _1222 = ((mod(_1207, 128.0) + (_1201.y * 0.00390625)) + (_1201.x * 1.52587890625e-05)) * 0.0078125;
                float _1648;
                if (_1203 < 128.0)
                {
                    _1648 = 1.0 + _1222;
                }
                else
                {
                    _1648 = (-1.0) - _1222;
                }
                float _1241 = (_1210 == 0.0) ? 0.0 : (_1648 * exp2(_1210 - 127.0));
                float _1652;
                if (_755 < 1.5)
                {
                    _1652 = dot(in.var_effect.xy, _821) + _1241;
                }
                else
                {
                    float4 _1251 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.625, 0.0)));
                    float4 _1264 = floor((_1251 * 255.0) + float4(0.5));
                    float _1266 = _1264.w;
                    float _1270 = _1264.z;
                    float _1273 = (mod(_1266, 128.0) * 2.0) + floor(_1270 * 0.0078125);
                    float _1285 = ((mod(_1270, 128.0) + (_1264.y * 0.00390625)) + (_1264.x * 1.52587890625e-05)) * 0.0078125;
                    float _1649;
                    if (_1266 < 128.0)
                    {
                        _1649 = 1.0 + _1285;
                    }
                    else
                    {
                        _1649 = (-1.0) - _1285;
                    }
                    float4 _1314 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.6875, 0.0)));
                    float4 _1327 = floor((_1314 * 255.0) + float4(0.5));
                    float _1329 = _1327.w;
                    float _1333 = _1327.z;
                    float _1336 = (mod(_1329, 128.0) * 2.0) + floor(_1333 * 0.0078125);
                    float _1348 = ((mod(_1333, 128.0) + (_1327.y * 0.00390625)) + (_1327.x * 1.52587890625e-05)) * 0.0078125;
                    float _1650;
                    if (_1329 < 128.0)
                    {
                        _1650 = 1.0 + _1348;
                    }
                    else
                    {
                        _1650 = (-1.0) - _1348;
                    }
                    float4 _1377 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.75, 0.0)));
                    float4 _1390 = floor((_1377 * 255.0) + float4(0.5));
                    float _1392 = _1390.w;
                    float _1396 = _1390.z;
                    float _1399 = (mod(_1392, 128.0) * 2.0) + floor(_1396 * 0.0078125);
                    float _1411 = ((mod(_1396, 128.0) + (_1390.y * 0.00390625)) + (_1390.x * 1.52587890625e-05)) * 0.0078125;
                    float _1651;
                    if (_1392 < 128.0)
                    {
                        _1651 = 1.0 + _1411;
                    }
                    else
                    {
                        _1651 = (-1.0) - _1411;
                    }
                    float2 _850 = in.var_effect.xy - _821;
                    _1652 = length((_850 * float2(_1241, (_1273 == 0.0) ? 0.0 : (_1649 * exp2(_1273 - 127.0)))) + (_850.yx * float2((_1336 == 0.0) ? 0.0 : (_1650 * exp2(_1336 - 127.0)), (_1399 == 0.0) ? 0.0 : (_1651 * exp2(_1399 - 127.0)))));
                }
                float _1653;
                if (_758)
                {
                    _1653 = 1.0 - abs(mod(_1652 + in.var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1653 = fast::clamp(_1652, 0.0, 1.0);
                }
                float4 _1447 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.3125, 0.0)));
                float4 _1458 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_748 + float2(0.375, 0.0)));
                float _1468 = (_1447.x * 0.996108949184417724609375) + (_1447.y * 0.00389105058275163173675537109375);
                float _1477 = (_1447.z * 0.996108949184417724609375) + (_1447.w * 0.00389105058275163173675537109375);
                float _1486 = (_1458.x * 0.996108949184417724609375) + (_1458.y * 0.00389105058275163173675537109375);
                float _1495 = (_1458.z * 0.996108949184417724609375) + (_1458.w * 0.00389105058275163173675537109375);
                float _1654;
                if (_1477 <= _1468)
                {
                    _1654 = step(_1477, _1653);
                }
                else
                {
                    _1654 = fast::clamp((_1653 - _1468) / (_1477 - _1468), 0.0, 1.0);
                }
                float4 _1657;
                if (_1653 >= _1477)
                {
                    float _1656;
                    if (_1486 <= _1477)
                    {
                        _1656 = step(_1486, _1653);
                    }
                    else
                    {
                        _1656 = fast::clamp((_1653 - _1477) / (_1486 - _1477), 0.0, 1.0);
                    }
                    _1657 = mix(_1015, _1026, float4(_1656));
                }
                else
                {
                    _1657 = mix(_1004, _1015, float4(_1654));
                }
                float4 _1661;
                if (_1653 >= _1486)
                {
                    float _1660;
                    if (_1495 <= _1486)
                    {
                        _1660 = step(_1495, _1653);
                    }
                    else
                    {
                        _1660 = fast::clamp((_1653 - _1486) / (_1495 - _1486), 0.0, 1.0);
                    }
                    _1661 = mix(_1026, _1037, float4(_1660));
                }
                else
                {
                    _1661 = _1657;
                }
                _1664 = _1661;
            }
            _1663 = _1664;
        }
        else
        {
            _1663 = _1004;
        }
        _1682 = float4(_1663.xyz * 1.0, fast::min(in.var_face_color.w, _1663.w));
    }
    else
    {
        _1682 = in.var_face_color;
    }
    float4 _533 = spvDescriptorSet1.texture_sampler.sample(spvDescriptorSet1.texture_samplerSmplr, in.var_texcoord0);
    float _539 = _533.x;
    float _540 = _1682.w * _539;
    float _556 = fast::min(in.var_outline_color.w * _533.y, 1.0 - (_540 * in.var_layer_mask.w));
    float _1683;
    if (in.var_decoration.y > 0.0)
    {
        _1683 = 1.0 - step(in.var_decoration.y, fract(in.var_decoration.x));
    }
    else
    {
        _1683 = 1.0;
    }
    out.out_fragColor = ((((float4(_1682.xyz, 1.0) * in.var_layer_mask.x) * _540) + ((float4(in.var_outline_color.xyz, 1.0) * in.var_layer_mask.y) * _556)) + ((float4(in.var_shadow_color.xyz, 1.0) * in.var_layer_mask.z) * fast::min(in.var_shadow_color.w * mix(_533.z, _539, in.var_shadow_uses_face_coverage), 1.0 - ((_540 + _556) * in.var_layer_mask.w)))) * _1683;
    return out;
}

	2Œ¡ëğØ¬ÒæÓ    2ë¦Åà·í  
²U
ğTDXBCÃ¦ñˆ,S¢öf¸¿ä½   p*     @   P   l  Ô  Ô  D  `  œ)  SFI0           ISG1                                                                                                                                                                                                                  TEXCOORD    OSG1`  
          H                            H                         H                         H                         H                          H                          H                          H                          H                         Q                      TEXCOORD SV_Position    PSV0ø  4                      ÿÿÿÿ   
                š                                                                              TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD main  	                                          D    
      B          D          D    %      D    .      D    7      C    @      D    I        D   R      B   [      D   d      D   m      D   v      D         a   ˆ      B   ‘      q           D     ğ   ğ   ğ                                       @   €                          @     ğ      ğ            STATh	  `  Z  DXIL      P	  BCÀŞ!  Q  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   W   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ah:j¸ü	{Éç6ªX‰É/nÃ0…¨‡ «1asA1¢ ¶€ab˜©ÆÂaæÁh¡ğêAÊAHì¡ÆŞAøÀØáÂØ èÀÀÀô@Ú!àa~òÊÄLb0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~€ï#0	¼³Gš s¨É¯¤ŸjÂ‰	"7ISD	“ÏÌ³;‚Ê! rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C          †<        y         ò(@        0äy€        `È       Àg        €!À        C€        †<        d '   2˜LŒ	&GÆC"J` Š $
0 Ê Ê£
¢0ŠÙ (J¦xŠƒŠ’(„"(ƒ p€Æ "g Èœ s,1 0 AñAÄA   D@@ A!	!  @AğAÔ@ÿ ñAÄP|    y  è   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLe‚@,„Ø »¹	Ál„˜ „1{s£û*33+£›› Íp6D³!!”… †p6ÏÈ€‹İÜW[šÙ›\ÛÜx6 D$Ã0j‚`eÀêËìÍî«ÌÌ¬lŒnîk.¬­LnBXA°!À6Pe„1:_605_view_projÚ0tİ0A ¢	!m@ñ>šÂbƒ	‚ l 6D”Á†À6œÁáÌ`C$ÚÂÒÜˆPa==IM
n‚Ptb‚Px„6,´¼p@¸Al†	Bñm¾oÃ2°A¸Á¸Á@ƒÔÁ†€™ ÓáÃƒÃmàwà0n‚oÃò±A¸Á¸Á ŸäÁ† Û°tlĞnĞn0ÀAçy0A ¨ÁLˆjƒğ…Â†åØ Ü Ü`€ƒ?pQØ „6,´‚¥€¸AlÀ`ÃlĞnp
n0À¸Al@äÀô€ü`L6,´¼p@¸AlX6h7˜:è`pƒ:Ø°0lĞnpt0Àãy°aùØ Ü`è`€ƒÏò`ÃÒ±A¸AĞÁ äÁ†åØ Ü è`€ƒ?pƒ<˜ a°Aø†Âmà¤@,t0`ƒ6pƒS ƒ7¨ƒA(lXBÚÀhXJ!¸LY}A½Í¥Ñ¥½¹mX[hƒRx8à Ü 6(ª°
¬Ğ
®ğ
²0µp†TÀ`CAk@DL.Ìm­ln‚@X4ÌØŞÂèæ&ÄÅ"Ímnn‚@`4æÒÎ¾ØÈ&DFc.íìkn‚@hDèÊğ¾ÜŞäÚ&Ä¶Ù^è_øpqr(s¨ÂÆf×æ’FVæF7%ªá¹Ø•ÉÍ¥½¹M	ˆ&dx.valverS‚¢ËZY™\ÓYÛ” )C†ç"W6÷V'7V67%È*‘á¹ĞåÁ•¹¹½Ñ…Ñ¥½¹ÍMÄàêá¹Ø¥•İ%‘MÑ…Ñ•M	Ò K™\Ô[šİÜ” ºá¹Œ½Õ¹Ñ•ÉÍM	Ì  y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q   '   V —ï<~€4@„ùÅmÛÁ6\¾óøB@•0”„˜_Ü¶%HÃå;/D0!ĞaÎpùÎãÎdûÅm[À4\¾óø‹bóP“_Ü¶TÃå;/Ì³%Q‹_Ü¶	TÃå;/MND ÔôP“_Ü¶!HÃå;?Ñ„ æ·mÏpùÎãSa~qÛ@0 Ò        HASH       V¡¿Cf¤’C:k7üeÖ²DXIL4  `    DXIL        BCÀŞ!  „  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   X   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL¤Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ah:j¸ü	{Éç6ªX‰É/nÃ0…¨‡ «1asA1¢ ¶€ab˜©ÆÂaæÁh¡ğêAÊAHì¡ÆŞAøÀØáÂØ èÀÀÀô@Ú!àa~òÊÄLb0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~€ï#0	¼³Gš s¨É¯¤ŸjÂ‰	"7ISD	“ÏÌ³;‚Ê!¦    rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C           †<        y         ò(@        0äy€        `È       Àg        €!À        C€        †<        d #   2˜LŒ	&GÆC"J` $Š¡
0 Ê¡<
¡
‚Š’(„"(ƒ p€È 2g èKÀ @A| AñAÄ   Á $@AÁ AAAA  P A|@5Á? B|ñÄ  y  ¡   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLe‚@,„˜ Ìa0(ØÍMˆfÃ€$Ä!8ÂÙ Æ†„X‚ÂÙ<2è&Ä³!"†	ØL3ğ6 DÅÄ@ kÔ5A8ƒoCM€D[Xšª"¬¡§')¢	BaMŠkC@L
l‚@@"Ú ˆÁlXˆÎûÀàÂ€øÈ`C0LŠlƒ b°a:ï3ƒo8ƒáCƒA3A ¤‚¬Á†¥é¼O¾!š6b°aƒÎûÜàÂ@>6˜ Ó† 6,pĞy_|CÀÁÇ‚ÚÌÁ¨6bP–9è¼¾!æà³ƒA2A(´KÒy|C$lÆ`Ã2÷íÁ7„Á|l°)ƒ4hƒ7ƒ;Ğ>Ø°÷Áa@|l°a:ï3ƒ3Î`øĞ`ÃÒtŞ§g0„Aó±Á†E:ïsƒ3Â@>6Ø°ÀAç}qpCÀÁÇ–9è¼Î`ƒ9øØ`‚Pl16,Iç}xp)gP
–1è¼oÎ`8ƒäCƒAlXê ó>T8ƒ†<(.SV_PositionC¼< ƒ0Â`>6Ø øÁ€B(ˆÂ(˜Â)¤Â*lú€€ÅÆµTac³ksI#+s£›UÈğ\ìÊäæÒŞÜ¦D2<»06»2¹)Q‡Ïe-Œ¬L®é¬ŒmJ”!Ãs‘+›{«“+››\uÈğ\ìÒÊî’È¦èÂèÊ¦Y2<—27:¹<¨·47º¹)A+ y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q   '   V —ï<~€4@„ùÅmÛÁ6\¾óøB@•0”„˜_Ü¶%HÃå;/D0!ĞaÎpùÎãÎdûÅm[À4\¾óø‹bóP“_Ü¶TÃå;/Ì³%Q‹_Ü¶	TÃå;/MND ÔôP“_Ü¶!HÃå;?Ñ„ æ·mÏpùÎãSa~qÛ@0 Ò    a   {  ],   8   ¤ Q0ÅVreWF…T*ÅU|3 eCÃÁ‚şıü'èßİ‚ c ‚ü7F ‚ {c ‚¼7F ‚ (~c ‚æ7F ‚ ˜~c ‚ï7F ‚ c Âñ7F ‚ ,c Âó7F ‚ Lc ‚ë7F ‚ Ø~c ‚ (Œ€ êß‚üc ‚ø6F ‚ ˆwc ‚ø/Œ€ ‚`0F ‚ ‡Á‚ è€ âßÀ‚şc ‚ğ7    #	 ‚`°‰Ğ(€ÂŒ$ ‚Á6
i ¡
l0b  )¨ˆÂ(´ÁˆA€ ­°}0
w@#	 ‚``¸ø)ĞAŒ$ ‚ñ
}ğ¥pf0b  ,ø(˜ÂœÁˆA€ ±ğ¥p
{€#	 ‚``È(˜*àAŒ$ ‚1¡p
©°j0b  -ˆB(¨Â¬ÁˆA€ µ0
£°
À#	 ‚``Ø)+ğAŒ$ ‚q¥P
­ğn0b  .˜‚)¸Â¼ÁˆA€ ¹p
ªğ
£ #	 ‚``è*¬,€BŒ$ ‚±©À
±0
r0b  /¨B+ÈÂ(ÌÁˆA€ ½°
°0§@#	 ‚``ø+Ä-BŒ$ ‚ñ­ µp
v0b  8¸Â,ØÂ)ÜÁˆA€ áğ
¸p«€#	 ‚``ˆ,ä. BŒ$ ‚1±¹Ğ
z0b  9È‚.è‚*ìÁˆA€ å0»°­ÀÃWG|³Œ ‚R»€G`À|³œŒ< ‚Ác¡ğy` c0¿ğ  £	0š £	ƒ0š@Fœ|Œ@ù‘ò1Bäc„ÀÇˆ5€l #Ú ># ‚` Ğ+# ‚` ÔC+# ‚` Øƒ+# ‚` ÜÃ+Ø|F Á@É‡X,ÈùÄÇ>{ Ÿ A0PüÁø˜ğò1fäcN)ÈÇš >ğ± ˆ¤ ŸáÈˆÏ„R€©ÂŸé!ÌJ># ‚` °9œ|†#S>ƒf># ‚` À;vò™nX…€°ÀÏˆÁ€ <3á¬°
çÀ,°K´C+Œ&Àh‚ ˜ ò±@à3b`  JNÄC0AÌ‚ğ< ‚Á£õ0²ĞÈ-ÜÂLÌ=ĞÂhB Œ&ÁhÂ Œ&ÃpÄ¡Â7Ë0lÁˆÁ€ <`±¹€òàôB/äDNèƒ.Œ&Àh‚Œ&Âh1Œ< ‚ÁS á½`“8ˆƒOøÄ?üÂhB Œ&ÁhÂ Œ&ÃˆÁ€ <jQã ú€Ã9ŒÅX9Œ&Àh‚Œ&Âh1G\%!|³ÄÌ2Æeã`ğ±€ä3b`  Ê\¬D`=ÈÇ{€B|F Á@¹‹¶¬‚øØ:´|, ùŒ ‚²3XÀò1ÂàcŸ A0Pş¢.ë‡ >³Æ@Å ìATDÁÄˆÁ€ D¡?Œ ‚A$b!ôÃˆÁ€ D£!‚HŒ ‚ADc!Œ„m`ÛÀ >¶A|lƒø˜AÈÇB>†ò±„h #Ğ >F |Œ@øXÜA|,î >w‹ƒ;ˆI„|l"äc!«ùñğ1âàcÄÀÇˆ?€AD|"âcƒˆøÑÉÇO>F|ò1äc#øÁÀÇ>³ÛˆÁ€ <êQc!ygqã1¤A£	0š £	ƒ0š@F¬…|Œ`ùÑò1Â-äc„[ÀÇˆ·€p#â># ‚` àl# ‚` äGl# ‚` è‡l# ‚` ìÇlè…|F Á@éÚ,èùÄÇĞ!Ÿ A0PDD7ø˜0ò1æ4äcNjÈÇš >ğ± ˆ¨!ŸáH5ˆÏ„Ô€¹ÆŸé!F Áàq‘ô8Óà~XÕ8‘AÔM€Ñ!M„Ñb0â5äclÈÇˆØ²!#d>FÌ|Œ øQğ10 …Gèƒ10 ¥Gêƒ10 ÅGìƒ10 åGîƒ°À7ä3b`  J˜äG`AxÈÇˆ >‡|ìùŒ ‚b&şØÀÇ„ó1ë!sÚC>Öğ±`€E|,`ùG@îA|&´|L>†øL7Á0ì|øŸ A0Pê$FĞ@>ÓğÃQ|ŸIıŸ A0PôÄFKùL7ÔG@Œ< ‚ÁÃ'7Rô‘"j‘ùQ'ub#ö1š £	B0š0£	Ä`DÈÇÿÿ!#@D>F€|Œø!"ğ1bDà3b`  Šªˆ	1b`  ÊªŒ	1b`  
«	1b`  J«”	a‹ÈgÄÀ @”W9“À‚‘A|,ùØ#ò10 …VØ$°!€	5"crD>æìˆ|¬	àcÁ ŠøX #ò€x„øLØø˜ñ™n‚a8‚Ñ‘à³ÆLà3b`  Ê¸üI`D Ÿé	ˆáˆÖĞâ›e@’`Ä @&rAÙ8XøÌ(# ‚`ğ Ë¨„	˜Ğ‰m”I™„K¸ˆŠ˜Œ&Àh‚Œ&Âh1‘&ò1BMäcÄšÈÇ6‘l#Ú>F¸	|ŒxøŒ ‚b/®BŒ ‚r/¯BŒ ‚‚/°BŒ ‚’/±BX€'ò10 e_f%°`OäcDüD>vô‰|F Á@\	làcB¨ÈÇ˜R‘9§"køX0ÀÇ‚">˜Š|†# T!>N>Æ*C|¦„`1x ƒ‡eÎ¥THåVô#UR¥dJÆ\Le4! F„`4aFˆÁˆV‘®"#^E>FÀŠ|Œ€ø+ğ1BVàcÄ¬ÀgÄÀ @‘bÄÀ @”™bÄÀ @¡bÄÀ @”©Â^‘Ïˆ€ (?s/¿"#‚øX .ò±#\ä3b`  
ÙğK`C ÊE>Æ¤‹|ÌYùXÀÇ‚>ñ±@]ä3±ñ™°.ğ1xâ3İ ÃˆÁ€ <p³2é‚.úâ#íÒ.i“6*£.£	0š £	ƒ0š@FÄ‹|Œù1/ò1‚^äc½ÀÇˆzö#î># ‚` øÍ# ‚` üÍÍ# ‚` €Î# ‚` „NÎ€Œ|F Á@	,ùÄÇ“‘%#Ÿ A0PPlø˜2ò1¦eäcÎËÈÇš >ğ± ˆ.#ŸáfˆÏ„—ÑÌŸé!Le|">¦2:Ÿá[€™à³[àøŒ ‚’;uXà
ò™n ™€°{8äcÂ!Ÿáˆ<¸™à3=øŒ ‚>|Xò™nØ™€Ğx&ølCøŒ ‚R>¡˜ÈgºlÂI>&Pò1Á	|Läc‚ øŒ ‚ò>±Ì(Œ B2Ë°0·bÁØÀÇ¶‘Ïˆ€ (ó³:t##ì>ñ10 å~Ú'°º	â3KĞŒ ‚At?·“ÈÍˆÁ€ Døs;ÁİÌ4ƒ±ÌˆÁ€ <ûc;t37¤“.xƒ7ôC?µS7£	0š £	ƒ0š@# ‚`ğ€ĞîäŞ »ôMßäOşèŞŒ&Àh‚Œ&Âh1XÒ;ò±¤wäcB SÀG>¦€|LàcÊøÈÇ”ñ‘	|l1ùØb>ò1!€ÏpÄ¡(ß,ÃãÃB|Ó­;Á,dZ[œø˜ĞgÄà @"²Ÿ vF Á º!û	lg– ¨Gx†#À b¾Y†*
†#œHùf&)ƒ‡ø¦ngw‚YÊÈ€ŠIU|Lè3bp  P°;# ‚`…à3K@TŒ$Læ/#ó—‘‰ùËÈÄÇüedâc!3ùØAÈÇB>F¬|ŒXø±2ğ1beà3K`ÙËÔL|ìej&>ö25{™š‰m„|Œ#äc!óùÑ3ğ1¢gàcDÏÀÇˆÏ,5P1€…TPH5P1€…TPH5a
sÀ|³ÛGÄ(ß,C†Ã¨ Ä7İĞ?!Ìh¦
w«<ˆ	}F Á 2%3
BhÄà @¢S2£À„f	´ŠÁ„Ì~†lâc?C6ñ±Ÿ!›øØÏM|¬ äc!;ùBÈÇ¶l#Ø>F°|f	¶’¼D£ËŞ„’¼D£ËŞ„’¼D£ËŞ„’¼D£ËŞ„ƒ A0ˆr	ú'˜%à: eÁ èD0 ”Mƒ` cÁ P6‚A ÙD0:3 969‚áÒ!â34Š¡øL7Ì	ÓBÃ6”GÄ7İğCcGàßtC•Q`f4ÄÇÎHˆ…|¦†Z¦„b¦Œj,äcÁ Ÿáˆ²#â›nX£7
F ÁÀz'YJ£uM€Ñ!M„Ñb18 ‹nÉâi4! F„`4aFˆaÄà @¬|â¥9’§Ñ„ M‚Ñ„AM †ƒ A0°ü)œğ¨F`4AFa4l2#ùŒ  ‚6RãdFO0b€  I‘“-tÌR#ùŒ  ‚vRç¤FR0b€  J¡“9
t,s#ùŒ  ‚¶RëäFU0b€  K±“EtŒ“#ùŒ  ‚öRï$GX0b€  LÁ“QtF Á Á)“z©—)V1H §Lê¥^êŸViÄ @œ2©—z©ºƒƒ A0@pÊ¤^ê¥@*•F Á Á)“‚©—)<1H §L
¦^êŸîhÄ @œ2)–z©‘Úƒƒ A0@pÊ¤Xê¥şIF Á Á)“b©—
©<1H §LŠ¥^
¤ğ`Ä @œ2)•z©‘¥ƒ A0@pÊ¤Tê¥şéF Á Á)“R©—
)?1H §LJ¥^
¤úhÄ @œ2©“z©‘"¥ƒ A0@pÊ¤Nê¥şi”F Á Á)“:©—
)Q1H §Lê¤^
¤BiÄ @œ2)“z©‘Zƒƒ A0@pÊ¤Lê¥şIF Á Á)“2©—
©41H §LÊ¤^
¤Î`Ä @œ2©–z©‘*ƒƒ A0@pÊ¤Rê¥FŠF Á Á)“J©—ú§91H §Lª¤^j¤`iÄ @œ2)—z©‘jF Á Á)“r©—ú§dÄ @œ2)—z©*F Á Á)“r©—©        RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ 
*óù–ïéÁğß#   *§¤£ÍÒã¾¯s   *Œ¡ëğØ¬ÒæÓ   (0
¨G
ÈFDXBC@'
 ¢<•A*¾ˆÓ   H#     @   P   l  ¨  Ì  ¨  Ä  t"  SFI0           ISG1                                                                                                                                                                                                                  TEXCOORD    OSG14             (       @                 SV_Target   PSV0  4                       ÿÿÿÿ                    I                                                                                           P    TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD main                                          D   
      B         D         D   %      D   .      D   7      a   @      B            D                                                                                          STATÔ  `   õ  DXIL      ¼  BCÀŞ!  ì  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   I   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL€Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ahš#ŠáATd#ÃLm0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~ zĞé óğôğP( fƒq`‡p˜‡ypZ(| ‡z‡rRà{(‡q ‡w>0vx‡p 6 :ğ0ğ$dm7ISD	“ÏÌ³;‚ºä  rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C          †<        y         ò(@        0äy€        `È       Àg        €!À        Y       2˜LŒ	&GÆC"J` Š $Ê <
¡Ê¡0ÊŞ  J†Š’(‚B(!n€¼ úÆâ4âyçy ˆ'ˆ'ˆçyçy   y  ´   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLd‚@$„Ø ¸¹	¡l„˜ p³77º¯23³²1º¹	±Lfƒ@4BYb`‡]]\Ù×\X[™Ü†dP aÂÙ <ÑÁëX}™½¹Ñ}•™™•ÑÍ}Í…µÁ±•Ém@ˆ‰"ˆ ˆ}Ñ•áÑÕÉ•}Í…µÁ±•É}Í…µÁ±•Ém@†É† 6Õµ  › À`Ã@lÛ†€Û0Z7Aø¼ÁG¢-,ÍUÖĞÓ“Ñ¡°&Åµ! &6A(²	ÑLgƒ€i°a!Ä`È Ì`8‚Ô`C0lĞ 6,ƒŒ°f0Al˜#c@o`Ã0d 4Ø° ŒÄg€d âÙÌÁ†eÄ`È€Ì`8ƒ9 5˜ Ğ†À6,v c@w`ÃØ¨Á† ™ Ú†"c@y`ƒf°"ÚôÁ†¥Ä`ÈÀÌ`0„Ú`²n rPxÀÀdÊê‹*Lî¬Œn‚Pl"Æ@Ê€†3 È@6£°a R 6Z”B“sC+›› 3¶·0º¹	1±Hs›£›› ¹´³/6²	QÑ˜K;ûš£#BW†÷åö&×¶9THUXVhWx…9€…4¨ÂÆf×æ’FVæF7%ªá¹Ø•ÉÍ¥½¹M	ˆ&dx.valverS‚¢ËZY™\ÓYÛ” )C†ç"W6÷V'7V67%À*‘á¹ĞåÁ•¹¹½Ñ…Ñ¥½¹ÍM	º:dx.viewIdStateS‚¯K™\Ô[šİÜ” ºá¹Œ½Õ¹Ñ•ÉÍM	` y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q      V —ï<~€4@„ùÅmÛ4\¾óøBD Í°fà—ï<şàL¶_Ü¶LÃå;¿8À 65ùÅm4\¾óøÀ<á·mÕpùÎãK“(5=Ôä·mÏpùÎãSa~qÛ@0 Ò      HASH       Ô18¶ÿ%,,
IÇz*DXIL¨  `   ª  DXIL        BCÀŞ!  ¡  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   J   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL„Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ahš#ŠáATd#ÃLm0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~ zĞé óğôğP( fƒq`‡p˜‡ypZ(| ‡z‡rRà{(‡q ‡w>0vx‡p 6 :ğ0ğ$dm7ISD	“ÏÌ³;‚ºä ¦    rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C           †<        y         ò(@        0äy€        `È       Àg        €!À        Y       2˜LŒ	&GÆC"J` $Š¡Ê <
¡ÊŠ’(‚B(!n€¼ úÆâ4âyçy ˆ'ˆ'ˆçyçy   y  x   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLd‚@$„˜ Êa0(ÀÍMˆeÃ€$ÄÃLfƒ@babhgC2,Ì0álh‚àeBbb €È 1Ã0Àa¢6 T„OÛ\ Ñ–æF„ªkèéIŠh‚PH„bÚ„‚š Õh&„³A1Ø°×yß D7‚aƒa°a6®+ƒoø†Î6Í†¥Ù¸¾šn6a°a	ƒëÔàÀ º1˜ Ï†€6,l°q]|°A7Ú¼Á†å6®ƒƒo ƒ7èÆ`CL
kƒÃ†%Ù¸N¾a†&D´!°ƒ‹l\wßğ%l@ÈàÒ`Ü ê ˜LY}Q…É•ÑMŠkÃBè·^7€ÑÁ†€6yĞÀ†"ÓüÀª°±Ùµ¹¤‘•¹ÑM	‚*dx.versionS¢	‹]›]™Ü”À¨C†ç2‡FV&×ôFVÆ6%HÊá¹È•Í½ÕÉ•ÍM	ª:dx.viewIdStateS‚«K™\Ô[šİÜ”À  y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q      V —ï<~€4@„ùÅmÛ4\¾óøBD Í°fà—ï<şàL¶_Ü¶LÃå;¿8À 65ùÅm4\¾óøÀ<á·mÕpùÎãK“(5=Ôä·mÏpùÎãSa~qÛ@0 Ò  a   ğ  ^,   5   T PQDKÁ[É•Q©RáÍ ”cÿ	ú÷7FğŸ wc ‚°7F ‚ È{c ‚â7F ‚ h~c ‚é7F ‚ (‚Á‚àû€ Ãß‚pü€ òß‚°ü€ Ïß‚0ı€ ®ß‚`û€ È¿á0F ‚ ˆoc ‚x7F ‚ ˆÿÂ‚ c ‚pŒ€ ‚Ş‚ ş Œ€ èßa0F ‚ 3     #	 ‚``õÄğAŒ$ ‚åe |Àj0b  Ö˜ø¬ÁˆA€ X pkà~À#	 ‚``œBÜÁÔÁŒ$ ‚
z€ 0d0b  F*ìÁ„Â”ÁˆA€ ªÀ{ 
x`#	 ‚``¬BğÁ(ØÁŒ$ ‚Á
~Ğ¤h0b  F+ü”‚¤ÁˆA€ ® 
 `
| #	 ‚``¼B(„Â)èÁŒ$ ‚¢ 
¨Ğl0b  F,ŒÂ(¤‚´ÁˆA€ ²@
¦ 
 à#	 ‚``ÌB)œÂ*øÁŒ$ ‚A¦€
¬
p0b  F-œB*´‚ÄÁˆA€ ¶€
«à
¤ #	 ‚``ÜB*°Â+ˆÂŒ$ ‚ªĞ
°P
t0b  F.¬‚+Ä‚ÔÁˆA€ ºÀ
³ ¨`#	 ‚``ìB+ĞÂ,˜ÂŒ$ ‚Á®@´ 
x0b  F/¼B-Ô*äÁˆA€ ¾ ¶`« #	 ‚``üB,ÜÂ-ÂŒ ‚â¶ G`À|³[Œ< ‚Áóàqc0` º ~ £	0š £	ƒ0š@Fœ|Œ@ù‘ò1Bäc„ÀÇˆ5€l #Ú ># ‚` ´ƒ*# ‚` ¸Ã*# ‚` ¼+# ‚` ÀC+Ø|F Á@‘‡W,ÈùÄÇ>{ Ÿ A0Pîø˜ğò1fäcN)ÈÇš >ğ± ˆ¤ ŸáÈˆÏ„R€©ÂŸé!ÌJ># ‚` ”„8œ|†#U>ƒf># ‚` ¤„:vò™np…€°ÀÏˆÁ€ <,Á«
ç´B+œÄI¬C+Œ&Àh‚ ˜ ò±@à3b`  ŠL¼C0AØ‚ğ< ‚Á3ó °Ğ-Ğ‚K¸„<ĞÂhB Œ&ÁhÂ Œ&ÃpÄ¡Â7Ë hÁˆÁ€ <9‘¸`òàè‚.ĞMàƒ.Œ&Àh‚Œ&Âh1Œ< ‚ÁãşĞ»`Ó/üBNäD?üÂhB Œ&ÁhÂ Œ&ÃˆÁ€ <c1â ú€‘9ø„Oˆ9Œ&Àh‚Œ&Âh1G\ş |³ƒÌ2Åe­ ğ±€ä3b`  
[¤D`=ÈÇ{€B|F Á@´¬‚øX-Ü|, ùŒ ‚B1XÀò1ÂàcŸ A0Pğ.ë‡ >³Å@Å  1TÃˆÁ€ DzáÂ?Œ ‚A´?!€ÄˆÁ€ D|á‚HŒ ‚AÔ?!Œ„m`ÛÀ >¶A|lƒø˜AÈÇB>†ò±„h #Ğ >F |Œ@øXÜA|,î >w‹ƒ;ˆI„|l"äc!«ùñğ1âàcÄÀÇˆ?€AD|"âcƒˆøÑÉÇO>F|ò1äc#øÁÀÇ>³ÚˆÁ€ <ã1bxdA¾á¢A£	0š £	ƒ0š@F¬…|Œ`ùÑò1Â-äc„[ÀÇˆ·€p#â># ‚` Ä‡k# ‚` ÈÇk# ‚` Ìl# ‚` ĞGlè…|F Á@±Ù,èùÄÇĞ!Ÿ A0Pö7ø˜0ò1æ4äcNjÈÇš >ğ± ˆ¨!ŸáH5ˆÏ„Ô€¹ÆŸé!F Áà9‘ó0ÒØ~@Ô1ÔM€Ñ!M„Ñb0â5äclÈÇˆØ²!#d>FÌ|Œ øQğ10 ¥Fäƒ10 ÅFæƒ10 åFèƒ10 Gêƒ°À7ä3b`  ŠÜG`AxÈÇˆ >‡|ìùŒ ‚ò#üØÀÇ„ó1ë!sÚC>Öğ±`€E|,`ùG@îA|&´|L>†øL7Á0ï|øŸ A0PÜäEĞ@>ÓóÃ}ŸIıŸ A0Pæ„FKùL7àG@Œ< ‚ÁS'5Bò"jaö'pB#ö1š £	B0š0£	Ä`DÈÇÿÿ!#@D>F€|Œø!"ğ1bDà3b`  Ê¨€	1b`  
©„	1b`  J©ˆ	1b`  Š©Œ	a‹ÈgÄÀ @T)“À‚‘A|,ùØ#ò10 ¥UÔ$°!€	5"crD>æìˆ|¬	àcÁ ŠøX #ò€x„øLØø˜ñ™n‚a8‚é‘à³ÆLà3b`  
¯ôI`D Ÿé†0	ˆáˆÖ€â›e8`Ä @¦^!)8XøÌ$# ‚`ğ„K¨€‰È‰mˆ‰˜ğ
¯€Š˜Œ&Àh‚Œ&Âh1‘&ò1BMäcÄšÈÇ6‘l#Ú>F¸	|ŒxøŒ ‚ò.¬BŒ ‚/­BŒ ‚/®BŒ ‚"/¯BX€'ò10 …^b%°`OäcDüD>vô‰|F Á@É[	làcB¨ÈÇ˜R‘9§"køX0ÀÇ‚">˜Š|†# T!>N>Æ*C|¦„`1x ƒ§dÊ…TD¥VôÃTLd@†\Le4! F„`4aFˆÁˆV‘®"#^E>FÀŠ|Œ€ø+ğ1BVàcÄ¬ÀgÄÀ @”™bÄÀ @š‰bÄÀ @”š‘bÄÀ @›™Â^‘Ïˆ€ (8S/¿"#‚øX .ò±#\ä3b`  JÏèK`C ÊE>Æ¤‹|ÌYùXÀÇ‚>ñ±@]ä3±ñ™°.ğ1xâ3İ ÃˆÁ€ <i“2èb.øâ#ê¢.dC6(£.£	0š £	ƒ0š@FÄ‹|Œù1/ò1‚^äc½ÀÇˆzö#î># ‚` ÜÍ# ‚` àMÍ# ‚` äÍ# ‚` èÍÍ€Œ|F Á@á›œ	,ùÄÇ“‘%#Ÿ A0PBÇgø˜2ò1¦eäcÎËÈÇš >ğ± ˆ.#ŸáfˆÏ„—ÑÌŸé!Œ^|">F/:Ÿá[˜™à³[àøŒ ‚";sXà
ò™n¸™€°{8äcÂ!Ÿáˆ<Ğ™à3=øŒ ‚’;zXò™nğ™€Ğ~&ølCøŒ ‚â;˜ÈgºalÂI>&Pò1Á	|Läc‚ øŒ ‚‚>­Ì$Œ2Ë ,·bAËÀÇ¶‘Ïˆ€ (ì“:t##ì>ñ10 ~Ğ'°º	â3KÀŒ ‚A?´“ÔÍˆÁ€ Dñ3;ÁİÌ0ƒ¡ËˆÁ€ <ôC;s7¢“.uS7ïó>³S7£	0š £	ƒ0š@# ‚`ğäOîàİ˜»èŞĞıàŞŒ&Àh‚Œ&Âh1X²;ò±dwäcB S|G>¦ø|LàcJøÈÇ”ğ‘	|l!ùØB>ò1!€ÏpÄ¡(ß,ƒÓÃB|Ó°;Á,ÁcZ[œø˜ĞgÄà @¢šŸ€vF Á ‚!ù	lg–à¨˜Fp†#À b¾Y

†#œHùf¤(ƒ‡ø¦tgw‚Y‚ÉÈ€ŠIU|Lè3bp  QõOà;# ‚`éÿà3K0TL$Hæ/#ó—‘‰ùËÈÄÇüedâc!3ùØAÈÇB>F¬|ŒXø±2ğ1beà3KPÙËÔL|ìej&>ö25{™š‰m„|Œ#äc!óùÑ3ğ1¢gàcDÏÀÇˆÏ,A5P1€Á„PL5P1€Á„PL5a
sÀ|³šGÄ(ß,vÃ¨ Ä7İ B!Ìd¦
w«<ˆ	}F Á ú£1
HhÄà @"P£À„f	²Š¹Ì~†lâc?C6ñ±Ÿ!›øØÏM|¬ äc!;ùBÈÇ¶l#Ø>F°|f	´’¼
$£ƒÊŞ‚’¼
$£ƒÊŞ‚’¼
$£ƒÊŞ‚’¼
$£ƒÊŞ‚ƒ A0ˆd‰ú'˜%Ø*EÁ ¨M` bP4€ŠÑD0 F ÁàÁ%<Â!
!Ê¡š¥Yº£M€Ñ!M
ùX0Cò±1
âcEÉgÄà @¢_
¥@à¡2¾Y®F Á@§Tò¡áˆÀ‡ˆoº!Ğ(˜%è*£Å`3å‡äcÁ$&ùØ0ÉÇ1’<$xH>6ğ|!àcÓÌH>fGA|,»âcAÉÇ‚>œ‘|F Á ª§[

ÜH>´‘|Lh#ùØĞFò1
‚|¬ŠàcA³$øX`ÀÇ&>ftò±Â“Ÿ|Œ ùŒ$ ‚‚RúR!uOÄˆA€  (¥O!Rô4Œ$ ‚‚RúR!eOÂˆA€  (¥O!Rî       RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ
*§¤£ÍÒã¾¯s   *ÂûÒ°ı˜âm *Œ¡ëğØ¬ÒæÓ   (0*ë¦Åà·í (0B …
0
vs_uniformsóù–ïéÁğß#  İ* 0 8 @HPX@hI
texture_samplerë¦Åà·í
  ‘*texture_sampler0ë¦Åà·í8@HPhD
font_effectsŒ¡ëğØ¬ÒæÓ
  7*font_effects0Œ¡ëğØ¬ÒæÓ8 @ HPh"A

var_effect´Û–ÚŠÚ¨Ö  ‚*
var_effect0´Û–ÚŠÚ¨Ö8 @ HPh"E
var_texcoord0ñÑñ¢ÖÀ˜ã  “*var_texcoord00ñÑñ¢ÖÀ˜ã8 @HPh"I
var_face_colorà»«ğº™«õ‚  ƒ*var_face_color0à»«ğº™«õ‚8 @HPh"M
var_outline_colorÒÿ‹Ï²Øå¨X  *var_outline_color0Òÿ‹Ï²Øå¨X8 @HPh"K
var_shadow_colorÖŞãşáıº°F  ¶*var_shadow_color0ÖŞãşáıº°F8 @HPh"I
var_layer_maskúÚ¤¸Ê¼ÚàÊ  Œ*var_layer_mask0úÚ¤¸Ê¼ÚàÊ8 @HPh"g
var_shadow_uses_face_coverageÊ—‹˜ÍÆ²Óİ  ²*var_shadow_uses_face_coverage0Ê—‹˜ÍÆ²Óİ8 @HPh"G
var_decorationõÙ¢ß´Í  í*var_decoration0õÙ¢ß´Í8 @HPh"=
positionÆ«ô©ˆ£Ä­â  ã*position0Æ«ô©ˆ£Ä­â8 @ HPh"?
	texcoord0ÙÕôÚÛœ¦ûÀ  *	texcoord00ÙÕôÚÛœ¦ûÀ8 @HPh"?

face_colorÏ›ÁÈäïµ  ‰*
face_color0Ï›ÁÈäïµ8 @HPh"E
outline_colorûîÊ×Í›²E  ‘*outline_color0ûîÊ×Í›²E8 @HPh"E
shadow_color«­ñŠ¥¨Ï¸ö  Ñ*shadow_color0«­ñŠ¥¨Ï¸ö8 @HPh"?

sdf_paramsşä™ÄÓÏÄ²b  Õ*
sdf_params0şä™ÄÓÏÄ²b8 @HPh"A

layer_mask³½Ã‡Øª®â•  •*
layer_mask0³½Ã‡Øª®â•8 @HPh"9
effect¡ã†Ó‚ÖÃÀ…  †*effect0¡ã†Ó‚ÖÃÀ…8 @HPh*G
out_fragColor„‚ù¡‡ñ»ªç  ë*out_fragColor0„‚ù¡‡ñ»ªç8 @ HPh*A

var_effect´Û–ÚŠÚ¨Ö  „*
var_effect0´Û–ÚŠÚ¨Ö8 @ HPh*E
var_texcoord0ñÑñ¢ÖÀ˜ã  ÿ*var_texcoord00ñÑñ¢ÖÀ˜ã8 @HPh*I
var_face_colorà»«ğº™«õ‚  ˆ*var_face_color0à»«ğº™«õ‚8 @HPh*M
var_outline_colorÒÿ‹Ï²Øå¨X  *var_outline_color0Òÿ‹Ï²Øå¨X8 @HPh*K
var_shadow_colorÖŞãşáıº°F  Ğ*var_shadow_color0ÖŞãşáıº°F8 @HPh*I
var_layer_maskúÚ¤¸Ê¼ÚàÊ  ¹*var_layer_mask0úÚ¤¸Ê¼ÚàÊ8 @HPh*g
var_shadow_uses_face_coverageÊ—‹˜ÍÆ²Óİ  Ó*var_shadow_uses_face_coverage0Ê—‹˜ÍÆ²Óİ8 @HPh*G
var_decorationõÙ¢ß´Í  š*var_decoration0õÙ¢ß´Í8 @HPh*S
var_is_single_layer¦€½ĞÁú¨€“  ì*var_is_single_layer0¦€½ĞÁú¨€“8 @HPh28
vs_uniformsóù–ïéÁğß#
	view_projúì‡×Ì¤ë	  ( øDXBCŒÖQbê —7€ã›ÅXc   ø      $   RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ"/builtins/fonts/font.vp*/builtins/fonts/font.fp