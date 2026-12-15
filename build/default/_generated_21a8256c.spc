
²^
«^#version 330

layout(std140) uniform vs_uniforms
{
    mat4 view_proj;
} _634;

uniform sampler2D font_effects;

out vec2 var_texcoord0;
layout(location = 1) in vec2 texcoord0;
out vec4 var_effect;
layout(location = 7) in vec4 effect;
layout(location = 3) in vec4 face_color;
out vec4 var_face_color;
out vec4 var_outline_color;
layout(location = 4) in vec4 outline_color;
out vec4 var_shadow_color;
layout(location = 5) in vec4 shadow_color;
out vec4 var_sdf_params;
layout(location = 2) in vec4 sdf_params;
layout(location = 6) in vec3 layer_mask;
out vec2 var_decoration;
out vec4 var_layer_mask;
layout(location = 0) in vec4 position;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1721;
    vec4 _1722;
    if (_523.z < 0.0)
    {
        float _671 = abs(_523.z);
        vec4 _1702;
        if (_671 >= 0.5)
        {
            vec4 _980 = floor((textureLod(font_effects, vec2(0.0), 0.0) * 255.0) + vec4(0.5));
            float _982 = _980.w;
            float _986 = _980.z;
            float _989 = (mod(_982, 128.0) * 2.0) + floor(_986 * 0.0078125);
            float _1001 = ((mod(_986, 128.0) + (_980.y * 0.00390625)) + (_980.x * 1.52587890625e-05)) * 0.0078125;
            float _1665;
            if (_982 < 128.0)
            {
                _1665 = 1.0 + _1001;
            }
            else
            {
                _1665 = (-1.0) - _1001;
            }
            vec2 _785 = vec2(0.03125, (floor(_671 + 0.5) + 0.5) * ((_989 == 0.0) ? 0.0 : (_1665 * exp2(_989 - 127.0))));
            vec4 _1030 = textureLod(font_effects, _785, 0.0);
            float _792 = floor((_1030.x * 255.0) + 0.5);
            bool _795 = _1030.z > 0.0;
            vec4 _1041 = textureLod(font_effects, _785 + vec2(0.0625, 0.0), 0.0);
            vec4 _1683;
            if (_792 > 0.5)
            {
                vec4 _1052 = textureLod(font_effects, _785 + vec2(0.125, 0.0), 0.0);
                vec4 _1063 = textureLod(font_effects, _785 + vec2(0.1875, 0.0), 0.0);
                vec4 _1074 = textureLod(font_effects, _785 + vec2(0.25, 0.0), 0.0);
                vec4 _1684;
                if (_792 > 2.5)
                {
                    vec2 _1682;
                    if (_795)
                    {
                        _1682 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1682 = _523.xy;
                    }
                    vec2 _834 = clamp(_1682, vec2(0.0), vec2(1.0));
                    vec4 _839 = vec4(_834.x);
                    _1684 = mix(mix(_1041, _1052, _839), mix(_1063, _1074, _839), vec4(_834.y));
                }
                else
                {
                    vec4 _1112 = floor((textureLod(font_effects, _785 + vec2(0.4375, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1114 = _1112.w;
                    float _1118 = _1112.z;
                    float _1121 = (mod(_1114, 128.0) * 2.0) + floor(_1118 * 0.0078125);
                    float _1133 = ((mod(_1118, 128.0) + (_1112.y * 0.00390625)) + (_1112.x * 1.52587890625e-05)) * 0.0078125;
                    float _1666;
                    if (_1114 < 128.0)
                    {
                        _1666 = 1.0 + _1133;
                    }
                    else
                    {
                        _1666 = (-1.0) - _1133;
                    }
                    vec4 _1175 = floor((textureLod(font_effects, _785 + vec2(0.5, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1177 = _1175.w;
                    float _1181 = _1175.z;
                    float _1184 = (mod(_1177, 128.0) * 2.0) + floor(_1181 * 0.0078125);
                    float _1196 = ((mod(_1181, 128.0) + (_1175.y * 0.00390625)) + (_1175.x * 1.52587890625e-05)) * 0.0078125;
                    float _1667;
                    if (_1177 < 128.0)
                    {
                        _1667 = 1.0 + _1196;
                    }
                    else
                    {
                        _1667 = (-1.0) - _1196;
                    }
                    vec2 _858 = vec2((_1121 == 0.0) ? 0.0 : (_1666 * exp2(_1121 - 127.0)), (_1184 == 0.0) ? 0.0 : (_1667 * exp2(_1184 - 127.0)));
                    vec4 _1238 = floor((textureLod(font_effects, _785 + vec2(0.5625, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1240 = _1238.w;
                    float _1244 = _1238.z;
                    float _1247 = (mod(_1240, 128.0) * 2.0) + floor(_1244 * 0.0078125);
                    float _1259 = ((mod(_1244, 128.0) + (_1238.y * 0.00390625)) + (_1238.x * 1.52587890625e-05)) * 0.0078125;
                    float _1668;
                    if (_1240 < 128.0)
                    {
                        _1668 = 1.0 + _1259;
                    }
                    else
                    {
                        _1668 = (-1.0) - _1259;
                    }
                    float _1278 = (_1247 == 0.0) ? 0.0 : (_1668 * exp2(_1247 - 127.0));
                    float _1672;
                    if (_792 < 1.5)
                    {
                        _1672 = dot(_523.xy, _858) + _1278;
                    }
                    else
                    {
                        vec4 _1301 = floor((textureLod(font_effects, _785 + vec2(0.625, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1303 = _1301.w;
                        float _1307 = _1301.z;
                        float _1310 = (mod(_1303, 128.0) * 2.0) + floor(_1307 * 0.0078125);
                        float _1322 = ((mod(_1307, 128.0) + (_1301.y * 0.00390625)) + (_1301.x * 1.52587890625e-05)) * 0.0078125;
                        float _1669;
                        if (_1303 < 128.0)
                        {
                            _1669 = 1.0 + _1322;
                        }
                        else
                        {
                            _1669 = (-1.0) - _1322;
                        }
                        vec4 _1364 = floor((textureLod(font_effects, _785 + vec2(0.6875, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1366 = _1364.w;
                        float _1370 = _1364.z;
                        float _1373 = (mod(_1366, 128.0) * 2.0) + floor(_1370 * 0.0078125);
                        float _1385 = ((mod(_1370, 128.0) + (_1364.y * 0.00390625)) + (_1364.x * 1.52587890625e-05)) * 0.0078125;
                        float _1670;
                        if (_1366 < 128.0)
                        {
                            _1670 = 1.0 + _1385;
                        }
                        else
                        {
                            _1670 = (-1.0) - _1385;
                        }
                        vec4 _1427 = floor((textureLod(font_effects, _785 + vec2(0.75, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1429 = _1427.w;
                        float _1433 = _1427.z;
                        float _1436 = (mod(_1429, 128.0) * 2.0) + floor(_1433 * 0.0078125);
                        float _1448 = ((mod(_1433, 128.0) + (_1427.y * 0.00390625)) + (_1427.x * 1.52587890625e-05)) * 0.0078125;
                        float _1671;
                        if (_1429 < 128.0)
                        {
                            _1671 = 1.0 + _1448;
                        }
                        else
                        {
                            _1671 = (-1.0) - _1448;
                        }
                        vec2 _887 = _523.xy - _858;
                        _1672 = length((_887 * vec2(_1278, (_1310 == 0.0) ? 0.0 : (_1669 * exp2(_1310 - 127.0)))) + (_887.yx * vec2((_1373 == 0.0) ? 0.0 : (_1670 * exp2(_1373 - 127.0)), (_1436 == 0.0) ? 0.0 : (_1671 * exp2(_1436 - 127.0)))));
                    }
                    float _1673;
                    if (_795)
                    {
                        _1673 = 1.0 - abs(mod(_1672 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1673 = clamp(_1672, 0.0, 1.0);
                    }
                    vec4 _1484 = textureLod(font_effects, _785 + vec2(0.3125, 0.0), 0.0);
                    vec4 _1495 = textureLod(font_effects, _785 + vec2(0.375, 0.0), 0.0);
                    float _1505 = (_1484.x * 0.996108949184417724609375) + (_1484.y * 0.00389105058275163173675537109375);
                    float _1514 = (_1484.z * 0.996108949184417724609375) + (_1484.w * 0.00389105058275163173675537109375);
                    float _1523 = (_1495.x * 0.996108949184417724609375) + (_1495.y * 0.00389105058275163173675537109375);
                    float _1532 = (_1495.z * 0.996108949184417724609375) + (_1495.w * 0.00389105058275163173675537109375);
                    float _1674;
                    if (_1514 <= _1505)
                    {
                        _1674 = step(_1514, _1673);
                    }
                    else
                    {
                        _1674 = clamp((_1673 - _1505) / (_1514 - _1505), 0.0, 1.0);
                    }
                    vec4 _1677;
                    if (_1673 >= _1514)
                    {
                        float _1676;
                        if (_1523 <= _1514)
                        {
                            _1676 = step(_1523, _1673);
                        }
                        else
                        {
                            _1676 = clamp((_1673 - _1514) / (_1523 - _1514), 0.0, 1.0);
                        }
                        _1677 = mix(_1052, _1063, vec4(_1676));
                    }
                    else
                    {
                        _1677 = mix(_1041, _1052, vec4(_1674));
                    }
                    vec4 _1681;
                    if (_1673 >= _1523)
                    {
                        float _1680;
                        if (_1532 <= _1523)
                        {
                            _1680 = step(_1532, _1673);
                        }
                        else
                        {
                            _1680 = clamp((_1673 - _1523) / (_1532 - _1523), 0.0, 1.0);
                        }
                        _1681 = mix(_1063, _1074, vec4(_1680));
                    }
                    else
                    {
                        _1681 = _1677;
                    }
                    _1684 = _1681;
                }
                _1683 = _1684;
            }
            else
            {
                _1683 = _1041;
            }
            _1702 = vec4(_1683.xyz * 1.0, min(face_color.w, _1683.w));
        }
        else
        {
            _1702 = face_color;
        }
        vec4 _1662 = _523;
        _1662.z = 0.0;
        _1722 = _1662;
        _1721 = _1702;
    }
    else
    {
        _1722 = _523;
        _1721 = face_color;
    }
    var_effect = _1722;
    var_face_color = vec4(_1721.xyz * _1721.w, _1721.w);
    var_outline_color = vec4(outline_color.xyz * outline_color.w, outline_color.w);
    var_shadow_color = vec4(shadow_color.xyz * shadow_color.w, shadow_color.w);
    var_sdf_params = sdf_params;
    bool _575 = layer_mask.z < 0.0;
    vec2 _1723;
    if (_575)
    {
        _1723 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1723 = vec2(0.0);
    }
    var_decoration = _1723;
    float _593 = step(1.5, layer_mask.x);
    float _600 = step(2.5, layer_mask.x);
    vec3 _606 = vec3(1.0 - _593, _593 * (1.0 - _600), _600);
    bvec3 _612 = bvec3(_575);
    vec3 _613 = vec3(_612.x ? _606.x : layer_mask.x, _612.y ? _606.y : layer_mask.y, _612.z ? _606.z : layer_mask.z);
    var_layer_mask.x = _613.x;
    var_layer_mask.y = _613.y;
    var_layer_mask.z = _613.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    gl_Position = _634.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
†T
ÿS#version 330

uniform sampler2D font_effects;
uniform sampler2D texture_sampler;

in vec2 var_decoration;
in vec4 var_effect;
in vec4 var_face_color;
in vec2 var_texcoord0;
in vec4 var_sdf_params;
in vec4 var_layer_mask;
layout(location = 0) out vec4 out_fragColor;
in vec4 var_outline_color;
in vec4 var_shadow_color;

void main()
{
    float _649 = abs(var_effect.z);
    vec4 _1694;
    if (_649 >= 0.5)
    {
        vec4 _755 = texture(font_effects, vec2(0.0));
        vec4 _958 = floor((_755 * 255.0) + vec4(0.5));
        float _960 = _958.w;
        float _964 = _958.z;
        float _967 = (mod(_960, 128.0) * 2.0) + floor(_964 * 0.0078125);
        float _979 = ((mod(_964, 128.0) + (_958.y * 0.00390625)) + (_958.x * 1.52587890625e-05)) * 0.0078125;
        float _1657;
        if (_960 < 128.0)
        {
            _1657 = 1.0 + _979;
        }
        else
        {
            _1657 = (-1.0) - _979;
        }
        vec2 _763 = vec2(0.03125, (floor(_649 + 0.5) + 0.5) * ((_967 == 0.0) ? 0.0 : (_1657 * exp2(_967 - 127.0))));
        vec4 _1008 = texture(font_effects, _763);
        float _770 = floor((_1008.x * 255.0) + 0.5);
        bool _773 = _1008.z > 0.0;
        vec4 _1019 = texture(font_effects, _763 + vec2(0.0625, 0.0));
        vec4 _1675;
        if (_770 > 0.5)
        {
            vec4 _1030 = texture(font_effects, _763 + vec2(0.125, 0.0));
            vec4 _1041 = texture(font_effects, _763 + vec2(0.1875, 0.0));
            vec4 _1052 = texture(font_effects, _763 + vec2(0.25, 0.0));
            vec4 _1676;
            if (_770 > 2.5)
            {
                vec2 _1674;
                if (_773)
                {
                    _1674 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1674 = var_effect.xy;
                }
                vec2 _812 = clamp(_1674, vec2(0.0), vec2(1.0));
                vec4 _817 = vec4(_812.x);
                _1676 = mix(mix(_1019, _1030, _817), mix(_1041, _1052, _817), vec4(_812.y));
            }
            else
            {
                vec4 _1077 = texture(font_effects, _763 + vec2(0.4375, 0.0));
                vec4 _1090 = floor((_1077 * 255.0) + vec4(0.5));
                float _1092 = _1090.w;
                float _1096 = _1090.z;
                float _1099 = (mod(_1092, 128.0) * 2.0) + floor(_1096 * 0.0078125);
                float _1111 = ((mod(_1096, 128.0) + (_1090.y * 0.00390625)) + (_1090.x * 1.52587890625e-05)) * 0.0078125;
                float _1658;
                if (_1092 < 128.0)
                {
                    _1658 = 1.0 + _1111;
                }
                else
                {
                    _1658 = (-1.0) - _1111;
                }
                vec4 _1140 = texture(font_effects, _763 + vec2(0.5, 0.0));
                vec4 _1153 = floor((_1140 * 255.0) + vec4(0.5));
                float _1155 = _1153.w;
                float _1159 = _1153.z;
                float _1162 = (mod(_1155, 128.0) * 2.0) + floor(_1159 * 0.0078125);
                float _1174 = ((mod(_1159, 128.0) + (_1153.y * 0.00390625)) + (_1153.x * 1.52587890625e-05)) * 0.0078125;
                float _1659;
                if (_1155 < 128.0)
                {
                    _1659 = 1.0 + _1174;
                }
                else
                {
                    _1659 = (-1.0) - _1174;
                }
                vec2 _836 = vec2((_1099 == 0.0) ? 0.0 : (_1658 * exp2(_1099 - 127.0)), (_1162 == 0.0) ? 0.0 : (_1659 * exp2(_1162 - 127.0)));
                vec4 _1203 = texture(font_effects, _763 + vec2(0.5625, 0.0));
                vec4 _1216 = floor((_1203 * 255.0) + vec4(0.5));
                float _1218 = _1216.w;
                float _1222 = _1216.z;
                float _1225 = (mod(_1218, 128.0) * 2.0) + floor(_1222 * 0.0078125);
                float _1237 = ((mod(_1222, 128.0) + (_1216.y * 0.00390625)) + (_1216.x * 1.52587890625e-05)) * 0.0078125;
                float _1660;
                if (_1218 < 128.0)
                {
                    _1660 = 1.0 + _1237;
                }
                else
                {
                    _1660 = (-1.0) - _1237;
                }
                float _1256 = (_1225 == 0.0) ? 0.0 : (_1660 * exp2(_1225 - 127.0));
                float _1664;
                if (_770 < 1.5)
                {
                    _1664 = dot(var_effect.xy, _836) + _1256;
                }
                else
                {
                    vec4 _1266 = texture(font_effects, _763 + vec2(0.625, 0.0));
                    vec4 _1279 = floor((_1266 * 255.0) + vec4(0.5));
                    float _1281 = _1279.w;
                    float _1285 = _1279.z;
                    float _1288 = (mod(_1281, 128.0) * 2.0) + floor(_1285 * 0.0078125);
                    float _1300 = ((mod(_1285, 128.0) + (_1279.y * 0.00390625)) + (_1279.x * 1.52587890625e-05)) * 0.0078125;
                    float _1661;
                    if (_1281 < 128.0)
                    {
                        _1661 = 1.0 + _1300;
                    }
                    else
                    {
                        _1661 = (-1.0) - _1300;
                    }
                    vec4 _1329 = texture(font_effects, _763 + vec2(0.6875, 0.0));
                    vec4 _1342 = floor((_1329 * 255.0) + vec4(0.5));
                    float _1344 = _1342.w;
                    float _1348 = _1342.z;
                    float _1351 = (mod(_1344, 128.0) * 2.0) + floor(_1348 * 0.0078125);
                    float _1363 = ((mod(_1348, 128.0) + (_1342.y * 0.00390625)) + (_1342.x * 1.52587890625e-05)) * 0.0078125;
                    float _1662;
                    if (_1344 < 128.0)
                    {
                        _1662 = 1.0 + _1363;
                    }
                    else
                    {
                        _1662 = (-1.0) - _1363;
                    }
                    vec4 _1392 = texture(font_effects, _763 + vec2(0.75, 0.0));
                    vec4 _1405 = floor((_1392 * 255.0) + vec4(0.5));
                    float _1407 = _1405.w;
                    float _1411 = _1405.z;
                    float _1414 = (mod(_1407, 128.0) * 2.0) + floor(_1411 * 0.0078125);
                    float _1426 = ((mod(_1411, 128.0) + (_1405.y * 0.00390625)) + (_1405.x * 1.52587890625e-05)) * 0.0078125;
                    float _1663;
                    if (_1407 < 128.0)
                    {
                        _1663 = 1.0 + _1426;
                    }
                    else
                    {
                        _1663 = (-1.0) - _1426;
                    }
                    vec2 _865 = var_effect.xy - _836;
                    _1664 = length((_865 * vec2(_1256, (_1288 == 0.0) ? 0.0 : (_1661 * exp2(_1288 - 127.0)))) + (_865.yx * vec2((_1351 == 0.0) ? 0.0 : (_1662 * exp2(_1351 - 127.0)), (_1414 == 0.0) ? 0.0 : (_1663 * exp2(_1414 - 127.0)))));
                }
                float _1665;
                if (_773)
                {
                    _1665 = 1.0 - abs(mod(_1664 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1665 = clamp(_1664, 0.0, 1.0);
                }
                vec4 _1462 = texture(font_effects, _763 + vec2(0.3125, 0.0));
                vec4 _1473 = texture(font_effects, _763 + vec2(0.375, 0.0));
                float _1483 = (_1462.x * 0.996108949184417724609375) + (_1462.y * 0.00389105058275163173675537109375);
                float _1492 = (_1462.z * 0.996108949184417724609375) + (_1462.w * 0.00389105058275163173675537109375);
                float _1501 = (_1473.x * 0.996108949184417724609375) + (_1473.y * 0.00389105058275163173675537109375);
                float _1510 = (_1473.z * 0.996108949184417724609375) + (_1473.w * 0.00389105058275163173675537109375);
                float _1666;
                if (_1492 <= _1483)
                {
                    _1666 = step(_1492, _1665);
                }
                else
                {
                    _1666 = clamp((_1665 - _1483) / (_1492 - _1483), 0.0, 1.0);
                }
                vec4 _1669;
                if (_1665 >= _1492)
                {
                    float _1668;
                    if (_1501 <= _1492)
                    {
                        _1668 = step(_1501, _1665);
                    }
                    else
                    {
                        _1668 = clamp((_1665 - _1492) / (_1501 - _1492), 0.0, 1.0);
                    }
                    _1669 = mix(_1030, _1041, vec4(_1668));
                }
                else
                {
                    _1669 = mix(_1019, _1030, vec4(_1666));
                }
                vec4 _1673;
                if (_1665 >= _1501)
                {
                    float _1672;
                    if (_1510 <= _1501)
                    {
                        _1672 = step(_1510, _1665);
                    }
                    else
                    {
                        _1672 = clamp((_1665 - _1501) / (_1510 - _1501), 0.0, 1.0);
                    }
                    _1673 = mix(_1041, _1052, vec4(_1672));
                }
                else
                {
                    _1673 = _1669;
                }
                _1676 = _1673;
            }
            _1675 = _1676;
        }
        else
        {
            _1675 = _1019;
        }
        float _658 = min(var_face_color.w, _1675.w);
        _1694 = vec4(_1675.xyz * _658, _658);
    }
    else
    {
        _1694 = var_face_color;
    }
    vec4 _528 = texture(texture_sampler, var_texcoord0);
    float _531 = _528.x;
    float _551 = step(1.25, var_sdf_params.w);
    float _561 = mix(var_sdf_params.w, (var_sdf_params.w - 1.5) * 2.0, _551);
    float _578 = var_sdf_params.x + var_sdf_params.z;
    float _580 = smoothstep(var_sdf_params.x - var_sdf_params.z, _578, _531);
    float _589 = smoothstep(var_sdf_params.y - var_sdf_params.z, var_sdf_params.y + var_sdf_params.z, _531);
    float _1695;
    if (var_decoration.y > 0.0)
    {
        _1695 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1695 = 1.0;
    }
    out_fragColor = ((((_1694 * _580) * var_layer_mask.x) + (((var_outline_color * _589) * var_layer_mask.y) * (1.0 - (_580 * var_layer_mask.w)))) + (((var_shadow_color * mix(smoothstep(_561 - var_sdf_params.z, _578, mix(_528.z, _531, _551)), _589, floor(_561) * (1.0 - _551))) * var_layer_mask.z) * (1.0 - (min(1.0, _589 + _580) * var_layer_mask.w)))) * _1695;
}


ßl
Øl#version 300 es

layout(std140) uniform vs_uniforms
{
    mat4 view_proj;
} _634;

uniform mediump sampler2D font_effects;

out mediump vec2 var_texcoord0;
layout(location = 1) in mediump vec2 texcoord0;
out vec4 var_effect;
layout(location = 7) in vec4 effect;
layout(location = 3) in mediump vec4 face_color;
out mediump vec4 var_face_color;
out mediump vec4 var_outline_color;
layout(location = 4) in mediump vec4 outline_color;
out mediump vec4 var_shadow_color;
layout(location = 5) in mediump vec4 shadow_color;
out mediump vec4 var_sdf_params;
layout(location = 2) in mediump vec4 sdf_params;
layout(location = 6) in mediump vec3 layer_mask;
out vec2 var_decoration;
out mediump vec4 var_layer_mask;
layout(location = 0) in mediump vec4 position;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1721;
    vec4 _1722;
    if (_523.z < 0.0)
    {
        float _671 = abs(_523.z);
        vec4 _1702;
        if (_671 >= 0.5)
        {
            mediump vec4 _777 = textureLod(font_effects, vec2(0.0), 0.0);
            vec4 hp_copy_777 = _777;
            vec4 _980 = floor((hp_copy_777 * 255.0) + vec4(0.5));
            float _982 = _980.w;
            float _986 = _980.z;
            float _989 = (mod(_982, 128.0) * 2.0) + floor(_986 * 0.0078125);
            float _1001 = ((mod(_986, 128.0) + (_980.y * 0.00390625)) + (_980.x * 1.52587890625e-05)) * 0.0078125;
            float _1665;
            if (_982 < 128.0)
            {
                _1665 = 1.0 + _1001;
            }
            else
            {
                _1665 = (-1.0) - _1001;
            }
            vec2 _785 = vec2(0.03125, (floor(_671 + 0.5) + 0.5) * ((_989 == 0.0) ? 0.0 : (_1665 * exp2(_989 - 127.0))));
            mediump vec4 _1030 = textureLod(font_effects, _785, 0.0);
            mediump float _789 = _1030.x;
            float hp_copy_789 = _789;
            float _792 = floor((hp_copy_789 * 255.0) + 0.5);
            bool _795 = _1030.z > 0.0;
            mediump vec4 _1041 = textureLod(font_effects, _785 + vec2(0.0625, 0.0), 0.0);
            vec4 _1683;
            if (_792 > 0.5)
            {
                mediump vec4 _1052 = textureLod(font_effects, _785 + vec2(0.125, 0.0), 0.0);
                mediump vec4 _1063 = textureLod(font_effects, _785 + vec2(0.1875, 0.0), 0.0);
                mediump vec4 _1074 = textureLod(font_effects, _785 + vec2(0.25, 0.0), 0.0);
                vec4 _1684;
                if (_792 > 2.5)
                {
                    vec2 _1682;
                    if (_795)
                    {
                        _1682 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1682 = _523.xy;
                    }
                    vec2 _834 = clamp(_1682, vec2(0.0), vec2(1.0));
                    vec4 _839 = vec4(_834.x);
                    _1684 = mix(mix(_1041, _1052, _839), mix(_1063, _1074, _839), vec4(_834.y));
                }
                else
                {
                    mediump vec4 _1099 = textureLod(font_effects, _785 + vec2(0.4375, 0.0), 0.0);
                    vec4 hp_copy_1099 = _1099;
                    vec4 _1112 = floor((hp_copy_1099 * 255.0) + vec4(0.5));
                    float _1114 = _1112.w;
                    float _1118 = _1112.z;
                    float _1121 = (mod(_1114, 128.0) * 2.0) + floor(_1118 * 0.0078125);
                    float _1133 = ((mod(_1118, 128.0) + (_1112.y * 0.00390625)) + (_1112.x * 1.52587890625e-05)) * 0.0078125;
                    float _1666;
                    if (_1114 < 128.0)
                    {
                        _1666 = 1.0 + _1133;
                    }
                    else
                    {
                        _1666 = (-1.0) - _1133;
                    }
                    mediump vec4 _1162 = textureLod(font_effects, _785 + vec2(0.5, 0.0), 0.0);
                    vec4 hp_copy_1162 = _1162;
                    vec4 _1175 = floor((hp_copy_1162 * 255.0) + vec4(0.5));
                    float _1177 = _1175.w;
                    float _1181 = _1175.z;
                    float _1184 = (mod(_1177, 128.0) * 2.0) + floor(_1181 * 0.0078125);
                    float _1196 = ((mod(_1181, 128.0) + (_1175.y * 0.00390625)) + (_1175.x * 1.52587890625e-05)) * 0.0078125;
                    float _1667;
                    if (_1177 < 128.0)
                    {
                        _1667 = 1.0 + _1196;
                    }
                    else
                    {
                        _1667 = (-1.0) - _1196;
                    }
                    vec2 _858 = vec2((_1121 == 0.0) ? 0.0 : (_1666 * exp2(_1121 - 127.0)), (_1184 == 0.0) ? 0.0 : (_1667 * exp2(_1184 - 127.0)));
                    mediump vec4 _1225 = textureLod(font_effects, _785 + vec2(0.5625, 0.0), 0.0);
                    vec4 hp_copy_1225 = _1225;
                    vec4 _1238 = floor((hp_copy_1225 * 255.0) + vec4(0.5));
                    float _1240 = _1238.w;
                    float _1244 = _1238.z;
                    float _1247 = (mod(_1240, 128.0) * 2.0) + floor(_1244 * 0.0078125);
                    float _1259 = ((mod(_1244, 128.0) + (_1238.y * 0.00390625)) + (_1238.x * 1.52587890625e-05)) * 0.0078125;
                    float _1668;
                    if (_1240 < 128.0)
                    {
                        _1668 = 1.0 + _1259;
                    }
                    else
                    {
                        _1668 = (-1.0) - _1259;
                    }
                    float _1278 = (_1247 == 0.0) ? 0.0 : (_1668 * exp2(_1247 - 127.0));
                    float _1672;
                    if (_792 < 1.5)
                    {
                        _1672 = dot(_523.xy, _858) + _1278;
                    }
                    else
                    {
                        mediump vec4 _1288 = textureLod(font_effects, _785 + vec2(0.625, 0.0), 0.0);
                        vec4 hp_copy_1288 = _1288;
                        vec4 _1301 = floor((hp_copy_1288 * 255.0) + vec4(0.5));
                        float _1303 = _1301.w;
                        float _1307 = _1301.z;
                        float _1310 = (mod(_1303, 128.0) * 2.0) + floor(_1307 * 0.0078125);
                        float _1322 = ((mod(_1307, 128.0) + (_1301.y * 0.00390625)) + (_1301.x * 1.52587890625e-05)) * 0.0078125;
                        float _1669;
                        if (_1303 < 128.0)
                        {
                            _1669 = 1.0 + _1322;
                        }
                        else
                        {
                            _1669 = (-1.0) - _1322;
                        }
                        mediump vec4 _1351 = textureLod(font_effects, _785 + vec2(0.6875, 0.0), 0.0);
                        vec4 hp_copy_1351 = _1351;
                        vec4 _1364 = floor((hp_copy_1351 * 255.0) + vec4(0.5));
                        float _1366 = _1364.w;
                        float _1370 = _1364.z;
                        float _1373 = (mod(_1366, 128.0) * 2.0) + floor(_1370 * 0.0078125);
                        float _1385 = ((mod(_1370, 128.0) + (_1364.y * 0.00390625)) + (_1364.x * 1.52587890625e-05)) * 0.0078125;
                        float _1670;
                        if (_1366 < 128.0)
                        {
                            _1670 = 1.0 + _1385;
                        }
                        else
                        {
                            _1670 = (-1.0) - _1385;
                        }
                        mediump vec4 _1414 = textureLod(font_effects, _785 + vec2(0.75, 0.0), 0.0);
                        vec4 hp_copy_1414 = _1414;
                        vec4 _1427 = floor((hp_copy_1414 * 255.0) + vec4(0.5));
                        float _1429 = _1427.w;
                        float _1433 = _1427.z;
                        float _1436 = (mod(_1429, 128.0) * 2.0) + floor(_1433 * 0.0078125);
                        float _1448 = ((mod(_1433, 128.0) + (_1427.y * 0.00390625)) + (_1427.x * 1.52587890625e-05)) * 0.0078125;
                        float _1671;
                        if (_1429 < 128.0)
                        {
                            _1671 = 1.0 + _1448;
                        }
                        else
                        {
                            _1671 = (-1.0) - _1448;
                        }
                        vec2 _887 = _523.xy - _858;
                        _1672 = length((_887 * vec2(_1278, (_1310 == 0.0) ? 0.0 : (_1669 * exp2(_1310 - 127.0)))) + (_887.yx * vec2((_1373 == 0.0) ? 0.0 : (_1670 * exp2(_1373 - 127.0)), (_1436 == 0.0) ? 0.0 : (_1671 * exp2(_1436 - 127.0)))));
                    }
                    float _1673;
                    if (_795)
                    {
                        _1673 = 1.0 - abs(mod(_1672 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1673 = clamp(_1672, 0.0, 1.0);
                    }
                    mediump vec4 _1484 = textureLod(font_effects, _785 + vec2(0.3125, 0.0), 0.0);
                    mediump vec4 _1495 = textureLod(font_effects, _785 + vec2(0.375, 0.0), 0.0);
                    mediump float _1500 = _1484.x;
                    float hp_copy_1500 = _1500;
                    mediump float _1503 = _1484.y;
                    float hp_copy_1503 = _1503;
                    float _1505 = (hp_copy_1500 * 0.996108949184417724609375) + (hp_copy_1503 * 0.00389105058275163173675537109375);
                    mediump float _1509 = _1484.z;
                    float hp_copy_1509 = _1509;
                    mediump float _1512 = _1484.w;
                    float hp_copy_1512 = _1512;
                    float _1514 = (hp_copy_1509 * 0.996108949184417724609375) + (hp_copy_1512 * 0.00389105058275163173675537109375);
                    mediump float _1518 = _1495.x;
                    float hp_copy_1518 = _1518;
                    mediump float _1521 = _1495.y;
                    float hp_copy_1521 = _1521;
                    float _1523 = (hp_copy_1518 * 0.996108949184417724609375) + (hp_copy_1521 * 0.00389105058275163173675537109375);
                    mediump float _1527 = _1495.z;
                    float hp_copy_1527 = _1527;
                    mediump float _1530 = _1495.w;
                    float hp_copy_1530 = _1530;
                    float _1532 = (hp_copy_1527 * 0.996108949184417724609375) + (hp_copy_1530 * 0.00389105058275163173675537109375);
                    float _1674;
                    if (_1514 <= _1505)
                    {
                        _1674 = step(_1514, _1673);
                    }
                    else
                    {
                        _1674 = clamp((_1673 - _1505) / (_1514 - _1505), 0.0, 1.0);
                    }
                    vec4 _1677;
                    if (_1673 >= _1514)
                    {
                        float _1676;
                        if (_1523 <= _1514)
                        {
                            _1676 = step(_1523, _1673);
                        }
                        else
                        {
                            _1676 = clamp((_1673 - _1514) / (_1523 - _1514), 0.0, 1.0);
                        }
                        _1677 = mix(_1052, _1063, vec4(_1676));
                    }
                    else
                    {
                        _1677 = mix(_1041, _1052, vec4(_1674));
                    }
                    vec4 _1681;
                    if (_1673 >= _1523)
                    {
                        float _1680;
                        if (_1532 <= _1523)
                        {
                            _1680 = step(_1532, _1673);
                        }
                        else
                        {
                            _1680 = clamp((_1673 - _1523) / (_1532 - _1523), 0.0, 1.0);
                        }
                        _1681 = mix(_1063, _1074, vec4(_1680));
                    }
                    else
                    {
                        _1681 = _1677;
                    }
                    _1684 = _1681;
                }
                _1683 = _1684;
            }
            else
            {
                _1683 = _1041;
            }
            _1702 = vec4(_1683.xyz * 1.0, min(face_color.w, _1683.w));
        }
        else
        {
            _1702 = face_color;
        }
        vec4 _1662 = _523;
        _1662.z = 0.0;
        _1722 = _1662;
        _1721 = _1702;
    }
    else
    {
        _1722 = _523;
        _1721 = face_color;
    }
    var_effect = _1722;
    var_face_color = vec4(_1721.xyz * _1721.w, _1721.w);
    var_outline_color = vec4(outline_color.xyz * outline_color.w, outline_color.w);
    var_shadow_color = vec4(shadow_color.xyz * shadow_color.w, shadow_color.w);
    var_sdf_params = sdf_params;
    bool _575 = layer_mask.z < 0.0;
    mediump vec2 _1723;
    if (_575)
    {
        _1723 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1723 = vec2(0.0);
    }
    var_decoration = _1723;
    mediump float _593 = step(1.5, layer_mask.x);
    mediump float _600 = step(2.5, layer_mask.x);
    mediump vec3 _606 = vec3(1.0 - _593, _593 * (1.0 - _600), _600);
    bvec3 _612 = bvec3(_575);
    vec3 _613 = vec3(_612.x ? _606.x : layer_mask.x, _612.y ? _606.y : layer_mask.y, _612.z ? _606.z : layer_mask.z);
    var_layer_mask.x = _613.x;
    var_layer_mask.y = _613.y;
    var_layer_mask.z = _613.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    gl_Position = _634.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
¯a
¨a#version 300 es
precision mediump float;
precision highp int;

uniform mediump sampler2D font_effects;
uniform mediump sampler2D texture_sampler;

in highp vec2 var_decoration;
in highp vec4 var_effect;
in vec4 var_face_color;
in vec2 var_texcoord0;
in vec4 var_sdf_params;
in vec4 var_layer_mask;
layout(location = 0) out highp vec4 out_fragColor;
in vec4 var_outline_color;
in vec4 var_shadow_color;

void main()
{
    highp float _649 = abs(var_effect.z);
    highp vec4 _1694;
    if (_649 >= 0.5)
    {
        vec4 _755 = texture(font_effects, vec2(0.0));
        highp vec4 hp_copy_755 = _755;
        highp vec4 _958 = floor((hp_copy_755 * 255.0) + vec4(0.5));
        highp float _960 = _958.w;
        highp float _964 = _958.z;
        highp float _967 = (mod(_960, 128.0) * 2.0) + floor(_964 * 0.0078125);
        highp float _979 = ((mod(_964, 128.0) + (_958.y * 0.00390625)) + (_958.x * 1.52587890625e-05)) * 0.0078125;
        highp float _1657;
        if (_960 < 128.0)
        {
            _1657 = 1.0 + _979;
        }
        else
        {
            _1657 = (-1.0) - _979;
        }
        highp vec2 _763 = vec2(0.03125, (floor(_649 + 0.5) + 0.5) * ((_967 == 0.0) ? 0.0 : (_1657 * exp2(_967 - 127.0))));
        vec4 _1008 = texture(font_effects, _763);
        float _767 = _1008.x;
        highp float hp_copy_767 = _767;
        highp float _770 = floor((hp_copy_767 * 255.0) + 0.5);
        bool _773 = _1008.z > 0.0;
        vec4 _1019 = texture(font_effects, _763 + vec2(0.0625, 0.0));
        highp vec4 _1675;
        if (_770 > 0.5)
        {
            vec4 _1030 = texture(font_effects, _763 + vec2(0.125, 0.0));
            vec4 _1041 = texture(font_effects, _763 + vec2(0.1875, 0.0));
            vec4 _1052 = texture(font_effects, _763 + vec2(0.25, 0.0));
            highp vec4 _1676;
            if (_770 > 2.5)
            {
                highp vec2 _1674;
                if (_773)
                {
                    _1674 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1674 = var_effect.xy;
                }
                highp vec2 _812 = clamp(_1674, vec2(0.0), vec2(1.0));
                highp vec4 _817 = vec4(_812.x);
                _1676 = mix(mix(_1019, _1030, _817), mix(_1041, _1052, _817), vec4(_812.y));
            }
            else
            {
                vec4 _1077 = texture(font_effects, _763 + vec2(0.4375, 0.0));
                highp vec4 hp_copy_1077 = _1077;
                highp vec4 _1090 = floor((hp_copy_1077 * 255.0) + vec4(0.5));
                highp float _1092 = _1090.w;
                highp float _1096 = _1090.z;
                highp float _1099 = (mod(_1092, 128.0) * 2.0) + floor(_1096 * 0.0078125);
                highp float _1111 = ((mod(_1096, 128.0) + (_1090.y * 0.00390625)) + (_1090.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1658;
                if (_1092 < 128.0)
                {
                    _1658 = 1.0 + _1111;
                }
                else
                {
                    _1658 = (-1.0) - _1111;
                }
                vec4 _1140 = texture(font_effects, _763 + vec2(0.5, 0.0));
                highp vec4 hp_copy_1140 = _1140;
                highp vec4 _1153 = floor((hp_copy_1140 * 255.0) + vec4(0.5));
                highp float _1155 = _1153.w;
                highp float _1159 = _1153.z;
                highp float _1162 = (mod(_1155, 128.0) * 2.0) + floor(_1159 * 0.0078125);
                highp float _1174 = ((mod(_1159, 128.0) + (_1153.y * 0.00390625)) + (_1153.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1659;
                if (_1155 < 128.0)
                {
                    _1659 = 1.0 + _1174;
                }
                else
                {
                    _1659 = (-1.0) - _1174;
                }
                highp vec2 _836 = vec2((_1099 == 0.0) ? 0.0 : (_1658 * exp2(_1099 - 127.0)), (_1162 == 0.0) ? 0.0 : (_1659 * exp2(_1162 - 127.0)));
                vec4 _1203 = texture(font_effects, _763 + vec2(0.5625, 0.0));
                highp vec4 hp_copy_1203 = _1203;
                highp vec4 _1216 = floor((hp_copy_1203 * 255.0) + vec4(0.5));
                highp float _1218 = _1216.w;
                highp float _1222 = _1216.z;
                highp float _1225 = (mod(_1218, 128.0) * 2.0) + floor(_1222 * 0.0078125);
                highp float _1237 = ((mod(_1222, 128.0) + (_1216.y * 0.00390625)) + (_1216.x * 1.52587890625e-05)) * 0.0078125;
                highp float _1660;
                if (_1218 < 128.0)
                {
                    _1660 = 1.0 + _1237;
                }
                else
                {
                    _1660 = (-1.0) - _1237;
                }
                highp float _1256 = (_1225 == 0.0) ? 0.0 : (_1660 * exp2(_1225 - 127.0));
                highp float _1664;
                if (_770 < 1.5)
                {
                    _1664 = dot(var_effect.xy, _836) + _1256;
                }
                else
                {
                    vec4 _1266 = texture(font_effects, _763 + vec2(0.625, 0.0));
                    highp vec4 hp_copy_1266 = _1266;
                    highp vec4 _1279 = floor((hp_copy_1266 * 255.0) + vec4(0.5));
                    highp float _1281 = _1279.w;
                    highp float _1285 = _1279.z;
                    highp float _1288 = (mod(_1281, 128.0) * 2.0) + floor(_1285 * 0.0078125);
                    highp float _1300 = ((mod(_1285, 128.0) + (_1279.y * 0.00390625)) + (_1279.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1661;
                    if (_1281 < 128.0)
                    {
                        _1661 = 1.0 + _1300;
                    }
                    else
                    {
                        _1661 = (-1.0) - _1300;
                    }
                    vec4 _1329 = texture(font_effects, _763 + vec2(0.6875, 0.0));
                    highp vec4 hp_copy_1329 = _1329;
                    highp vec4 _1342 = floor((hp_copy_1329 * 255.0) + vec4(0.5));
                    highp float _1344 = _1342.w;
                    highp float _1348 = _1342.z;
                    highp float _1351 = (mod(_1344, 128.0) * 2.0) + floor(_1348 * 0.0078125);
                    highp float _1363 = ((mod(_1348, 128.0) + (_1342.y * 0.00390625)) + (_1342.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1662;
                    if (_1344 < 128.0)
                    {
                        _1662 = 1.0 + _1363;
                    }
                    else
                    {
                        _1662 = (-1.0) - _1363;
                    }
                    vec4 _1392 = texture(font_effects, _763 + vec2(0.75, 0.0));
                    highp vec4 hp_copy_1392 = _1392;
                    highp vec4 _1405 = floor((hp_copy_1392 * 255.0) + vec4(0.5));
                    highp float _1407 = _1405.w;
                    highp float _1411 = _1405.z;
                    highp float _1414 = (mod(_1407, 128.0) * 2.0) + floor(_1411 * 0.0078125);
                    highp float _1426 = ((mod(_1411, 128.0) + (_1405.y * 0.00390625)) + (_1405.x * 1.52587890625e-05)) * 0.0078125;
                    highp float _1663;
                    if (_1407 < 128.0)
                    {
                        _1663 = 1.0 + _1426;
                    }
                    else
                    {
                        _1663 = (-1.0) - _1426;
                    }
                    highp vec2 _865 = var_effect.xy - _836;
                    _1664 = length((_865 * vec2(_1256, (_1288 == 0.0) ? 0.0 : (_1661 * exp2(_1288 - 127.0)))) + (_865.yx * vec2((_1351 == 0.0) ? 0.0 : (_1662 * exp2(_1351 - 127.0)), (_1414 == 0.0) ? 0.0 : (_1663 * exp2(_1414 - 127.0)))));
                }
                highp float _1665;
                if (_773)
                {
                    _1665 = 1.0 - abs(mod(_1664 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1665 = clamp(_1664, 0.0, 1.0);
                }
                vec4 _1462 = texture(font_effects, _763 + vec2(0.3125, 0.0));
                vec4 _1473 = texture(font_effects, _763 + vec2(0.375, 0.0));
                float _1478 = _1462.x;
                highp float hp_copy_1478 = _1478;
                float _1481 = _1462.y;
                highp float hp_copy_1481 = _1481;
                highp float _1483 = (hp_copy_1478 * 0.996108949184417724609375) + (hp_copy_1481 * 0.00389105058275163173675537109375);
                float _1487 = _1462.z;
                highp float hp_copy_1487 = _1487;
                float _1490 = _1462.w;
                highp float hp_copy_1490 = _1490;
                highp float _1492 = (hp_copy_1487 * 0.996108949184417724609375) + (hp_copy_1490 * 0.00389105058275163173675537109375);
                float _1496 = _1473.x;
                highp float hp_copy_1496 = _1496;
                float _1499 = _1473.y;
                highp float hp_copy_1499 = _1499;
                highp float _1501 = (hp_copy_1496 * 0.996108949184417724609375) + (hp_copy_1499 * 0.00389105058275163173675537109375);
                float _1505 = _1473.z;
                highp float hp_copy_1505 = _1505;
                float _1508 = _1473.w;
                highp float hp_copy_1508 = _1508;
                highp float _1510 = (hp_copy_1505 * 0.996108949184417724609375) + (hp_copy_1508 * 0.00389105058275163173675537109375);
                highp float _1666;
                if (_1492 <= _1483)
                {
                    _1666 = step(_1492, _1665);
                }
                else
                {
                    _1666 = clamp((_1665 - _1483) / (_1492 - _1483), 0.0, 1.0);
                }
                highp vec4 _1669;
                if (_1665 >= _1492)
                {
                    highp float _1668;
                    if (_1501 <= _1492)
                    {
                        _1668 = step(_1501, _1665);
                    }
                    else
                    {
                        _1668 = clamp((_1665 - _1492) / (_1501 - _1492), 0.0, 1.0);
                    }
                    _1669 = mix(_1030, _1041, vec4(_1668));
                }
                else
                {
                    _1669 = mix(_1019, _1030, vec4(_1666));
                }
                highp vec4 _1673;
                if (_1665 >= _1501)
                {
                    highp float _1672;
                    if (_1510 <= _1501)
                    {
                        _1672 = step(_1510, _1665);
                    }
                    else
                    {
                        _1672 = clamp((_1665 - _1501) / (_1510 - _1501), 0.0, 1.0);
                    }
                    _1673 = mix(_1041, _1052, vec4(_1672));
                }
                else
                {
                    _1673 = _1669;
                }
                _1676 = _1673;
            }
            _1675 = _1676;
        }
        else
        {
            _1675 = _1019;
        }
        highp float _658 = min(var_face_color.w, _1675.w);
        _1694 = vec4(_1675.xyz * _658, _658);
    }
    else
    {
        _1694 = var_face_color;
    }
    vec4 _528 = texture(texture_sampler, var_texcoord0);
    float _531 = _528.x;
    float _551 = step(1.25, var_sdf_params.w);
    float _561 = mix(var_sdf_params.w, (var_sdf_params.w - 1.5) * 2.0, _551);
    float _578 = var_sdf_params.x + var_sdf_params.z;
    float _580 = smoothstep(var_sdf_params.x - var_sdf_params.z, _578, _531);
    float _589 = smoothstep(var_sdf_params.y - var_sdf_params.z, var_sdf_params.y + var_sdf_params.z, _531);
    highp float _1695;
    if (var_decoration.y > 0.0)
    {
        _1695 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1695 = 1.0;
    }
    out_fragColor = ((((_1694 * _580) * var_layer_mask.x) + (((var_outline_color * _589) * var_layer_mask.y) * (1.0 - (_580 * var_layer_mask.w)))) + (((var_shadow_color * mix(smoothstep(_561 - var_sdf_params.z, _578, mix(_528.z, _531, _551)), _589, floor(_561) * (1.0 - _551))) * var_layer_mask.z) * (1.0 - (min(1.0, _589 + _580) * var_layer_mask.w)))) * _1695;
}


û_
ô_#version 430

layout(binding = 1, std140) uniform vs_uniforms
{
    mat4 view_proj;
} _634;

layout(binding = 0) uniform sampler2D font_effects;

layout(location = 1) out vec2 var_texcoord0;
layout(location = 1) in vec2 texcoord0;
layout(location = 0) out vec4 var_effect;
layout(location = 7) in vec4 effect;
layout(location = 3) in vec4 face_color;
layout(location = 2) out vec4 var_face_color;
layout(location = 3) out vec4 var_outline_color;
layout(location = 4) in vec4 outline_color;
layout(location = 4) out vec4 var_shadow_color;
layout(location = 5) in vec4 shadow_color;
layout(location = 5) out vec4 var_sdf_params;
layout(location = 2) in vec4 sdf_params;
layout(location = 6) in vec3 layer_mask;
layout(location = 7) out vec2 var_decoration;
layout(location = 6) out vec4 var_layer_mask;
layout(location = 0) in vec4 position;

void main()
{
    var_texcoord0 = texcoord0;
    var_effect = effect;
    vec4 _523 = var_effect;
    vec4 _1721;
    vec4 _1722;
    if (_523.z < 0.0)
    {
        float _671 = abs(_523.z);
        vec4 _1702;
        if (_671 >= 0.5)
        {
            vec4 _980 = floor((textureLod(font_effects, vec2(0.0), 0.0) * 255.0) + vec4(0.5));
            float _982 = _980.w;
            float _986 = _980.z;
            float _989 = (mod(_982, 128.0) * 2.0) + floor(_986 * 0.0078125);
            float _1001 = ((mod(_986, 128.0) + (_980.y * 0.00390625)) + (_980.x * 1.52587890625e-05)) * 0.0078125;
            float _1665;
            if (_982 < 128.0)
            {
                _1665 = 1.0 + _1001;
            }
            else
            {
                _1665 = (-1.0) - _1001;
            }
            vec2 _785 = vec2(0.03125, (floor(_671 + 0.5) + 0.5) * ((_989 == 0.0) ? 0.0 : (_1665 * exp2(_989 - 127.0))));
            vec4 _1030 = textureLod(font_effects, _785, 0.0);
            float _792 = floor((_1030.x * 255.0) + 0.5);
            bool _795 = _1030.z > 0.0;
            vec4 _1041 = textureLod(font_effects, _785 + vec2(0.0625, 0.0), 0.0);
            vec4 _1683;
            if (_792 > 0.5)
            {
                vec4 _1052 = textureLod(font_effects, _785 + vec2(0.125, 0.0), 0.0);
                vec4 _1063 = textureLod(font_effects, _785 + vec2(0.1875, 0.0), 0.0);
                vec4 _1074 = textureLod(font_effects, _785 + vec2(0.25, 0.0), 0.0);
                vec4 _1684;
                if (_792 > 2.5)
                {
                    vec2 _1682;
                    if (_795)
                    {
                        _1682 = vec2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1682 = _523.xy;
                    }
                    vec2 _834 = clamp(_1682, vec2(0.0), vec2(1.0));
                    vec4 _839 = vec4(_834.x);
                    _1684 = mix(mix(_1041, _1052, _839), mix(_1063, _1074, _839), vec4(_834.y));
                }
                else
                {
                    vec4 _1112 = floor((textureLod(font_effects, _785 + vec2(0.4375, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1114 = _1112.w;
                    float _1118 = _1112.z;
                    float _1121 = (mod(_1114, 128.0) * 2.0) + floor(_1118 * 0.0078125);
                    float _1133 = ((mod(_1118, 128.0) + (_1112.y * 0.00390625)) + (_1112.x * 1.52587890625e-05)) * 0.0078125;
                    float _1666;
                    if (_1114 < 128.0)
                    {
                        _1666 = 1.0 + _1133;
                    }
                    else
                    {
                        _1666 = (-1.0) - _1133;
                    }
                    vec4 _1175 = floor((textureLod(font_effects, _785 + vec2(0.5, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1177 = _1175.w;
                    float _1181 = _1175.z;
                    float _1184 = (mod(_1177, 128.0) * 2.0) + floor(_1181 * 0.0078125);
                    float _1196 = ((mod(_1181, 128.0) + (_1175.y * 0.00390625)) + (_1175.x * 1.52587890625e-05)) * 0.0078125;
                    float _1667;
                    if (_1177 < 128.0)
                    {
                        _1667 = 1.0 + _1196;
                    }
                    else
                    {
                        _1667 = (-1.0) - _1196;
                    }
                    vec2 _858 = vec2((_1121 == 0.0) ? 0.0 : (_1666 * exp2(_1121 - 127.0)), (_1184 == 0.0) ? 0.0 : (_1667 * exp2(_1184 - 127.0)));
                    vec4 _1238 = floor((textureLod(font_effects, _785 + vec2(0.5625, 0.0), 0.0) * 255.0) + vec4(0.5));
                    float _1240 = _1238.w;
                    float _1244 = _1238.z;
                    float _1247 = (mod(_1240, 128.0) * 2.0) + floor(_1244 * 0.0078125);
                    float _1259 = ((mod(_1244, 128.0) + (_1238.y * 0.00390625)) + (_1238.x * 1.52587890625e-05)) * 0.0078125;
                    float _1668;
                    if (_1240 < 128.0)
                    {
                        _1668 = 1.0 + _1259;
                    }
                    else
                    {
                        _1668 = (-1.0) - _1259;
                    }
                    float _1278 = (_1247 == 0.0) ? 0.0 : (_1668 * exp2(_1247 - 127.0));
                    float _1672;
                    if (_792 < 1.5)
                    {
                        _1672 = dot(_523.xy, _858) + _1278;
                    }
                    else
                    {
                        vec4 _1301 = floor((textureLod(font_effects, _785 + vec2(0.625, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1303 = _1301.w;
                        float _1307 = _1301.z;
                        float _1310 = (mod(_1303, 128.0) * 2.0) + floor(_1307 * 0.0078125);
                        float _1322 = ((mod(_1307, 128.0) + (_1301.y * 0.00390625)) + (_1301.x * 1.52587890625e-05)) * 0.0078125;
                        float _1669;
                        if (_1303 < 128.0)
                        {
                            _1669 = 1.0 + _1322;
                        }
                        else
                        {
                            _1669 = (-1.0) - _1322;
                        }
                        vec4 _1364 = floor((textureLod(font_effects, _785 + vec2(0.6875, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1366 = _1364.w;
                        float _1370 = _1364.z;
                        float _1373 = (mod(_1366, 128.0) * 2.0) + floor(_1370 * 0.0078125);
                        float _1385 = ((mod(_1370, 128.0) + (_1364.y * 0.00390625)) + (_1364.x * 1.52587890625e-05)) * 0.0078125;
                        float _1670;
                        if (_1366 < 128.0)
                        {
                            _1670 = 1.0 + _1385;
                        }
                        else
                        {
                            _1670 = (-1.0) - _1385;
                        }
                        vec4 _1427 = floor((textureLod(font_effects, _785 + vec2(0.75, 0.0), 0.0) * 255.0) + vec4(0.5));
                        float _1429 = _1427.w;
                        float _1433 = _1427.z;
                        float _1436 = (mod(_1429, 128.0) * 2.0) + floor(_1433 * 0.0078125);
                        float _1448 = ((mod(_1433, 128.0) + (_1427.y * 0.00390625)) + (_1427.x * 1.52587890625e-05)) * 0.0078125;
                        float _1671;
                        if (_1429 < 128.0)
                        {
                            _1671 = 1.0 + _1448;
                        }
                        else
                        {
                            _1671 = (-1.0) - _1448;
                        }
                        vec2 _887 = _523.xy - _858;
                        _1672 = length((_887 * vec2(_1278, (_1310 == 0.0) ? 0.0 : (_1669 * exp2(_1310 - 127.0)))) + (_887.yx * vec2((_1373 == 0.0) ? 0.0 : (_1670 * exp2(_1373 - 127.0)), (_1436 == 0.0) ? 0.0 : (_1671 * exp2(_1436 - 127.0)))));
                    }
                    float _1673;
                    if (_795)
                    {
                        _1673 = 1.0 - abs(mod(_1672 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1673 = clamp(_1672, 0.0, 1.0);
                    }
                    vec4 _1484 = textureLod(font_effects, _785 + vec2(0.3125, 0.0), 0.0);
                    vec4 _1495 = textureLod(font_effects, _785 + vec2(0.375, 0.0), 0.0);
                    float _1505 = (_1484.x * 0.996108949184417724609375) + (_1484.y * 0.00389105058275163173675537109375);
                    float _1514 = (_1484.z * 0.996108949184417724609375) + (_1484.w * 0.00389105058275163173675537109375);
                    float _1523 = (_1495.x * 0.996108949184417724609375) + (_1495.y * 0.00389105058275163173675537109375);
                    float _1532 = (_1495.z * 0.996108949184417724609375) + (_1495.w * 0.00389105058275163173675537109375);
                    float _1674;
                    if (_1514 <= _1505)
                    {
                        _1674 = step(_1514, _1673);
                    }
                    else
                    {
                        _1674 = clamp((_1673 - _1505) / (_1514 - _1505), 0.0, 1.0);
                    }
                    vec4 _1677;
                    if (_1673 >= _1514)
                    {
                        float _1676;
                        if (_1523 <= _1514)
                        {
                            _1676 = step(_1523, _1673);
                        }
                        else
                        {
                            _1676 = clamp((_1673 - _1514) / (_1523 - _1514), 0.0, 1.0);
                        }
                        _1677 = mix(_1052, _1063, vec4(_1676));
                    }
                    else
                    {
                        _1677 = mix(_1041, _1052, vec4(_1674));
                    }
                    vec4 _1681;
                    if (_1673 >= _1523)
                    {
                        float _1680;
                        if (_1532 <= _1523)
                        {
                            _1680 = step(_1532, _1673);
                        }
                        else
                        {
                            _1680 = clamp((_1673 - _1523) / (_1532 - _1523), 0.0, 1.0);
                        }
                        _1681 = mix(_1063, _1074, vec4(_1680));
                    }
                    else
                    {
                        _1681 = _1677;
                    }
                    _1684 = _1681;
                }
                _1683 = _1684;
            }
            else
            {
                _1683 = _1041;
            }
            _1702 = vec4(_1683.xyz * 1.0, min(face_color.w, _1683.w));
        }
        else
        {
            _1702 = face_color;
        }
        vec4 _1662 = _523;
        _1662.z = 0.0;
        _1722 = _1662;
        _1721 = _1702;
    }
    else
    {
        _1722 = _523;
        _1721 = face_color;
    }
    var_effect = _1722;
    var_face_color = vec4(_1721.xyz * _1721.w, _1721.w);
    var_outline_color = vec4(outline_color.xyz * outline_color.w, outline_color.w);
    var_shadow_color = vec4(shadow_color.xyz * shadow_color.w, shadow_color.w);
    var_sdf_params = sdf_params;
    bool _575 = layer_mask.z < 0.0;
    vec2 _1723;
    if (_575)
    {
        _1723 = vec2(layer_mask.y, -layer_mask.z);
    }
    else
    {
        _1723 = vec2(0.0);
    }
    var_decoration = _1723;
    float _593 = step(1.5, layer_mask.x);
    float _600 = step(2.5, layer_mask.x);
    vec3 _606 = vec3(1.0 - _593, _593 * (1.0 - _600), _600);
    bvec3 _612 = bvec3(_575);
    vec3 _613 = vec3(_612.x ? _606.x : layer_mask.x, _612.y ? _606.y : layer_mask.y, _612.z ? _606.z : layer_mask.z);
    var_layer_mask.x = _613.x;
    var_layer_mask.y = _613.y;
    var_layer_mask.z = _613.z;
    var_layer_mask.w = (var_layer_mask.x * var_layer_mask.y) * var_layer_mask.z;
    gl_Position = _634.view_proj * vec4(position.x, position.y, position.z, 1.0);
}

 
ÖU
ÏU#version 430

layout(binding = 0) uniform sampler2D font_effects;
layout(binding = 1) uniform sampler2D texture_sampler;

layout(location = 7) in vec2 var_decoration;
layout(location = 0) in vec4 var_effect;
layout(location = 2) in vec4 var_face_color;
layout(location = 1) in vec2 var_texcoord0;
layout(location = 5) in vec4 var_sdf_params;
layout(location = 6) in vec4 var_layer_mask;
layout(location = 0) out vec4 out_fragColor;
layout(location = 3) in vec4 var_outline_color;
layout(location = 4) in vec4 var_shadow_color;

void main()
{
    float _649 = abs(var_effect.z);
    vec4 _1694;
    if (_649 >= 0.5)
    {
        vec4 _755 = texture(font_effects, vec2(0.0));
        vec4 _958 = floor((_755 * 255.0) + vec4(0.5));
        float _960 = _958.w;
        float _964 = _958.z;
        float _967 = (mod(_960, 128.0) * 2.0) + floor(_964 * 0.0078125);
        float _979 = ((mod(_964, 128.0) + (_958.y * 0.00390625)) + (_958.x * 1.52587890625e-05)) * 0.0078125;
        float _1657;
        if (_960 < 128.0)
        {
            _1657 = 1.0 + _979;
        }
        else
        {
            _1657 = (-1.0) - _979;
        }
        vec2 _763 = vec2(0.03125, (floor(_649 + 0.5) + 0.5) * ((_967 == 0.0) ? 0.0 : (_1657 * exp2(_967 - 127.0))));
        vec4 _1008 = texture(font_effects, _763);
        float _770 = floor((_1008.x * 255.0) + 0.5);
        bool _773 = _1008.z > 0.0;
        vec4 _1019 = texture(font_effects, _763 + vec2(0.0625, 0.0));
        vec4 _1675;
        if (_770 > 0.5)
        {
            vec4 _1030 = texture(font_effects, _763 + vec2(0.125, 0.0));
            vec4 _1041 = texture(font_effects, _763 + vec2(0.1875, 0.0));
            vec4 _1052 = texture(font_effects, _763 + vec2(0.25, 0.0));
            vec4 _1676;
            if (_770 > 2.5)
            {
                vec2 _1674;
                if (_773)
                {
                    _1674 = vec2(1.0 - abs(mod(var_effect.x + var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(var_effect.y + var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1674 = var_effect.xy;
                }
                vec2 _812 = clamp(_1674, vec2(0.0), vec2(1.0));
                vec4 _817 = vec4(_812.x);
                _1676 = mix(mix(_1019, _1030, _817), mix(_1041, _1052, _817), vec4(_812.y));
            }
            else
            {
                vec4 _1077 = texture(font_effects, _763 + vec2(0.4375, 0.0));
                vec4 _1090 = floor((_1077 * 255.0) + vec4(0.5));
                float _1092 = _1090.w;
                float _1096 = _1090.z;
                float _1099 = (mod(_1092, 128.0) * 2.0) + floor(_1096 * 0.0078125);
                float _1111 = ((mod(_1096, 128.0) + (_1090.y * 0.00390625)) + (_1090.x * 1.52587890625e-05)) * 0.0078125;
                float _1658;
                if (_1092 < 128.0)
                {
                    _1658 = 1.0 + _1111;
                }
                else
                {
                    _1658 = (-1.0) - _1111;
                }
                vec4 _1140 = texture(font_effects, _763 + vec2(0.5, 0.0));
                vec4 _1153 = floor((_1140 * 255.0) + vec4(0.5));
                float _1155 = _1153.w;
                float _1159 = _1153.z;
                float _1162 = (mod(_1155, 128.0) * 2.0) + floor(_1159 * 0.0078125);
                float _1174 = ((mod(_1159, 128.0) + (_1153.y * 0.00390625)) + (_1153.x * 1.52587890625e-05)) * 0.0078125;
                float _1659;
                if (_1155 < 128.0)
                {
                    _1659 = 1.0 + _1174;
                }
                else
                {
                    _1659 = (-1.0) - _1174;
                }
                vec2 _836 = vec2((_1099 == 0.0) ? 0.0 : (_1658 * exp2(_1099 - 127.0)), (_1162 == 0.0) ? 0.0 : (_1659 * exp2(_1162 - 127.0)));
                vec4 _1203 = texture(font_effects, _763 + vec2(0.5625, 0.0));
                vec4 _1216 = floor((_1203 * 255.0) + vec4(0.5));
                float _1218 = _1216.w;
                float _1222 = _1216.z;
                float _1225 = (mod(_1218, 128.0) * 2.0) + floor(_1222 * 0.0078125);
                float _1237 = ((mod(_1222, 128.0) + (_1216.y * 0.00390625)) + (_1216.x * 1.52587890625e-05)) * 0.0078125;
                float _1660;
                if (_1218 < 128.0)
                {
                    _1660 = 1.0 + _1237;
                }
                else
                {
                    _1660 = (-1.0) - _1237;
                }
                float _1256 = (_1225 == 0.0) ? 0.0 : (_1660 * exp2(_1225 - 127.0));
                float _1664;
                if (_770 < 1.5)
                {
                    _1664 = dot(var_effect.xy, _836) + _1256;
                }
                else
                {
                    vec4 _1266 = texture(font_effects, _763 + vec2(0.625, 0.0));
                    vec4 _1279 = floor((_1266 * 255.0) + vec4(0.5));
                    float _1281 = _1279.w;
                    float _1285 = _1279.z;
                    float _1288 = (mod(_1281, 128.0) * 2.0) + floor(_1285 * 0.0078125);
                    float _1300 = ((mod(_1285, 128.0) + (_1279.y * 0.00390625)) + (_1279.x * 1.52587890625e-05)) * 0.0078125;
                    float _1661;
                    if (_1281 < 128.0)
                    {
                        _1661 = 1.0 + _1300;
                    }
                    else
                    {
                        _1661 = (-1.0) - _1300;
                    }
                    vec4 _1329 = texture(font_effects, _763 + vec2(0.6875, 0.0));
                    vec4 _1342 = floor((_1329 * 255.0) + vec4(0.5));
                    float _1344 = _1342.w;
                    float _1348 = _1342.z;
                    float _1351 = (mod(_1344, 128.0) * 2.0) + floor(_1348 * 0.0078125);
                    float _1363 = ((mod(_1348, 128.0) + (_1342.y * 0.00390625)) + (_1342.x * 1.52587890625e-05)) * 0.0078125;
                    float _1662;
                    if (_1344 < 128.0)
                    {
                        _1662 = 1.0 + _1363;
                    }
                    else
                    {
                        _1662 = (-1.0) - _1363;
                    }
                    vec4 _1392 = texture(font_effects, _763 + vec2(0.75, 0.0));
                    vec4 _1405 = floor((_1392 * 255.0) + vec4(0.5));
                    float _1407 = _1405.w;
                    float _1411 = _1405.z;
                    float _1414 = (mod(_1407, 128.0) * 2.0) + floor(_1411 * 0.0078125);
                    float _1426 = ((mod(_1411, 128.0) + (_1405.y * 0.00390625)) + (_1405.x * 1.52587890625e-05)) * 0.0078125;
                    float _1663;
                    if (_1407 < 128.0)
                    {
                        _1663 = 1.0 + _1426;
                    }
                    else
                    {
                        _1663 = (-1.0) - _1426;
                    }
                    vec2 _865 = var_effect.xy - _836;
                    _1664 = length((_865 * vec2(_1256, (_1288 == 0.0) ? 0.0 : (_1661 * exp2(_1288 - 127.0)))) + (_865.yx * vec2((_1351 == 0.0) ? 0.0 : (_1662 * exp2(_1351 - 127.0)), (_1414 == 0.0) ? 0.0 : (_1663 * exp2(_1414 - 127.0)))));
                }
                float _1665;
                if (_773)
                {
                    _1665 = 1.0 - abs(mod(_1664 + var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1665 = clamp(_1664, 0.0, 1.0);
                }
                vec4 _1462 = texture(font_effects, _763 + vec2(0.3125, 0.0));
                vec4 _1473 = texture(font_effects, _763 + vec2(0.375, 0.0));
                float _1483 = (_1462.x * 0.996108949184417724609375) + (_1462.y * 0.00389105058275163173675537109375);
                float _1492 = (_1462.z * 0.996108949184417724609375) + (_1462.w * 0.00389105058275163173675537109375);
                float _1501 = (_1473.x * 0.996108949184417724609375) + (_1473.y * 0.00389105058275163173675537109375);
                float _1510 = (_1473.z * 0.996108949184417724609375) + (_1473.w * 0.00389105058275163173675537109375);
                float _1666;
                if (_1492 <= _1483)
                {
                    _1666 = step(_1492, _1665);
                }
                else
                {
                    _1666 = clamp((_1665 - _1483) / (_1492 - _1483), 0.0, 1.0);
                }
                vec4 _1669;
                if (_1665 >= _1492)
                {
                    float _1668;
                    if (_1501 <= _1492)
                    {
                        _1668 = step(_1501, _1665);
                    }
                    else
                    {
                        _1668 = clamp((_1665 - _1492) / (_1501 - _1492), 0.0, 1.0);
                    }
                    _1669 = mix(_1030, _1041, vec4(_1668));
                }
                else
                {
                    _1669 = mix(_1019, _1030, vec4(_1666));
                }
                vec4 _1673;
                if (_1665 >= _1501)
                {
                    float _1672;
                    if (_1510 <= _1501)
                    {
                        _1672 = step(_1510, _1665);
                    }
                    else
                    {
                        _1672 = clamp((_1665 - _1501) / (_1510 - _1501), 0.0, 1.0);
                    }
                    _1673 = mix(_1041, _1052, vec4(_1672));
                }
                else
                {
                    _1673 = _1669;
                }
                _1676 = _1673;
            }
            _1675 = _1676;
        }
        else
        {
            _1675 = _1019;
        }
        float _658 = min(var_face_color.w, _1675.w);
        _1694 = vec4(_1675.xyz * _658, _658);
    }
    else
    {
        _1694 = var_face_color;
    }
    vec4 _528 = texture(texture_sampler, var_texcoord0);
    float _531 = _528.x;
    float _551 = step(1.25, var_sdf_params.w);
    float _561 = mix(var_sdf_params.w, (var_sdf_params.w - 1.5) * 2.0, _551);
    float _578 = var_sdf_params.x + var_sdf_params.z;
    float _580 = smoothstep(var_sdf_params.x - var_sdf_params.z, _578, _531);
    float _589 = smoothstep(var_sdf_params.y - var_sdf_params.z, var_sdf_params.y + var_sdf_params.z, _531);
    float _1695;
    if (var_decoration.y > 0.0)
    {
        _1695 = 1.0 - step(var_decoration.y, fract(var_decoration.x));
    }
    else
    {
        _1695 = 1.0;
    }
    out_fragColor = ((((_1694 * _580) * var_layer_mask.x) + (((var_outline_color * _589) * var_layer_mask.y) * (1.0 - (_580 * var_layer_mask.w)))) + (((var_shadow_color * mix(smoothstep(_561 - var_sdf_params.z, _578, mix(_528.z, _531, _551)), _589, floor(_561) * (1.0 - _551))) * var_layer_mask.z) * (1.0 - (min(1.0, _589 + _580) * var_layer_mask.w)))) * _1695;
}


Ëo
Äo#     Õ                GLSL.std.450                      main    ÿ        	        *  +  7  8  <  @  _  v  €       Œ        main      7   font_effects      ÿ  var_texcoord0       texcoord0       var_effect      effect    	  face_color      var_face_color      var_outline_color       outline_color     *  var_shadow_color      +  shadow_color      7  var_sdf_params    8  sdf_params    <  layer_mask    @  var_decoration    _  var_layer_mask    v  gl_Position   x  vs_uniforms   x      view_proj     z        €  position    G  7       G  7   !       G  7   "       G  ÿ      G  ÿ        G        G          G        G           G          G  	      G  	        G        G        G          G        G          G        G          G        G        G  "      G  #      G  &      G  '      G  (      G  )      G  *      G  *        G  +      G  +        G  ,      G  -      G  /      G  0      G  3      G  4      G  5      G  6      G  7      G  7        G  8      G  8        G  9      G  <      G  <        G  >      G  @        G  F      G  I      G  J      G  P      G  Q      G  R      G  X      G  Y      G  Z      G  ^      G  _      G  _        G  b      G  n      G  p      G  q      G  s      G  t      G  v         G  x     H  x         H  x            H  x      #       G  z  !      G  z  "       G  €      G  €         G  ‚      G  „      G  †      G  ‡      G        G  	      G         G        G        G        G        G        G  !      G  '      G  ,      G  2      G  E      G  K      G  „      G  Š      G  Ã      G  É      G        G        G  A      G  G      G  €      G  †      G  Æ      G  Ì      G  Ñ      G  ×      G  »           !                              
           '    	 4                              5   4      6       5   ;  6   7       +     ;     €=+     =         E           +  E   F       +     I   ÿ ?+  E   K      +     N   ÿ ;+     U     C+     W      ?+  E   \      +     _      C+     a      @+  E   c      +     j     €?+     p     €;+     u     €7+     x      <+     ˆ     şB,     ´   =   =   +     ¹      =+     í      @+     7    À?  ß           ş        ;  ş  ÿ                 ;                  
   ;                 
   ;         ;    	     ;         ;         ;                     ;    *     ;    +     ;    7     ;    8        ;     ß  ;  ;  <     ;  ş  @     ;    _       c  '         f        ;    v       w  
        x  w     y     x  ;  y  z       {         +  {  |         }     w  ;    €     ,  
   ¼  W   W   W   W   ,     ½  ;   =   +     ¾     >,     ¿  ¾  =   +     À    @>,     Á  À  =   +     Â    €>,     Ã  Â  =   +     Ä    à>,     Å  Ä  =   ,     Æ  j   j   ,     Ç  W   =   +     È    ?,     É  È  =   +     Ê     ?,     Ë  Ê  =   +     Ì    0?,     Í  Ì  =   +     Î     >,     Ï  Î  =   +     Ğ    À>,     Ñ  Ğ  =   +     Ò    @?,     Ó  Ò  =   +     Ô    €¿6               ø     =         >  ÿ    =  
       >      =  
       =  
     	  Q            ¸  '       =   ÷  –      ú    ‘  –  ø  ‘       Ÿ          ¾  '      Ÿ  W   ÷  ´      ú     ¡  ´  ø  ¡  =  5     7   X  
   	    ´      =     
   Ñ  	  U     
   Ó  Ñ  ¼    
   Ô        Ó  Q     Ö  Ô          ×  Ö  _   …     Ø  ×  a   Q     Ú  Ô     …     Û  Ú  x        Ü        Û       İ  Ø  Ü       à  Ú  _   Q     â  Ô     …     ã  â  p        ä  à  ã  Q     æ  Ô      …     ç  æ  u        è  ä  ç  …     é  è  x        ê  j   é  ¸  '   í  Ö  _   ÷  ó      ú  í  î  ğ  ø  î  ù  ó  ø  ğ  ƒ     ò  Ô  é  ù  ó  ø  ó  õ       ê  î  ò  ğ  ƒ     ö  İ  ˆ        ÷        ö  …     ø    ÷  ´  '   ú  İ  =   ©     ü  ú  =   ø         Ÿ  W                           W   …         ü  P       ¹     =  5      7   X  
             =   Q             …         U            W                  Q            º  '       =   =  5     7            ½  X  
            =   º  '       W   ÷  Ç      ú       Ç  ø     =  5     7            ¿  X  
            =   =  5   !  7        &    Á  X  
   '  !  &     =   =  5   ,  7        1    Ã  X  
   2  ,  1     =   º  '   )    í   ÷  Æ      ú  )  *  S  ø  *  ÷  =      ú    ,  :  ø  ,  Q     .        Q     0            1  .  0       7  1  a   ƒ     8  7  j        9        8  ƒ     :  j   9  Q     4            7  4  0       >  7  a   ƒ     ?  >  j        @        ?  ƒ     A  j   @  P     9  :  A  ù  =  ø  :  O     <             ù  =  ø  =  õ     ’  9  ,  <  :       B     +   ’  ´   Æ  Q     F  B      P  
   G  F  F  F  F    
   H     .       G    
   N     .   '  2  G  Q     P  B     P  
   Q  P  P  P  P    
   R     .   H  N  Q  ù  Æ  ø  S  =  5   E  7        J    Å  X  
   K  E  J     =     
   U  K  U     
   W  U  ¼    
   X        W  Q     Z  X          [  Z  _   …     \  [  a   Q     ^  X     …     _  ^  x        `        _       a  \  `       d  ^  _   Q     f  X     …     g  f  p        h  d  g  Q     j  X      …     k  j  u        l  h  k  …     m  l  x        n  j   m  ¸  '   q  Z  _   ÷  w      ú  q  r  t  ø  r  ù  w  ø  t  ƒ     v  Ô  m  ù  w  ø  w  õ     ‚  n  r  v  t  ƒ     z  a  ˆ        {        z  …     |  ‚  {  ´  '   ~  a  =   ©     €  ~  =   |  =  5   „  7        ‰    Ç  X  
   Š  „  ‰     =     
   ”  Š  U     
   –  ”  ¼    
   —        –  Q     ™  —          š  ™  _   …     ›  š  a   Q       —     …         x        Ÿ                  ›  Ÿ       £    _   Q     ¥  —     …     ¦  ¥  p        §  £  ¦  Q     ©  —      …     ª  ©  u        «  §  ª  …     ¬  «  x        ­  j   ¬  ¸  '   °  ™  _   ÷  ¶      ú  °  ±  ³  ø  ±  ù  ¶  ø  ³  ƒ     µ  Ô  ¬  ù  ¶  ø  ¶  õ     ƒ  ­  ±  µ  ³  ƒ     ¹     ˆ        º        ¹  …     »  ƒ  º  ´  '   ½     =   ©     ¿  ½  =   »  P     Z  €  ¿  =  5   Ã  7        È    É  X  
   É  Ã  È     =     
   Ó  É  U     
   Õ  Ó  ¼    
   Ö        Õ  Q     Ø  Ö          Ù  Ø  _   …     Ú  Ù  a   Q     Ü  Ö     …     İ  Ü  x        Ş        İ       ß  Ú  Ş       â  Ü  _   Q     ä  Ö     …     å  ä  p        æ  â  å  Q     è  Ö      …     é  è  u        ê  æ  é  …     ë  ê  x        ì  j   ë  ¸  '   ï  Ø  _   ÷  õ      ú  ï  ğ  ò  ø  ğ  ù  õ  ø  ò  ƒ     ô  Ô  ë  ù  õ  ø  õ  õ     „  ì  ğ  ô  ò  ƒ     ø  ß  ˆ        ù        ø  …     ú  „  ù  ´  '   ü  ß  =   ©     ş  ü  =   ú  ¸  '   _    7  ÷        ú  _  `  g  ø  `  O     b             ”     d  b  Z       f  d  ş  ù    ø  g  =  5     7            Ë  X  
            =     
       U     
       ¼    
             Q                     _   …         a   Q            …         x                                  !    _   Q     #       …     $  #  p        %  !  $  Q     '        …     (  '  u        )  %  (  …     *  )  x        +  j   *  ¸  '   .    _   ÷  4      ú  .  /  1  ø  /  ù  4  ø  1  ƒ     3  Ô  *  ù  4  ø  4  õ     …  +  /  3  1  ƒ     7    ˆ        8        7  …     9  …  8  ´  '   ;    =   ©     =  ;  =   9  P     l  ş  =  =  5   A  7        F    Í  X  
   G  A  F     =     
   Q  G  U     
   S  Q  ¼    
   T        S  Q     V  T          W  V  _   …     X  W  a   Q     Z  T     …     [  Z  x        \        [       ]  X  \       `  Z  _   Q     b  T     …     c  b  p        d  `  c  Q     f  T      …     g  f  u        h  d  g  …     i  h  x        j  j   i  ¸  '   m  V  _   ÷  s      ú  m  n  p  ø  n  ù  s  ø  p  ƒ     r  Ô  i  ù  s  ø  s  õ     †  j  n  r  p  ƒ     v  ]  ˆ        w        v  …     x  †  w  ´  '   z  ]  =   ©     |  z  =   x  =  5   €  7        …    Ó  X  
   †  €  …     =     
     †  U     
   ’    ¼    
   “        ’  Q     •  “          –  •  _   …     —  –  a   Q     ™  “     …     š  ™  x        ›        š       œ  —  ›       Ÿ  ™  _   Q     ¡  “     …     ¢  ¡  p        £  Ÿ  ¢  Q     ¥  “      …     ¦  ¥  u        §  £  ¦  …     ¨  §  x        ©  j   ¨  ¸  '   ¬  •  _   ÷  ²      ú  ¬  ­  ¯  ø  ­  ù  ²  ø  ¯  ƒ     ±  Ô  ¨  ù  ²  ø  ²  õ     ‡  ©  ­  ±  ¯  ƒ     µ  œ  ˆ        ¶        µ  …     ·  ‡  ¶  ´  '   ¹  œ  =   ©     »  ¹  =   ·  P     s  |  »  O     u             ƒ     w  u  Z  …     z  w  l  O     |  w  w         …     ~  |  s         z  ~       €     B     ù    ø    õ     ˆ  f  `  €  ²  ÷  Œ      ú    ƒ  ‰  ø  ƒ  Q     †            ‡  ˆ  †       ¿  ‡  a   ƒ     À  ¿  j        Á        À  ƒ     Â  j   Á  ù  Œ  ø  ‰       ‹     +   ˆ  =   j   ù  Œ  ø  Œ  õ     ‰  Â  ƒ  ‹  ‰  =  5   Æ  7        Ë    Ï  X  
   Ì  Æ  Ë     =   =  5   Ñ  7        Ö    Ñ  X  
   ×  Ñ  Ö     =   Q     Ü  Ì      …     İ  Ü  I   Q     ß  Ì     …     à  ß  N        á  İ  à  Q     å  Ì     …     æ  å  I   Q     è  Ì     …     é  è  N        ê  æ  é  Q     î  ×      …     ï  î  I   Q     ñ  ×     …     ò  ñ  N        ó  ï  ò  Q     ÷  ×     …     ø  ÷  I   Q     ú  ×     …     û  ú  N        ü  ø  û  ¼  '     ê  á  ÷        ú        ø              0   ê  ‰  ù    ø    ƒ     
  ‰  á  ƒ       ê  á  ˆ       
              +     =   j   ù    ø    õ     Š          P  
   ¤  Š  Š  Š  Š    
   ¥     .       ¤  ¾  '   ¨  ‰  ê  ÷  ´      ú  ¨  ©  ²  ø  ©  ¼  '     ó  ê  ÷  %      ú        ø              0   ó  ‰  ù  %  ø    ƒ       ‰  ê  ƒ     "  ó  ê  ˆ     #    "       $     +   #  =   j   ù  %  ø  %  õ     Œ      $    P  
   °  Œ  Œ  Œ  Œ    
   ±     .     '  °  ù  ´  ø  ²  ù  ´  ø  ´  õ  
     ±  %  ¥  ²  ¾  '   ¸  ‰  ó  ÷  Ä      ú  ¸  ¹  Â  ø  ¹  ¼  '   ,  ü  ó  ÷  :      ú  ,  -  1  ø  -       0     0   ü  ‰  ù  :  ø  1  ƒ     4  ‰  ó  ƒ     7  ü  ó  ˆ     8  4  7       9     +   8  =   j   ù  :  ø  :  õ       0  -  9  1  P  
   À            
   Á     .   '  2  À  ù  Ä  ø  Â  ù  Ä  ø  Ä  õ  
   ‘  Á  :    Â  ù  Æ  ø  Æ  õ  
   ”  R  =  ‘  Ä  ù  Ç  ø  Ç  õ  
   “    ó  ”  Æ  Q     ¥       Q     §  “          ¨     %   ¥  §  O  ß  ª  “  “              ß  ®  ª  j   Q     °  ®      Q     ±  ®     Q     ²  ®     P  
   ³  °  ±  ²  ¨  ù  ´  ø  ´  õ  
   ¦    ‘  ³  Ç  R  
   ~  =        ù  –  ø  –  õ  
   º       ~  ´  õ  
   ¹       ¦  ´  >    º  O  ß    ¹  ¹            Q       ¹       ß        Q             Q            Q            P  
             >      =  
       O  ß                  A     !    \   =     "  !    ß  #    "  Q     &  #      Q     '  #     Q     (  #     P  
   )  &  '  (  "  >    )  =  
   ,  +  O  ß  -  ,  ,            A     .  +  \   =     /  .    ß  0  -  /  Q     3  0      Q     4  0     Q     5  0     P  
   6  3  4  5  /  >  *  6  =  
   9  8  >  7  9  A     =  <  c   =     >  =  ¸  '   ?  >  =   ÷  D      ú  ?  C  K  ø  C  A     E  <  K   =     F  E       I  >  P     J  F  I  ù  D  ø  K  ù  D  ø  D  õ     »  J  C  ´   K  >  @  »  A     O  <  F   =     P  O       Q     0   7  P  ƒ     R  j   Q       X     0   í   P  ƒ     Y  j   X  …     Z  Q  Y  P  ß  ^  R  Z  X  =  ß  b  <  P  c  d  ?  ?  ?  ©  ß  e  d  ^  b  A  f  g  _  F   Q     h  e      >  g  h  A  f  i  _  K   Q     j  e     >  i  j  A  f  k  _  c   Q     l  e     >  k  l  =     n  g  =     p  i  …     q  n  p  =     s  k  …     t  q  s  A  f  u  _  \   >  u  t  A  }  ~  z  |  =  w    ~  A       €  F   =     ‚    A     ƒ  €  K   =     „  ƒ  A     …  €  c   =     †  …  P  
   ‡  ‚  „  †  j   ‘  
   ˆ    ‡  >  v  ˆ  ı  8   
×f
Ğf#     ¹                GLSL.std.450                     main    í          9  \  d  q               Œ        main      5   font_effects      í  var_decoration      var_effect      var_face_color      texture_sampler     var_texcoord0       var_sdf_params    9  var_layer_mask    \  out_fragColor     d  var_outline_color     q  var_shadow_color    G  5       G  5   !       G  5   "       G  í        G           G        G          G        G        G    !      G    "      G        G        G          G        G        G        G        G        G          G        G        G         G  #      G  '      G  +      G  .      G  /      G  1      G  4      G  6      G  7      G  9      G  9        G  ;      G  ?      G  B      G  D      G  H      G  K      G  M      G  Q      G  V      G  Z      G  \         G  a      G  d      G  d        G  e      G  f      G  h      G  i      G  l      G  m      G  n      G  q      G  q        G  r      G  s      G  u      G  v      G  y      G  z      G  |      G  }      G  ~      G  ò      G  ó      G  ê      G  ğ      G  õ      G  û      G         G        G        G        G        G        G  /      G  5      G  n      G  t      G  ­      G  ³      G  ì      G  ò      G  +      G  1      G  j      G  p      G  °      G  ¶      G  »      G  Á           !                              
           '    	 2                              3   2      4       3   ;  4   5       +     9     €=+     ;         C           +  C   D       +     G   ÿ ?+  C   I      +     L   ÿ ;+     S     C+     U      ?+  C   Z      +     ]      C+     _      @+  C   a      +     h     €?+     n     €;+     s     €7+     v      <+     †     şB,     ²   ;   ;   +     ·      =+     ë      @+     5    À?  İ           ì        ;  ì  í        î                
   ;         ;         ;  4         ;  ì       ;         +     %     ?;    9        [     
   ;  [  \     ;    d     ;    q     ,  
      U   U   U   U   ,     ¡  9   ;   +     ¢     >,     £  ¢  ;   +     ¤    @>,     ¥  ¤  ;   +     ¦    €>,     §  ¦  ;   +     ¨    à>,     ©  ¨  ;   ,     ª  h   h   ,     «  U   ;   +     ¬    ?,     ­  ¬  ;   +     ®     ?,     ¯  ®  ;   +     °    0?,     ±  °  ;   +     ²     >,     ³  ²  ;   +     ´    À>,     µ  ´  ;   +     ¶    @?,     ·  ¶  ;   +     ¸    €¿6               ø     =  
       =  
       Q     ˆ            ‰        ˆ  ¾  '   Š  ‰  U   ÷        ú  Š  ‹    ø  ‹  =  3   ò  5   W  
   ó  ò  ²     
   »  ó  S     
   ½  »       
   ¾        ½  Q     À  ¾          Á  À  ]   …     Â  Á  _   Q     Ä  ¾     …     Å  Ä  v        Æ        Å       Ç  Â  Æ       Ê  Ä  ]   Q     Ì  ¾     …     Í  Ì  n        Î  Ê  Í  Q     Ğ  ¾      …     Ñ  Ğ  s        Ò  Î  Ñ  …     Ó  Ò  v        Ô  h   Ó  ¸  '   ×  À  ]   ÷  İ      ú  ×  Ø  Ú  ø  Ø  ù  İ  ø  Ú  ƒ     Ü  ¸  Ó  ù  İ  ø  İ  õ     y  Ô  Ø  Ü  Ú  ƒ     à  Ç  †        á        à  …     â  y  á  ´  '   ä  Ç  ;   ©     æ  ä  ;   â       ö  ‰  U        ÷        ö       ø  ÷  U   …     ú  ø  æ  P     û  ·   ú  =  3   ê  5   W  
   ğ  ê  û  Q     ÿ  ğ      …        ÿ  S             U                  Q       ğ     º  '       ;   =  3   õ  5        ú  û  ¡  W  
   û  õ  ú  º  '   	    U   ÷  ±      ú  	  
  ±  ø  
  =  3      5          û  £  W  
          =  3     5          û  ¥  W  
         =  3     5          û  §  W  
         º  '       ë   ÷  °      ú      =  ø    ÷  '      ú      $  ø    Q             Q                            !    _   ƒ     "  !  h        #        "  ƒ     $  h   #  Q                 !           (  !  _   ƒ     )  (  h        *        )  ƒ     +  h   *  P     #  $  +  ù  '  ø  $  O     &             ù  '  ø  '  õ     Š  #    &  $       ,     +   Š  ²   ª  Q     0  ,      P  
   1  0  0  0  0    
   2     .   û    1    
   8     .       1  Q     :  ,     P  
   ;  :  :  :  :    
   <     .   2  8  ;  ù  °  ø  =  =  3   /  5        4  û  ©  W  
   5  /  4    
   ?  5  S     
   A  ?       
   B        A  Q     D  B          E  D  ]   …     F  E  _   Q     H  B     …     I  H  v        J        I       K  F  J       N  H  ]   Q     P  B     …     Q  P  n        R  N  Q  Q     T  B      …     U  T  s        V  R  U  …     W  V  v        X  h   W  ¸  '   [  D  ]   ÷  a      ú  [  \  ^  ø  \  ù  a  ø  ^  ƒ     `  ¸  W  ù  a  ø  a  õ     z  X  \  `  ^  ƒ     d  K  †        e        d  …     f  z  e  ´  '   h  K  ;   ©     j  h  ;   f  =  3   n  5        s  û  «  W  
   t  n  s    
   ~  t  S     
   €  ~       
           €  Q     ƒ            „  ƒ  ]   …     …  „  _   Q     ‡       …     ˆ  ‡  v        ‰        ˆ       Š  …  ‰         ‡  ]   Q            …         n        ‘      Q     “        …     ”  “  s        •  ‘  ”  …     –  •  v        —  h   –  ¸  '   š  ƒ  ]   ÷         ú  š  ›    ø  ›  ù     ø    ƒ     Ÿ  ¸  –  ù     ø     õ     {  —  ›  Ÿ    ƒ     £  Š  †        ¤        £  …     ¥  {  ¤  ´  '   §  Š  ;   ©     ©  §  ;   ¥  P     D  j  ©  =  3   ­  5        ²  û  ­  W  
   ³  ­  ²    
   ½  ³  S     
   ¿  ½       
   À        ¿  Q     Â  À          Ã  Â  ]   …     Ä  Ã  _   Q     Æ  À     …     Ç  Æ  v        È        Ç       É  Ä  È       Ì  Æ  ]   Q     Î  À     …     Ï  Î  n        Ğ  Ì  Ï  Q     Ò  À      …     Ó  Ò  s        Ô  Ğ  Ó  …     Õ  Ô  v        Ö  h   Õ  ¸  '   Ù  Â  ]   ÷  ß      ú  Ù  Ú  Ü  ø  Ú  ù  ß  ø  Ü  ƒ     Ş  ¸  Õ  ù  ß  ø  ß  õ     |  Ö  Ú  Ş  Ü  ƒ     â  É  †        ã        â  …     ä  |  ã  ´  '   æ  É  ;   ©     è  æ  ;   ä  ¸  '   I    5  ÷  k      ú  I  J  Q  ø  J  O     L             ”     N  L  D       P  N  è  ù  k  ø  Q  =  3   ì  5        ñ  û  ¯  W  
   ò  ì  ñ    
   ü  ò  S     
   ş  ü       
   ÿ        ş  Q       ÿ              ]   …         _   Q       ÿ     …         v                                      ]   Q       ÿ     …         n              Q       ÿ      …         s              …         v          h     ¸  '       ]   ÷        ú        ø    ù    ø    ƒ       ¸    ù    ø    õ     }          ƒ     !    †        "        !  …     #  }  "  ´  '   %    ;   ©     '  %  ;   #  P     V  è  '  =  3   +  5        0  û  ±  W  
   1  +  0    
   ;  1  S     
   =  ;       
   >        =  Q     @  >          A  @  ]   …     B  A  _   Q     D  >     …     E  D  v        F        E       G  B  F       J  D  ]   Q     L  >     …     M  L  n        N  J  M  Q     P  >      …     Q  P  s        R  N  Q  …     S  R  v        T  h   S  ¸  '   W  @  ]   ÷  ]      ú  W  X  Z  ø  X  ù  ]  ø  Z  ƒ     \  ¸  S  ù  ]  ø  ]  õ     ~  T  X  \  Z  ƒ     `  G  †        a        `  …     b  ~  a  ´  '   d  G  ;   ©     f  d  ;   b  =  3   j  5        o  û  ·  W  
   p  j  o    
   z  p  S     
   |  z       
   }        |  Q       }          €    ]   …       €  _   Q     ƒ  }     …     „  ƒ  v        …        „       †    …       ‰  ƒ  ]   Q     ‹  }     …     Œ  ‹  n          ‰  Œ  Q       }      …         s        ‘      …     ’  ‘  v        “  h   ’  ¸  '   –    ]   ÷  œ      ú  –  —  ™  ø  —  ù  œ  ø  ™  ƒ     ›  ¸  ’  ù  œ  ø  œ  õ       “  —  ›  ™  ƒ     Ÿ  †  †                 Ÿ  …     ¡       ´  '   £  †  ;   ©     ¥  £  ;   ¡  P     ]  f  ¥  O     _             ƒ     a  _  D  …     d  a  V  O     f  a  a         …     h  f  ]       i  d  h       j     B   i  ù  k  ø  k  õ     €  P  J  j  œ  ÷  v      ú    m  s  ø  m  Q     p            q  €  p       ©  q  _   ƒ     ª  ©  h        «        ª  ƒ     ¬  h   «  ù  v  ø  s       u     +   €  ;   h   ù  v  ø  v  õ       ¬  m  u  s  =  3   °  5        µ  û  ³  W  
   ¶  °  µ  =  3   »  5        À  û  µ  W  
   Á  »  À  Q     Æ  ¶      …     Ç  Æ  G   Q     É  ¶     …     Ê  É  L        Ë  Ç  Ê  Q     Ï  ¶     …     Ğ  Ï  G   Q     Ò  ¶     …     Ó  Ò  L        Ô  Ğ  Ó  Q     Ø  Á      …     Ù  Ø  G   Q     Û  Á     …     Ü  Û  L        İ  Ù  Ü  Q     á  Á     …     â  á  G   Q     ä  Á     …     å  ä  L        æ  â  å  ¼  '   ì  Ô  Ë  ÷  ú      ú  ì  í  ñ  ø  í       ğ     0   Ô    ù  ú  ø  ñ  ƒ     ô    Ë  ƒ     ÷  Ô  Ë  ˆ     ø  ô  ÷       ù     +   ø  ;   h   ù  ú  ø  ú  õ     ‚  ğ  í  ù  ñ  P  
     ‚  ‚  ‚  ‚    
        .   û      ¾  '   ’    Ô  ÷        ú  ’  “  œ  ø  “  ¼  '     İ  Ô  ÷        ú        ø              0   İ    ù    ø    ƒ     	    Ô  ƒ       İ  Ô  ˆ       	              +     ;   h   ù    ø    õ     „          P  
   š  „  „  „  „    
   ›     .       š  ù    ø  œ  ù    ø    õ  
   …  ›      œ  ¾  '   ¢    İ  ÷  ®      ú  ¢  £  ¬  ø  £  ¼  '     æ  İ  ÷  $      ú        ø              0   æ    ù  $  ø    ƒ         İ  ƒ     !  æ  İ  ˆ     "    !       #     +   "  ;   h   ù  $  ø  $  õ     ˆ      #    P  
   ª  ˆ  ˆ  ˆ  ˆ    
   «     .       ª  ù  ®  ø  ¬  ù  ®  ø  ®  õ  
   ‰  «  $  …  ¬  ù  °  ø  °  õ  
   Œ  <  '  ‰  ®  ù  ±  ø  ±  õ  
   ‹  û  İ  Œ  °  Q            Q     ‘  ‹          ’     %     ‘  O  İ  ”  ‹  ‹              İ  ˜  ”  ’  Q     š  ˜      Q     ›  ˜     Q     œ  ˜     P  
     š  ›  œ  ’  ù    ø    õ  
            ±  =  3       =         W  
         Q             Q            A  î      D   =         A  î      I   =         A  î      a   =          A  î  "    Z   =     #  "       '     0   %  #       +     .       '  ƒ     .  #  5  …     /  .  _        1     .   #  /  '       4        1  ƒ     6  h   '  …     7  4  6  A  î  :  9  Z   =     ;  :  ƒ     ?            B            D     1   ?  B    ƒ     H            K            M     1   H  K    ƒ     Q  1          V     1   Q  B  +       Z     .   V  M  7    
   _    D  A  î  `  9  D   =     a  `    
   b  _  a  =  
   e  d    
   f  e  M  A  î  g  9  I   =     h  g    
   i  f  h  …     l  D  ;  ƒ     m  h   l    
   n  i  m    
   o  b  n  =  
   r  q    
   s  r  Z  A  î  t  9  a   =     u  t    
   v  s  u       y  M  D       z     %   h   y  …     |  z  ;  ƒ     }  h   |    
   ~  v  }    
     o  ~  A  î  )  í  I   =     *  )  º  '   +  *  ;   ÷  5      ú  +  ,  4  ø  ,  A  î  /  í  D   =     0  /       1     
   0       2     0   *  1  ƒ     3  h   2  ù  5  ø  4  ù  5  ø  5  õ     Ÿ  3  ,  h   4    
       Ÿ  >  \    ı  8  
Àm
”m#pragma clang diagnostic ignored "-Wmissing-prototypes"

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
    constant vs_uniforms* m_634 [[id(2)]];
};

struct main0_out
{
    float4 var_effect [[user(locn0)]];
    float2 var_texcoord0 [[user(locn1)]];
    float4 var_face_color [[user(locn2)]];
    float4 var_outline_color [[user(locn3)]];
    float4 var_shadow_color [[user(locn4)]];
    float4 var_sdf_params [[user(locn5)]];
    float4 var_layer_mask [[user(locn6)]];
    float2 var_decoration [[user(locn7)]];
    float4 gl_Position [[position]];
};

struct main0_in
{
    float4 position [[attribute(0)]];
    float2 texcoord0 [[attribute(1)]];
    float4 sdf_params [[attribute(2)]];
    float4 face_color [[attribute(3)]];
    float4 outline_color [[attribute(4)]];
    float4 shadow_color [[attribute(5)]];
    float3 layer_mask [[attribute(6)]];
    float4 effect [[attribute(7)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant spvDescriptorSetBuffer0& spvDescriptorSet0 [[buffer(0)]])
{
    main0_out out = {};
    out.var_texcoord0 = in.texcoord0;
    out.var_effect = in.effect;
    float4 _523 = out.var_effect;
    float4 _1721;
    float4 _1722;
    if (_523.z < 0.0)
    {
        float _671 = abs(_523.z);
        float4 _1702;
        if (_671 >= 0.5)
        {
            float4 _980 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, float2(0.0), level(0.0)) * 255.0) + float4(0.5));
            float _982 = _980.w;
            float _986 = _980.z;
            float _989 = (mod(_982, 128.0) * 2.0) + floor(_986 * 0.0078125);
            float _1001 = ((mod(_986, 128.0) + (_980.y * 0.00390625)) + (_980.x * 1.52587890625e-05)) * 0.0078125;
            float _1665;
            if (_982 < 128.0)
            {
                _1665 = 1.0 + _1001;
            }
            else
            {
                _1665 = (-1.0) - _1001;
            }
            float2 _785 = float2(0.03125, (floor(_671 + 0.5) + 0.5) * ((_989 == 0.0) ? 0.0 : (_1665 * exp2(_989 - 127.0))));
            float4 _1030 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, _785, level(0.0));
            float _792 = floor((_1030.x * 255.0) + 0.5);
            bool _795 = _1030.z > 0.0;
            float4 _1041 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.0625, 0.0)), level(0.0));
            float4 _1683;
            if (_792 > 0.5)
            {
                float4 _1052 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.125, 0.0)), level(0.0));
                float4 _1063 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.1875, 0.0)), level(0.0));
                float4 _1074 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.25, 0.0)), level(0.0));
                float4 _1684;
                if (_792 > 2.5)
                {
                    float2 _1682;
                    if (_795)
                    {
                        _1682 = float2(1.0 - abs(mod(_523.x + _523.w, 2.0) - 1.0), 1.0 - abs(mod(_523.y + _523.w, 2.0) - 1.0));
                    }
                    else
                    {
                        _1682 = _523.xy;
                    }
                    float2 _834 = fast::clamp(_1682, float2(0.0), float2(1.0));
                    float4 _839 = float4(_834.x);
                    _1684 = mix(mix(_1041, _1052, _839), mix(_1063, _1074, _839), float4(_834.y));
                }
                else
                {
                    float4 _1112 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.4375, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1114 = _1112.w;
                    float _1118 = _1112.z;
                    float _1121 = (mod(_1114, 128.0) * 2.0) + floor(_1118 * 0.0078125);
                    float _1133 = ((mod(_1118, 128.0) + (_1112.y * 0.00390625)) + (_1112.x * 1.52587890625e-05)) * 0.0078125;
                    float _1666;
                    if (_1114 < 128.0)
                    {
                        _1666 = 1.0 + _1133;
                    }
                    else
                    {
                        _1666 = (-1.0) - _1133;
                    }
                    float4 _1175 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.5, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1177 = _1175.w;
                    float _1181 = _1175.z;
                    float _1184 = (mod(_1177, 128.0) * 2.0) + floor(_1181 * 0.0078125);
                    float _1196 = ((mod(_1181, 128.0) + (_1175.y * 0.00390625)) + (_1175.x * 1.52587890625e-05)) * 0.0078125;
                    float _1667;
                    if (_1177 < 128.0)
                    {
                        _1667 = 1.0 + _1196;
                    }
                    else
                    {
                        _1667 = (-1.0) - _1196;
                    }
                    float2 _858 = float2((_1121 == 0.0) ? 0.0 : (_1666 * exp2(_1121 - 127.0)), (_1184 == 0.0) ? 0.0 : (_1667 * exp2(_1184 - 127.0)));
                    float4 _1238 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.5625, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                    float _1240 = _1238.w;
                    float _1244 = _1238.z;
                    float _1247 = (mod(_1240, 128.0) * 2.0) + floor(_1244 * 0.0078125);
                    float _1259 = ((mod(_1244, 128.0) + (_1238.y * 0.00390625)) + (_1238.x * 1.52587890625e-05)) * 0.0078125;
                    float _1668;
                    if (_1240 < 128.0)
                    {
                        _1668 = 1.0 + _1259;
                    }
                    else
                    {
                        _1668 = (-1.0) - _1259;
                    }
                    float _1278 = (_1247 == 0.0) ? 0.0 : (_1668 * exp2(_1247 - 127.0));
                    float _1672;
                    if (_792 < 1.5)
                    {
                        _1672 = dot(_523.xy, _858) + _1278;
                    }
                    else
                    {
                        float4 _1301 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.625, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1303 = _1301.w;
                        float _1307 = _1301.z;
                        float _1310 = (mod(_1303, 128.0) * 2.0) + floor(_1307 * 0.0078125);
                        float _1322 = ((mod(_1307, 128.0) + (_1301.y * 0.00390625)) + (_1301.x * 1.52587890625e-05)) * 0.0078125;
                        float _1669;
                        if (_1303 < 128.0)
                        {
                            _1669 = 1.0 + _1322;
                        }
                        else
                        {
                            _1669 = (-1.0) - _1322;
                        }
                        float4 _1364 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.6875, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1366 = _1364.w;
                        float _1370 = _1364.z;
                        float _1373 = (mod(_1366, 128.0) * 2.0) + floor(_1370 * 0.0078125);
                        float _1385 = ((mod(_1370, 128.0) + (_1364.y * 0.00390625)) + (_1364.x * 1.52587890625e-05)) * 0.0078125;
                        float _1670;
                        if (_1366 < 128.0)
                        {
                            _1670 = 1.0 + _1385;
                        }
                        else
                        {
                            _1670 = (-1.0) - _1385;
                        }
                        float4 _1427 = floor((spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.75, 0.0)), level(0.0)) * 255.0) + float4(0.5));
                        float _1429 = _1427.w;
                        float _1433 = _1427.z;
                        float _1436 = (mod(_1429, 128.0) * 2.0) + floor(_1433 * 0.0078125);
                        float _1448 = ((mod(_1433, 128.0) + (_1427.y * 0.00390625)) + (_1427.x * 1.52587890625e-05)) * 0.0078125;
                        float _1671;
                        if (_1429 < 128.0)
                        {
                            _1671 = 1.0 + _1448;
                        }
                        else
                        {
                            _1671 = (-1.0) - _1448;
                        }
                        float2 _887 = _523.xy - _858;
                        _1672 = length((_887 * float2(_1278, (_1310 == 0.0) ? 0.0 : (_1669 * exp2(_1310 - 127.0)))) + (_887.yx * float2((_1373 == 0.0) ? 0.0 : (_1670 * exp2(_1373 - 127.0)), (_1436 == 0.0) ? 0.0 : (_1671 * exp2(_1436 - 127.0)))));
                    }
                    float _1673;
                    if (_795)
                    {
                        _1673 = 1.0 - abs(mod(_1672 + _523.w, 2.0) - 1.0);
                    }
                    else
                    {
                        _1673 = fast::clamp(_1672, 0.0, 1.0);
                    }
                    float4 _1484 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.3125, 0.0)), level(0.0));
                    float4 _1495 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_785 + float2(0.375, 0.0)), level(0.0));
                    float _1505 = (_1484.x * 0.996108949184417724609375) + (_1484.y * 0.00389105058275163173675537109375);
                    float _1514 = (_1484.z * 0.996108949184417724609375) + (_1484.w * 0.00389105058275163173675537109375);
                    float _1523 = (_1495.x * 0.996108949184417724609375) + (_1495.y * 0.00389105058275163173675537109375);
                    float _1532 = (_1495.z * 0.996108949184417724609375) + (_1495.w * 0.00389105058275163173675537109375);
                    float _1674;
                    if (_1514 <= _1505)
                    {
                        _1674 = step(_1514, _1673);
                    }
                    else
                    {
                        _1674 = fast::clamp((_1673 - _1505) / (_1514 - _1505), 0.0, 1.0);
                    }
                    float4 _1677;
                    if (_1673 >= _1514)
                    {
                        float _1676;
                        if (_1523 <= _1514)
                        {
                            _1676 = step(_1523, _1673);
                        }
                        else
                        {
                            _1676 = fast::clamp((_1673 - _1514) / (_1523 - _1514), 0.0, 1.0);
                        }
                        _1677 = mix(_1052, _1063, float4(_1676));
                    }
                    else
                    {
                        _1677 = mix(_1041, _1052, float4(_1674));
                    }
                    float4 _1681;
                    if (_1673 >= _1523)
                    {
                        float _1680;
                        if (_1532 <= _1523)
                        {
                            _1680 = step(_1532, _1673);
                        }
                        else
                        {
                            _1680 = fast::clamp((_1673 - _1523) / (_1532 - _1523), 0.0, 1.0);
                        }
                        _1681 = mix(_1063, _1074, float4(_1680));
                    }
                    else
                    {
                        _1681 = _1677;
                    }
                    _1684 = _1681;
                }
                _1683 = _1684;
            }
            else
            {
                _1683 = _1041;
            }
            _1702 = float4(_1683.xyz * 1.0, fast::min(in.face_color.w, _1683.w));
        }
        else
        {
            _1702 = in.face_color;
        }
        float4 _1662 = _523;
        _1662.z = 0.0;
        _1722 = _1662;
        _1721 = _1702;
    }
    else
    {
        _1722 = _523;
        _1721 = in.face_color;
    }
    out.var_effect = _1722;
    out.var_face_color = float4(_1721.xyz * _1721.w, _1721.w);
    out.var_outline_color = float4(in.outline_color.xyz * in.outline_color.w, in.outline_color.w);
    out.var_shadow_color = float4(in.shadow_color.xyz * in.shadow_color.w, in.shadow_color.w);
    out.var_sdf_params = in.sdf_params;
    bool _575 = in.layer_mask.z < 0.0;
    float2 _1723;
    if (_575)
    {
        _1723 = float2(in.layer_mask.y, -in.layer_mask.z);
    }
    else
    {
        _1723 = float2(0.0);
    }
    out.var_decoration = _1723;
    float _593 = step(1.5, in.layer_mask.x);
    float _600 = step(2.5, in.layer_mask.x);
    float3 _613 = select(in.layer_mask, float3(1.0 - _593, _593 * (1.0 - _600), _600), bool3(_575));
    out.var_layer_mask.x = _613.x;
    out.var_layer_mask.y = _613.y;
    out.var_layer_mask.z = _613.z;
    out.var_layer_mask.w = (out.var_layer_mask.x * out.var_layer_mask.y) * out.var_layer_mask.z;
    out.gl_Position = (*spvDescriptorSet0.m_634).view_proj * float4(in.position.x, in.position.y, in.position.z, 1.0);
    out.gl_Position.y = -(out.gl_Position.y);    // Invert Y-axis for Metal
    return out;
}

 	2óù–ïéÁğß#  2Œ¡ëğØ¬ÒæÓ    
öc
Êc#pragma clang diagnostic ignored "-Wmissing-prototypes"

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
    float4 var_sdf_params [[user(locn5)]];
    float4 var_layer_mask [[user(locn6)]];
    float2 var_decoration [[user(locn7)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant spvDescriptorSetBuffer0& spvDescriptorSet0 [[buffer(0)]], constant spvDescriptorSetBuffer1& spvDescriptorSet1 [[buffer(1)]])
{
    main0_out out = {};
    float _649 = abs(in.var_effect.z);
    float4 _1694;
    if (_649 >= 0.5)
    {
        float4 _755 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, float2(0.0));
        float4 _958 = floor((_755 * 255.0) + float4(0.5));
        float _960 = _958.w;
        float _964 = _958.z;
        float _967 = (mod(_960, 128.0) * 2.0) + floor(_964 * 0.0078125);
        float _979 = ((mod(_964, 128.0) + (_958.y * 0.00390625)) + (_958.x * 1.52587890625e-05)) * 0.0078125;
        float _1657;
        if (_960 < 128.0)
        {
            _1657 = 1.0 + _979;
        }
        else
        {
            _1657 = (-1.0) - _979;
        }
        float2 _763 = float2(0.03125, (floor(_649 + 0.5) + 0.5) * ((_967 == 0.0) ? 0.0 : (_1657 * exp2(_967 - 127.0))));
        float4 _1008 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, _763);
        float _770 = floor((_1008.x * 255.0) + 0.5);
        bool _773 = _1008.z > 0.0;
        float4 _1019 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.0625, 0.0)));
        float4 _1675;
        if (_770 > 0.5)
        {
            float4 _1030 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.125, 0.0)));
            float4 _1041 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.1875, 0.0)));
            float4 _1052 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.25, 0.0)));
            float4 _1676;
            if (_770 > 2.5)
            {
                float2 _1674;
                if (_773)
                {
                    _1674 = float2(1.0 - abs(mod(in.var_effect.x + in.var_effect.w, 2.0) - 1.0), 1.0 - abs(mod(in.var_effect.y + in.var_effect.w, 2.0) - 1.0));
                }
                else
                {
                    _1674 = in.var_effect.xy;
                }
                float2 _812 = fast::clamp(_1674, float2(0.0), float2(1.0));
                float4 _817 = float4(_812.x);
                _1676 = mix(mix(_1019, _1030, _817), mix(_1041, _1052, _817), float4(_812.y));
            }
            else
            {
                float4 _1077 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.4375, 0.0)));
                float4 _1090 = floor((_1077 * 255.0) + float4(0.5));
                float _1092 = _1090.w;
                float _1096 = _1090.z;
                float _1099 = (mod(_1092, 128.0) * 2.0) + floor(_1096 * 0.0078125);
                float _1111 = ((mod(_1096, 128.0) + (_1090.y * 0.00390625)) + (_1090.x * 1.52587890625e-05)) * 0.0078125;
                float _1658;
                if (_1092 < 128.0)
                {
                    _1658 = 1.0 + _1111;
                }
                else
                {
                    _1658 = (-1.0) - _1111;
                }
                float4 _1140 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.5, 0.0)));
                float4 _1153 = floor((_1140 * 255.0) + float4(0.5));
                float _1155 = _1153.w;
                float _1159 = _1153.z;
                float _1162 = (mod(_1155, 128.0) * 2.0) + floor(_1159 * 0.0078125);
                float _1174 = ((mod(_1159, 128.0) + (_1153.y * 0.00390625)) + (_1153.x * 1.52587890625e-05)) * 0.0078125;
                float _1659;
                if (_1155 < 128.0)
                {
                    _1659 = 1.0 + _1174;
                }
                else
                {
                    _1659 = (-1.0) - _1174;
                }
                float2 _836 = float2((_1099 == 0.0) ? 0.0 : (_1658 * exp2(_1099 - 127.0)), (_1162 == 0.0) ? 0.0 : (_1659 * exp2(_1162 - 127.0)));
                float4 _1203 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.5625, 0.0)));
                float4 _1216 = floor((_1203 * 255.0) + float4(0.5));
                float _1218 = _1216.w;
                float _1222 = _1216.z;
                float _1225 = (mod(_1218, 128.0) * 2.0) + floor(_1222 * 0.0078125);
                float _1237 = ((mod(_1222, 128.0) + (_1216.y * 0.00390625)) + (_1216.x * 1.52587890625e-05)) * 0.0078125;
                float _1660;
                if (_1218 < 128.0)
                {
                    _1660 = 1.0 + _1237;
                }
                else
                {
                    _1660 = (-1.0) - _1237;
                }
                float _1256 = (_1225 == 0.0) ? 0.0 : (_1660 * exp2(_1225 - 127.0));
                float _1664;
                if (_770 < 1.5)
                {
                    _1664 = dot(in.var_effect.xy, _836) + _1256;
                }
                else
                {
                    float4 _1266 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.625, 0.0)));
                    float4 _1279 = floor((_1266 * 255.0) + float4(0.5));
                    float _1281 = _1279.w;
                    float _1285 = _1279.z;
                    float _1288 = (mod(_1281, 128.0) * 2.0) + floor(_1285 * 0.0078125);
                    float _1300 = ((mod(_1285, 128.0) + (_1279.y * 0.00390625)) + (_1279.x * 1.52587890625e-05)) * 0.0078125;
                    float _1661;
                    if (_1281 < 128.0)
                    {
                        _1661 = 1.0 + _1300;
                    }
                    else
                    {
                        _1661 = (-1.0) - _1300;
                    }
                    float4 _1329 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.6875, 0.0)));
                    float4 _1342 = floor((_1329 * 255.0) + float4(0.5));
                    float _1344 = _1342.w;
                    float _1348 = _1342.z;
                    float _1351 = (mod(_1344, 128.0) * 2.0) + floor(_1348 * 0.0078125);
                    float _1363 = ((mod(_1348, 128.0) + (_1342.y * 0.00390625)) + (_1342.x * 1.52587890625e-05)) * 0.0078125;
                    float _1662;
                    if (_1344 < 128.0)
                    {
                        _1662 = 1.0 + _1363;
                    }
                    else
                    {
                        _1662 = (-1.0) - _1363;
                    }
                    float4 _1392 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.75, 0.0)));
                    float4 _1405 = floor((_1392 * 255.0) + float4(0.5));
                    float _1407 = _1405.w;
                    float _1411 = _1405.z;
                    float _1414 = (mod(_1407, 128.0) * 2.0) + floor(_1411 * 0.0078125);
                    float _1426 = ((mod(_1411, 128.0) + (_1405.y * 0.00390625)) + (_1405.x * 1.52587890625e-05)) * 0.0078125;
                    float _1663;
                    if (_1407 < 128.0)
                    {
                        _1663 = 1.0 + _1426;
                    }
                    else
                    {
                        _1663 = (-1.0) - _1426;
                    }
                    float2 _865 = in.var_effect.xy - _836;
                    _1664 = length((_865 * float2(_1256, (_1288 == 0.0) ? 0.0 : (_1661 * exp2(_1288 - 127.0)))) + (_865.yx * float2((_1351 == 0.0) ? 0.0 : (_1662 * exp2(_1351 - 127.0)), (_1414 == 0.0) ? 0.0 : (_1663 * exp2(_1414 - 127.0)))));
                }
                float _1665;
                if (_773)
                {
                    _1665 = 1.0 - abs(mod(_1664 + in.var_effect.w, 2.0) - 1.0);
                }
                else
                {
                    _1665 = fast::clamp(_1664, 0.0, 1.0);
                }
                float4 _1462 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.3125, 0.0)));
                float4 _1473 = spvDescriptorSet0.font_effects.sample(spvDescriptorSet0.font_effectsSmplr, (_763 + float2(0.375, 0.0)));
                float _1483 = (_1462.x * 0.996108949184417724609375) + (_1462.y * 0.00389105058275163173675537109375);
                float _1492 = (_1462.z * 0.996108949184417724609375) + (_1462.w * 0.00389105058275163173675537109375);
                float _1501 = (_1473.x * 0.996108949184417724609375) + (_1473.y * 0.00389105058275163173675537109375);
                float _1510 = (_1473.z * 0.996108949184417724609375) + (_1473.w * 0.00389105058275163173675537109375);
                float _1666;
                if (_1492 <= _1483)
                {
                    _1666 = step(_1492, _1665);
                }
                else
                {
                    _1666 = fast::clamp((_1665 - _1483) / (_1492 - _1483), 0.0, 1.0);
                }
                float4 _1669;
                if (_1665 >= _1492)
                {
                    float _1668;
                    if (_1501 <= _1492)
                    {
                        _1668 = step(_1501, _1665);
                    }
                    else
                    {
                        _1668 = fast::clamp((_1665 - _1492) / (_1501 - _1492), 0.0, 1.0);
                    }
                    _1669 = mix(_1030, _1041, float4(_1668));
                }
                else
                {
                    _1669 = mix(_1019, _1030, float4(_1666));
                }
                float4 _1673;
                if (_1665 >= _1501)
                {
                    float _1672;
                    if (_1510 <= _1501)
                    {
                        _1672 = step(_1510, _1665);
                    }
                    else
                    {
                        _1672 = fast::clamp((_1665 - _1501) / (_1510 - _1501), 0.0, 1.0);
                    }
                    _1673 = mix(_1041, _1052, float4(_1672));
                }
                else
                {
                    _1673 = _1669;
                }
                _1676 = _1673;
            }
            _1675 = _1676;
        }
        else
        {
            _1675 = _1019;
        }
        float _658 = fast::min(in.var_face_color.w, _1675.w);
        _1694 = float4(_1675.xyz * _658, _658);
    }
    else
    {
        _1694 = in.var_face_color;
    }
    float4 _528 = spvDescriptorSet1.texture_sampler.sample(spvDescriptorSet1.texture_samplerSmplr, in.var_texcoord0);
    float _531 = _528.x;
    float _551 = step(1.25, in.var_sdf_params.w);
    float _561 = mix(in.var_sdf_params.w, (in.var_sdf_params.w - 1.5) * 2.0, _551);
    float _578 = in.var_sdf_params.x + in.var_sdf_params.z;
    float _580 = smoothstep(in.var_sdf_params.x - in.var_sdf_params.z, _578, _531);
    float _589 = smoothstep(in.var_sdf_params.y - in.var_sdf_params.z, in.var_sdf_params.y + in.var_sdf_params.z, _531);
    float _1695;
    if (in.var_decoration.y > 0.0)
    {
        _1695 = 1.0 - step(in.var_decoration.y, fract(in.var_decoration.x));
    }
    else
    {
        _1695 = 1.0;
    }
    out.out_fragColor = ((((_1694 * _580) * in.var_layer_mask.x) + (((in.var_outline_color * _589) * in.var_layer_mask.y) * (1.0 - (_580 * in.var_layer_mask.w)))) + (((in.var_shadow_color * mix(smoothstep(_561 - in.var_sdf_params.z, _578, mix(_528.z, _531, _551)), _589, floor(_561) * (1.0 - _551))) * in.var_layer_mask.z) * (1.0 - (fast::min(1.0, _589 + _580) * in.var_layer_mask.w)))) * _1695;
    return out;
}

	2Œ¡ëğØ¬ÒæÓ    2ë¦Åà·í  
ºU
øTDXBC›ÜèC]Õ—µcìwûU   x*     @   P   l  ´  ˜  ô    ¤)  SFI0           ISG1                                                                                                                                                                                                                  TEXCOORD    OSG1@  	          (                            (                         (                         (                          (                          (                          (                          (                          1                      TEXCOORD SV_Position    PSV0Ü  4                      ÿÿÿÿ   	                ‘                                                                         ˜    TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD main                                          D    
      B          D          D    %      D    .      D    7      C    @      D    I        D   R      B   [      D   d      D   m      D   v      D         D   ˆ      b           D     ğ   ğ   ğ                            @   €                     @   ğ                 @  
À              STATT	  `  U  DXIL      <	  BCÀŞ!  L  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   W   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ah:j¸ü	{Éç6ªX‰É/nÃ0…¨‡ «1asA1¢ ¶€ab˜©ÆÂaæÁh¡ğêAÊAHì¡ÆŞAøÀØáÂØ èÀÀÀô@Ú!àa~òÊÄLb0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~€ï#0	¼³Gš s¨É¯¤ŸjÂ‰	"7ISD	“ÏÌ³;‚Ê! rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C          †<        y         ò(@        0äy€        `È       Àg        €!À        C€        †<        d *   2˜LŒ	&GÆC"J` Š $
0 Ê Ê£
¢0ŠÛ X
§€ŠƒŠ’(„"(
g hœ r€Ì :Ç0 A@A| Añ€À  @AA AD@„@0 ñ	D@A> AP A AAĞA„PA° M„ ÄH|@ñ    y  à   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLe‚@,„Ø »¹	Ál„˜ „A1{s£û*33+£›› Íp6D³!!”… †p6ÏÆ€‹İÜW[šÙ›\ÛÜx6 D$Ã0j‚`dÀêËìÍî«ÌÌ¬lŒnîk.¬­LnBXA°!À6Pe„1:_634_view_projÚ0tİ0A ¢	!m@ñ>šÂbƒ	‚ l 6D”Á†À6œÁáÊ`C$ÚÂÒÜˆPa==IM
n‚Ptb‚Px„6,´¼p@¸Al†	Bñm¾oÃ2°A¸Á¸Á@ƒÔÁ†€™ ÓáÃƒÃmàwà0n‚oÃò±A¸Á¸Á ŸäÁ† Û°tlĞnĞn0ÀAçy0A ¨ÁlXş€ÚÀ@Á8ø7Èƒ2A(À`Ã‚°A¸(¸Á0
ˆÄÁ† 6,`Àmà¥à€äÁDì@øÀBLaÃB°A¸ÁĞÁ „äÁ†e`ƒ6pƒ9 ƒ7¨ƒÃmàw@0n–ÚÀö€8øÜ 6,´ôpĞ¹AlXş€ÚÀ@8ø7ÈƒÂmà¢@ n0`ƒ6pƒR ƒ:¨ƒ	Qq™²ú‚z›K£K{sÛ°ÀB,´Á(¼p nTHUXVhWxYØ0œÂ, 
2XZĞ "branchesÂ¢aÆöF77A .insts£1—vöÅF6A 2sig_stB#BW†÷åö&×6A ¶Œ-Ü.ä‚.ì/ô‚/ü8„C66»6—4²27º)AP…ÏÅ®Ln.íÍmJ@4!Ãs±c³+“›uÈğ\æĞÂÈÊäšŞÈÊØ¦H2<¹²¹·:¹±²¹)AV‰Ï….®,ÈÍí.Œ.íÍmnŠ gP‡ÏÅ.­ì.‰lŠ.Œ®lJuÈğ\ÊÜèäò ŞÒÜèæ¦´Ğ…Ïeì­Î®LnnJ   y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q   '   V —ï<~€4@„ùÅmÛÁ6\¾óøB@•0”„˜_Ü¶%HÃå;/D0!ĞaÎpùÎãÎdûÅm[À4\¾óø‹bóP“_Ü¶TÃå;/Ì³%Q‹_Ü¶	TÃå;/MND ÔôP“_Ü¶!HÃå;?Ñ„ æ·mÏpùÎãSa~qÛ@0 Ò        HASH       ¬¡VÚ¡˜,aƒ…–0)lDXILŒ  `  £  DXIL      t  BCÀŞ!  š  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   X   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL¤Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ah:j¸ü	{Éç6ªX‰É/nÃ0…¨‡ «1asA1¢ ¶€ab˜©ÆÂaæÁh¡ğêAÊAHì¡ÆŞAøÀØáÂØ èÀÀÀô@Ú!àa~òÊÄLb0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~€ï#0	¼³Gš s¨É¯¤ŸjÂ‰	"7ISD	“ÏÌ³;‚Ê!¦    rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C           †<        y         ò(@        0äy€        `È       Àg        €!À        C€        †<        d &   2˜LŒ	&GÆC"J` $Š¡
0 Ê¡<
¡
‚Š’(„"(
g ˆœ s€Î±Ä À AÄA@A|  0  Á AP A$@!@| A„@@@$@D@ô@áA,@áñAÄP|   y  š   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLe‚@,„˜ Ìa0(ØÍMˆfÃ€$Ä!6ÂÙ Æ†„X‚ÂÙ<2à&Ä³!"†	ØL3è6 DÅÄ@ kÔ5A8oCM€D[Xšª"¬¡§')¢	BaMŠkC@L
l‚@@"Ú ˆÁlXˆÎûÀàÂ€øÈ`C0LŠlƒ b°a:ï3ƒo8ƒáCƒA3A ¤‚¬Á†¥é¼O¾!š6b°aƒÎûÜàÂ@>6˜ Ó† 6,pĞy_|CÀÁÇ‚ÚÌÁ†e:ï£ƒoƒ9øØ`CL
mÃ’tŞgßpÉG‚1Ø°ŒAç}yğa0l@Ê Úàä ğ@6,Dç}`pClX†ÎûÌà†3>4Ø°4÷©ÁaĞ|l°aƒÎûÜà†0ƒ6,pĞy_œÁpğ±Á†e:ï£ƒ3Â`>6Ø°$÷ÙÁa|l°aƒÎûòà†3Î &DÅeÊêêm..íÍmÃB
¥àİ„Ácğ±Á†„úÀş BAFÁ6{p
À†bãPª°±Ùµ¹¤‘•¹ÑM	‚*dx.versionS¢	‹]›]™Ü”À¨C†ç2‡FV&×ôFVÆ6%HÊá¹È•Í½ÕÉ•ÍM	®:dx.viewIdStateS‚¬K™\Ô[šİÜ”     y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q   '   V —ï<~€4@„ùÅmÛÁ6\¾óøB@•0”„˜_Ü¶%HÃå;/D0!ĞaÎpùÎãÎdûÅm[À4\¾óø‹bóP“_Ü¶TÃå;/Ì³%Q‹_Ü¶	TÃå;/MND ÔôP“_Ü¶!HÃå;?Ñ„ æ·mÏpùÎãSa~qÛ@0 Ò    a   •  ],   7   ¤ PQDL±•\Ù•Q!•Jqß@ÙĞ0FğŸ wc ‚"Œ€ òß‚ ì€ òŞ‚ ø€ šß‚`ú€ ¾ß‚0ü€ Çß‚°ü€ Ïß‚0ı€ ®ß‚`û€ ‚ 0FğŸ c òo8Œ€ âÛ‚ Ş€ â¿0F ‚ ‚Á‚ c ‚ 7F ‚ ˆ3 c úwŒ€ Âß    #	 ‚`°…ÂÌÁüÁŒ$ ‚Á&
h  
l0b  Û(¤Á„‚(´ÁˆA€ ¬ | 
v0#	 ‚``´ÂôÁ(¸Œ$ ‚á
|à¤`e0b  Æ+ôÁ”‚˜ÁˆA€ °à¤`
zp#	 ‚``ÄÂ”Â)ÈŒ$ ‚! `
¨ i0b  Æ,„(¤B¨ÁˆA€ ´ 
¡ 
u°#	 ‚``ÔÂ(ˆÂ*ôŒ$ ‚a¤0
¬Ğm0b  Æ-”B)´B(¸ÁˆA€ ¸`
¦à
yğ#	 ‚``äÂ)œÂ+„Œ$ ‚¡¨€
°
q0b  Æ.¤+ÄB)ÈÁˆA€ ¼ 
­ }0#	 ‚``ôÂ*¸Â,”Œ$ ‚á¬ğ
´P
u0b  Æ/´‚,ÔB*ØÁˆA€ àà
³`¡p#	 ‚``„Ã+ĞÂ-¤Œ$ ‚!°P¸
y0b  Æ8Ä‚.äB+èÁˆA€ ä » ¥°#	 ‚``”Ã,ìÂ.¼Œ$ ‚a´À¼p
}0b  Æ9ÔB/ôÂ+øÁp„Ä7ËpÁˆ€ (çĞÛpD0Ì7ËÀ	ÁˆÁ€ <è0
bc0f`á¢0£	0š £	ƒ0š@F¨|ŒXùÁò1¢äcDÀÇ7€o #à ># ‚` Øƒ+# ‚` ÜÃ+# ‚` à,# ‚` äC,ä|F Á@Ù‡Y,àùÄÇ‚?~ Ÿ A0P@ø˜ 
ò1Æäc*ÈÇš >ğ± ˆ§ Ÿá(ˆÏT€µÂŸé!ÌP># ‚` ¸„9¨|†#U>ƒl># ‚` È„;vò™np…€°ÀÏˆÁ€ <5¯à
êÌÂ,¸„K¼,Œ&Àh‚ ˜Pò± à3b`  ÊNÌC0AØ‚ğ< ‚ÁÃ÷`µ ˆ.èBMÔ„=ÜÂhB Œ&ÁhÂ Œ&ÃpÄÑÂ7Ë0lÁˆÁ€ <bÑ¼°õà€8ìÄNğC/Œ&Àh‚Œ&Âh1Œ< ‚Ás"àS9”X€EHˆÃhB Œ&ÁhÂ Œ&ÃˆÁ€ <lqæPı€©ƒ:”EY˜Ä9Œ&Àh‚Œ&Âh1G\(!|³ÄÌ2Æeæğ±àä3b`  J]´D`Á=ÈÇˆ|€B|F Á@É‹·‚ø˜;À|,¸ùŒ ‚Ò5Xğò1"$àcŸ A0PBã.‰ >³Æ@Å òATD!ÄˆÁ€ D£1Â?Œ ‚ADd!€ÄˆÁ€ D¥ABIŒ ‚Ade!˜„m`ÛÀ >¶A|lƒø˜AÈÇB>†ò±„h #Ğ >F |Œ@øXÜA|,î >w‹ƒ;ˆI„|l"äc!«ùñğ1âàcÄÀÇˆ?€AD|"âcƒˆøÑÉÇO>F|ò1äc#øÁÀÇ>³ÛˆÁ€ <ìqfQ|j¡åQ¦q£	0š £	ƒ0š@F¸…|Œxùò1".äcD\ÀÇ¹€s#è># ‚` è‡l# ‚` ìÇl# ‚` ğm# ‚` ôGmô…|F Á@ùÛ, ùÄÇ‚Ñ¢!Ÿ A0PH„7ø˜`ò1F5äckÈÇš >ğ± ˆ«!Ÿá¨5ˆÏÖ€ÅÆŸé!F Áà‘õPÔø~p×H‘QÕM€Ñ!M„Ñb0B6äcÄlÈÇÚµ!#j>FØ|Œ¸øğ10 ÅGìƒ10 åGîƒ10 Lğƒ10 %Lòƒ° <ä3b`  Ê˜ìG`yÈÇˆ >œ‡|ì0ùŒ ‚‚& ØÀÇõ1î!sàC>Öğ±`€E|,xùG@ñA|&À|¬>†øL7Á0ï|ûŸ A0PîdFĞ@>ÓóÃ}ŸI Ÿ A0PøGKùL7àG@Œ< ‚Áã'9‚÷Á"jÁüq'w‚#ù1š £	B0š0£	Ä`ˆÈÇˆ‘""#FD>FŒ|Œ øQ"ğ1ÂDà3b`  
«	1b`  J«”	1b`  Š«˜	1b`  Ê«œ	aÁ‹ÈgÄÀ @”XI“À‘A|,¨ùØA#ò10 ÅVÜ$°!€	8"cxD>æøˆ|¬	àcÁ ŠøXĞ#ò€~„øLğøØ˜ñ™n‚a8‚é‘à³&Mà3b`  J¹„J`D Ÿé†0	ˆáˆÖèâ›e@’`Ä @&sQ•ñ8XøÌ(# ‚`ğ¨K©É˜Ü‰m 	šŒË¸J™Œ&Àh‚Œ&Âh1Á&ò1¢Mäc„›ÈÇˆ7‘o#à>FÄ	|ŒøŒ ‚‚/°BŒ ‚’/±BŒ ‚¢/²BŒ ‚²/³BX°'ò10 ¥_j%°ÀOäcDBE>v€Š|F Á@]	làc©ÈÇT‘9ª"køX0ÀÇ‚">¤Š|†# U!>T>ö*C|¦„`1x ƒÇeÒUNEWôƒUXådN]Re4! F„`4aFˆÁX‘±"#dE>FÌŠ|Œ˜øA+ğ1¢Vàc„­ÀgÄÀ @¡bÄÀ @”©bÄÀ @Ÿ±bÄÀ @”Ÿ¹Â‚_‘Ïˆ€ (a“/â"#‚øXP.ò±ƒ\ä3b`  ŠÙøK`C ĞE>Æ°‹|ÌqùXÀÇ‚>ñ± ]ä3½ñ™à.ğ±yâ3İ ÃˆÁ€ <rÓ2ì².ıâ#ğ/k³6,Ó.£	0š £	ƒ0š@FĞ‹|Œ¨ùa/ò1â^äcÄ½ÀÇ|ù#ô># ‚` €Î# ‚` „NÎ# ‚` ˆÎ# ‚` ŒÎÎŒŒ|F Á@)	,0ùÄÇ‚”‘(#Ÿ A0PTGlø˜À2ò1fäcÌÈÇš >ğ± ˆ1#ŸáhfˆÏ™İÌŸé!¬e|">Ö2:Ÿá[˜™à³[øøŒ ‚²;wXà
ò™n¸™€°{8äcÂ!Ÿáˆ<Ğ™à3=0øŒ ‚">~Xò™nğ™€Ğ~&øl[øŒ ‚r>£˜ÈgºalÂI>&Pò1Á	|Läc‚ øŒ ‚?³Ì(Œ B2Ë°0·bÙÀÇ‚·‘Ïˆ€ (õÓ:w##ò>ñ10 %Ş'0¼	â3KĞŒ ‚A”?¹“ÔÍˆÁ€ Dú“;ŞÌ4ƒ±ÌˆÁ€ <ıƒ;wc7§“.{³7öc?·ƒ7£	0š £	ƒ0š@# ‚`ğˆPïğÍŞ¬»€èìÏşğNßŒ&Àh‚Œ&Âh1Xâ:ò±|äcB SbG>¦Œ|Làc
íÈÇó‘	|l¹ùØ’>ò1!€ÏpÄ¡(ß,ÃãÃB|Ó°C;Á,dZ[œø˜ĞgÄà @"ÂŸ€vF Á Ê!ü	rg– ¨Gx†#À b¾Y†*
†#œHùf&)ƒ‡ø¦tÇw‚YÊÈ€ŠIU|Lè3bp  ‘‰Pà;# ‚`‘ã3K@TŒ$Læ/#ó—‘‰ùËÈÄÇüedâc!3ùØAÈÇB>F¬|ŒXø±2ğ1beà3K`ÙËÔL|ìej&>ö25{™š‰m„|Œ#äc!óùÑ3ğ1¢gàcDÏÀÇˆÏ,5P1€…TPH5P1€…TPH5a
sÀ|³ÛGÄ(ß,C†Ã¨ Ä7İ B$Ìh¦
w«<ˆ	}F Á B%4
HhÄà @¢TB£ …f	´ŠÁ„Ì~†lâc?C6ñ±Ÿ!›øØÏM|¬ äc!;ùBÈÇ¶l#Ø>F°|f	¶’¼D£ËŞ„’¼D£ËŞ„’¼D£ËŞ„’¼D£ËŞ„ƒ A0ˆvIB(˜%à: eSÁ èT0 ”Mƒ` cPÁ P6‚A ÙT0:6 <6<
ùØPÈÇˆB>æB1${¡’ÁPÉÇj‡äc6„Cò±Â!ùGğŸÑQÅgºá‡ĞH˜nÒh£R"¾é†5z£`8‚ŒP‰ø¦Ú(“£!>6GB|,(ä3İ0¤Ñ2İ ¤3İ`¤QcÁ ùŒ ‚…O»4Gô4š £	B0š0£	Ä0bp  V?éÓhB Œ&ÁhÂ Œ&ÃˆÁ€ X"UN}´O£	0š £	ƒ0š@# ‚``”:‰’?&Àh‚Œ&Âh1ØÔFò1@ Œ¥Ø©`Ä @°–j§6Zè˜Gò1@ ¦à)¤`Ä @°˜Š§8rèXVGò1@ Œ¦è©ª`Ä @°šª§:Šè—Gò1@ §ğ)°`Ä @°œÊ§<¢ èŒ$ ‚V/…S8ÅR¶4b  HX½NáÔHÕÒˆA€  aõR8…S*å#	 ‚`€„ÕKáN¥Ô,$ ‚V/•S8ÅR4b  HX½TNáÔHùÑˆA€  aõR5…S,Õ#	 ‚`€„ÕKÕNŒ$ ‚V/US8¥R{0b  HX½TMáTJıÁˆA€  aõR3…S,¥#	 ‚`€„ÕKÍNTŒ$ ‚V/5S8¥Rx0b  HX½ÔLáTJ¡ÒˆA€  aõR0…S,u#	 ‚`€„ÕKÁN”Œ$ ‚V/S8¥Ru0b  HX½LáTJ±ÒˆA€  aõR/…S,5J#	 ‚`€„ÕK½N”($ ‚V/õR8¥R¡4b  HX½ÔKáTJÒˆA€  aõR6…S,•#	 ‚`€„ÕKÙNŒ$ ‚V/eS8¥Rg0b  HX½”MáTJ•ÁˆA€  aõR2…S,%#	 ‚`€„ÕKÉNTŒ$ ‚V/åR8ÅRÍˆA€  aõR.…S#•Œ$ ‚V/åR8¥RÅˆA€  aõR.…S)      RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ 
*óù–ïéÁğß#   *§¤£ÍÒã¾¯s   *Œ¡ëğØ¬ÒæÓ   (0
¬I
ÌHDXBC+œÄU ÇwøÎê—j„W   L$     @   P   l  ¨  Ì     ¼  x#  SFI0           ISG1                                                                                                                                                                                                                  TEXCOORD    OSG14             (       @                 SV_Target   PSV0  4                       ÿÿÿÿ                    I                                                                                           P    TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD TEXCOORD main                                          D   
      B         D         D   %      D   .      D   7      D   @      b            D                                                                                       STATÌ  `   ó  DXIL      ´  BCÀŞ!  ê  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   I   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL€Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ahš#ŠáATd#ÃLm0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~ zĞé óğôğP( fƒq`‡p˜‡ypZ(| ‡z‡rRà{(‡q ‡w>0vx‡p 6 :ğ0ğ$dm7ISD	“ÏÌ³;‚ºô  rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C          †<        y         ò(@        0äy€        `È       Àg        €!À        Y       2˜LŒ	&GÆC"J` Š $Ê <
¡Ê¡0Šù X
‡Š’(‚B(âf È› o,#çyçyx@@çyçy   y  ²   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLd‚@$„Ø ¸¹	¡l„˜ p³77º¯23³²1º¹	±Lfƒ@4BYb`‡]]\Ù×\X[™Ü†dP aÂÙ <ÑÁãX}™½¹Ñ}•™™•ÑÍ}Í…µÁ±•Ém@ˆ‰"ˆ ˆ}Ñ•áÑÕÉ•}Í…µÁ±•É}Í…µÁ±•Ém@†É† 6Õµ  › À`Ã@lÛ†€Û0Z7AøºÁG¢-,ÍUÖĞÓ“Ñ¡°&Åµ! &6A(²	ÑLgƒ€i°a!Ä`È Ì`8‚Ô`C0lĞ 6,ƒŒ°f0Al˜#c@o`Ã0d 4Ø° ŒÄg€d âÙÌÁ†eÄ`È€Ì`8ƒ9 5˜ Ğ†À6,v c@w`ÃØ¨Á† Ù° b0df0œBj0A ¢ÁlXö@Æ€øÀ3Ì 6 kàp u€zĞL¦¬¾¨ÂäÎÊè&…¶a!ş`@¡È`8‚Ô`C
?`C¡…Á(d 1¹0·1´²¹	!Ñ0c{£›› ‹4·9º¹	AÑ˜K;ûb#› ¹´³¯9:"tex_norm˜R0…S@…TP…U`…V˜WHƒ*llvm.identS‚ 
‹]™Ü\Ú›Û”€hB†çbÆfW&7%(êá¹Ì¡…‘•É5½‘•±M	2dx.resourcesS¬]\Y›Û]]Ú›ÛÜ” «C†çb—Vv—D6EFW6%øêá¹”¹ÑÉåA½¥¹ÑÍM	F¡ËØ[]™ÜÜ”À y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q      V —ï<~€4@„ùÅmÛ4\¾óøBD Í°fà—ï<şàL¶_Ü¶LÃå;¿8À 65ùÅm4\¾óøÀ<á·mÕpùÎãK“(5=Ôä·mÏpùÎãSa~qÛ@0 Ò      HASH       f^*ÇŠÙGÄ¬s”°A”<DXIL´  `   í  DXIL      œ  BCÀŞ!  ä  ‚        #‘AÈI29’„%‹b€EB’BÄ28K
2bˆH CFˆ¥ 2BäH#ÄPAQŒáƒåŠ1FQ     Œàÿÿÿÿ@¨„ğÿÿÿÿ m0†ÿÿÿÿ 	¨ I     ‚`B L    ‰   J   2"ˆ	 d…#¤„#ã„¡LŒŒ„ÄL„Á@	 
f æÀ` )Æ@DAQ€ ˆb ¤1rÓpùö’¿ÒJL~qÛ¨†a ¨¸g¸ü	{ÉfX4…aÇ†a b §1c †ahš#ŠáATd#ÃLm0ìó0n@å€ôPòPr@
|`å0ôğòÀæÀïôÀ`@~ ~ zĞé óğôğP( fƒq`‡p˜‡ypZ(| ‡z‡rRà{(‡q ‡w>0vx‡p 6 :ğ0ğ$dm7ISD	“ÏÌ³;‚ºô ¦    rÀ‡t`‡6h‡yhrÀ‡¯PmĞzPm z0r s mq s mx s mq`z0rĞé0r s mv@z`tĞæv s m`s z0rĞæ`t v@màx q`z0r v@C           †<        y         ò(@        0äy€        `È       Àg        €!À        Y       2˜LŒ	&GÆC"J` $Š¡Ê <
¡ÊŠ’(‚B(âf È› o,#çyçyx@@çyçy   y  v   LFÄˆoìíM$Æ%ÇEÆ&ÇfCLd‚@$„˜ Êa0(ÀÍMˆeÃ€$Ä»Lfƒ@babhgC2,Ì0álh‚àaBbb €È 1Ã0Àa¢6 T„/Û\ Ñ–æF„ªkèéIŠh‚PH„bÚ„‚š Õh&„³A1Ø°×yß D7‚aƒa°a6®+ƒoø†Î6Í†¥Ù¸¾šn6a°a	ƒëÔàÀ º1˜ Ï†€6,l°q]|°A7Ú¼Á†å6®ƒƒo ƒ7èÆ`ClX’ëäàÀ éÆ`‚@D:Ø°ĞÁÆuuğßğ™Á„Î ÖÀâ`ì€É”ÕU˜ÜYİ¡°6,pyàuİlô`Ãp{ l(2, 
›]›KY™İ” ¨B†çbW&7—öæ6% šá¹Ø…±Ù•ÉM	Œ:dx.shaderModelS‚¤‹\ÙÜ[ÜXÙÜ” ªC†çb—Vv—D6EFW6%¸êá¹”¹ÑÉåA½¥¹ÑÍM	ø  y  Q   3€Äáf=ˆC8„ÃŒB€yxs˜qæ íô€3BÂÁÎ¡f0=ˆC8„ƒÌ=ÈC=Œ=ÌxŒtp{yH‡ppzpvx‡p ‡Ììá0n0ãğğP3ÄŞ!Ø!Âaf0‰;¼ƒ;ĞC9´<¼ƒ<„;Ìğv`{h7h‡rh7€‡p‡p`v(vøvx‡w€‡_‡q‡r˜‡y˜,îğîàõÀì0bÈ¡ä¡Ì¡ä¡ÜaÊ!ÄÊaÖC9ÈC9˜C9ÈC9¸Ã8”C8ˆ;”Ã/¼ƒ<ü‚;Ô;°ÃÄ!|pz(‡v€‡ÑCøàä çàöòÀáïPô0ƒÈÜ@ä¡ÂaÜ@ä   q      V —ï<~€4@„ùÅmÛ4\¾óøBD Í°fà—ï<şàL¶_Ü¶LÃå;¿8À 65ùÅm4\¾óøÀ<á·mÕpùÎãK“(5=Ôä·mÏpùÎãSa~qÛ@0 Ò  a   5  ^,   :   T PQe@D±L±•\•J!Ş@ÙĞ0FğŸ wc ‚$Œ€ ÂŞ‚ ï€ Šß‚ ù€ ¦ß‚ c ‚ï7F ‚ c Âñ7F ‚ Èc Âò7F ‚ <c Âô7F ‚ ¸~c ‚í7F ‚ ¨c ‚ü/Œü'èßß‚üc ‚ø6F ‚ ˆwc ‚ø/Œ€ ‚`0F ‚ ‡Á‚ è€ âß‚ş# c ‚ğ7  #	 ‚``ÂĞÁüAŒ$ ‚
hPğn0b  –(¤A„B(¼ÁˆA€ X£ n
¡ #	 ‚``¨è(àŒ$ ‚±
}°£g0b  +ø(‚ ÁˆA€ ­ğ£P
s#	 ‚``¸(‚)ìŒ$ ‚ñ
¡P
§@k0b  ,ˆB( ‚°ÁˆA€ ±0
¢
wĞ#	 ‚``È)Œ‚*üŒ$ ‚1¥@
«€o0b  -˜‚)°‚(ÀÁˆA€ µp
§Ğ
{#	 ‚``Ø* ‚+Œ‚Œ$ ‚q©
¯Às0b  .¨+À‚)ĞÁˆA€ ¹°
­P#	 ‚``è+¸‚,œ‚Œ$ ‚±­ğ
³ 
w0b  /¸B,Ğ‚*àÁˆA€ ½ğ
²P£#	 ‚``ø,Ì‚-¬‚Œ$ ‚ñ±@·@
{0b  8ÈB.à‚+ğÁˆA€ á0º§Ğ#	 ‚``ˆ-è‚.À‚Œ$ ‚1µ°»
0b  9Ø/ğB,€ÂˆA€ åp½Ğª
# ‚` /ÃÁ0ß,Ã# ‚`ğ”C)„ÁWe0c à@
c0š £	B0š0£	Ä`ÄÈÇ6m #Ü@>F´|Œpøñğ1à3b`  Ê<À1b`  
=Ä1b`  J=È1b`  Š=ÌaAÈgÄÀ @|¨…À>A|,øùØáò10 ¥t!°!€	¢ cLA>æ ‚|¬	àcÁ ŠøXp
ò€RøL@øX+ñ™n‚ÁÌ à3b`  ÊJ C`*Àg8âa…à3Èà3b`  ÊKÀC`G ŸéXùŒ< ‚Á#òà
¬Ğ,ÀBK´D<ÀÂhB Œ&‚	¶ j># ‚` àD=Ã.ßˆÁ€ <9‘µ0ó€ÜÂ-ĞMàÃ-Œ&Àh‚Œ&Âh1G½ |³‚Œ< ‚Áóÿ°¹€N/ô‚Nè„?ôÂhB Œ&ÁhÂ Œ&ÃˆÁ€ <dAààü0‰ƒ8üÄOŒ„8Œ&Àh‚Œ&Âh1Œ< ‚Á“)Qã Ø9œYJœÃhB Œ&ÁhÂ Œ&ÃpÄEÂ7Ë0Á,Q\Ö
° ŞA># ‚` ÈÅKÜƒ|ŒÈøX ÄgÄÀ @»p‹Àğ!ˆÕÂ-ÀÇ‚{Ïˆ€ (zqÿ #B>ñ10 Å/ì"0â3KPTÃ@Å@ 1Œ ‚Ad!„ÄˆÁ€ D¡Q‚HŒ ‚A$d!”ÄˆÁ€ D£Q‚IØñ±âcÄÇ60ˆ„|ì äc!Kùğ1àcÀÇ4€ÅÁÄÇâàâcqpñ±8¸ƒø˜DÈÇ&B>Fò±Š #ş >Fü|ŒøøDÄÇ ">ñ1ˆˆ|ŒğäcÄ'#À@>F0ğ1‚|Œ`à3K < ‚Á“©Qcá¸pgAäg1š £	B0š0£	Ä`Ä[ÈÇ¸q!#äB>FÄ|Œø1ğ1‚.à3b`  Ê}Ğ1b`  
~Ô1b`  J~Ø1b`  Š~ÜaA_ÈgÄÀ @şÈÀĞA|,ùØ!ò10 %D|#°!€	¦!cTC>æ°†|¬	àcÁ ŠøX°ò€ZƒøL`øXlñ™n‚aÄà@iÔ8ğà‡ÕXAöXÑ„ M‚Ñ„AM #fC>FĞ†|Œ¨ùaò1¢6àc„mÀÇˆÛ€¸Ÿ A0Pv?ˆ A0Px$?ˆ A0PzD?ˆ A0P|d?ÂC># ‚` €I‡|ŒâcÁyÈÇóÏˆ€ (e""|LPùãò1>äcM øXPÄÇ‚÷ÏpÄg|ÀÇêcˆÏtƒÃpÁgq°ğ10 …Nj$° ä3İP1ÙGğ™"ğ10 %Ot$°$Ïtƒ~ÄˆÁ€ <{²#÷Q.¢ù‘vb':’£	0š £	ƒ0š@F„ˆ|Œù1"ò1‚DäcÄˆÀÇ%#L># ‚` ¤Š™# ‚` ¨Ê™# ‚` ¬
š# ‚` °Jš¼ˆ|F Á@q•5	,ùÄÇ‚‘4"Ÿ A0PfNø˜€#ò1†GäcÈÇš >ğ± ˆ="ŸáèGˆÏÉŸé!†#˜	>kÒ># ‚` ˆË¨Fò™n“€h;!¾Y†	F Á`U1‘ƒ5°`€Ï,A2bğ  Ï¹œÊ˜„	ØF™”‰¸ˆ‹©”ÉhB Œ&ÁhÂ Œ&ƒm"#ÜD>F¼‰|Œ€ùñ&ğ1NàcDœÀÇ9Ïˆ€ (õ"+Äˆ€ (ö2+Äˆ€ (÷B+Äˆ€ (øR+„{"Ÿ A0PôåVüD>Fñ± Täc¨ÈgÄÀ @”á•À† >&Š|ŒAù˜£*ò±&€|,(âcAªÈg8Zâ3AUàc¯2ÄgºA†ƒ A0xVf]N¥TvE?R%ULÆdÔ%UF`4AFa4Œˆù!+ò1bVäc­ÈÇˆY´#j>FØ
|F Á@É{!F Á@Ñ™{!F Á@Ù|!F Á@á™|!,øùŒ ‚â3ûX .ò1"ˆå";ÈE># ‚` ŒÈ6ğ1]äc»ÈÇw‘5|,àcAÚE>ÃĞ»Ÿ	î›—!>ÓB0Œ< ‚Áó6/³.éâ/>Ò.í¢6jã2í2š £	B0š0£	Ä`D½ÈÇ{‘÷"#ğE>FÜ|ŒÀø‘/ğ1B_à3b`  Jßè1b`  Šßì1b`  Êßğ1b`  
èôaÁÈÈgÄÀ @Ñù™À“‘A|,HùØ2ò10 åtÈ&°!€	,#c`F>æÈŒ|¬	àcÁ ŠøX3ò€f†øLøØÍñ™n‚ÁèÅ'âcô¢ñ°…š	>»…ŸÏˆ€ (¸“7® Ÿé†œ	»‡C>&òÈ	>Ó³Ïˆ€ (¿:q Ÿé°	ˆá-l‚Ï¶µÏˆ€ (äS:I|¦Ê& Ìäc%ø˜àÀÇA>&ò±@€Ïˆ€ (î3;Á,A2P1ÀÈ! ³Êr+´|,xùŒ ‚"?¯Xp7ò1"oàcŸ A0PìÇ}Ã› >³ÌˆÁ€ Dö£;ÉİŒ ‚At?¹èÍ,3P1Š°Œ< ‚Á£?ºc7tƒ:é‚7xS?õ“;x3š £	B0š0£	Ä0bğ  ÏÿüÎŞäë¸KßôşèïôÍhB Œ&ÁhÂ Œ&ƒ%®#KÄG>&ğ1%väcJùÈÇ„ >¦Ğ|LAù˜ÀÇ–Û‘-ë#øGŠòÍ28M0!Ä7İ ;´Ì<¦5ñ±Å‰	}F Á ª¡ü	lgÄà @"ÂŸ wf	Šig8 æ›e  `8Â‰”o–AŠ‚á1xˆoºw|'˜%˜Œ¨ø˜TÅÇ„€># ‚`ıĞà3bp  ‰P0>³Ó@ÅÀD‚dş22ñ1™ø˜¿ŒL|Ì_F&>Vò1ƒ„|!äcÄÊÀÇˆ•+#V>³•½LÍÄÇ^¦fâc/S3ñ±—©™øØFÈÇ8B>Öò1=#z>Fô|ŒèøÌTL5P1€Á„PL5P1€Á„PÃ¦0Ì7Ë YÁpDĞòÍ2`W0
r@|Ó"DBÁ,Afªpñ±:Àƒø˜ĞgÄà @¢RJ£À„F Á 2%4
Rh– ¨˜KÀìgÈ&>ö3dû²‰ıÙÄÇ
B>fò±ƒ!„|Œ`øÁ6ğ1‚màcÛÀg–@(À«@2:¨ì-(À«@2:¨ì-(À«@2:¨ì-(À«@2:¨ì-18 ƒ—ô¨
ù˜PÈÇ†B>³Û@Å`h( ƒ¡¡` T††‚0P18
ÀˆÁ€ <áJ>ÄC$4B?ôC¼ÄK ôC£	0š Ã4GÄ7İPFg˜Å|,`#ùX€Cñ±€:ã!‚õPÉÇ|ŒâcúŒ ‚OãX`Gò1W
âcÃ ù˜Q|, àcÁBŸ A0PòiüH>fKA|läc Ÿáˆ:ê#á›eàº`ÄÀ @”*§;îˆø¦D	”‚Y‚n b8“6sòH>˜|L0ùØ`ò1ÂäcÓÉÇT)ˆ5$ùX`Gò1ÁäcƒÉÇ;’|Œ`àc#øŒ ‚BSñ”fKoùÌA|,ù˜¤R|Ì‚øØñ±€€}F Á@ñ)˜
,'ùØ>ñ±a‚|Ì‚ø˜ÈÇ‚>–q Ÿƒ A0ˆÊê¤Ğ)°`—äcêÄÇ_’|,Ğ%ù˜ Kò±A—äc„.ÉÇÀ€€>|Œù1ò1‚äcDÈgÄ @¼Z+¹’+´"F Á É«µ’+¹«aÄ @¼Z+¹’«³F Á É«µ’+¹ú©        RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ
*§¤£ÍÒã¾¯s   *ÂûÒ°ı˜âm *Œ¡ëğØ¬ÒæÓ   (0*ë¦Åà·í (0B ô
0
vs_uniformsóù–ïéÁğß#  ú* 0 8 @HPX@hI
texture_samplerë¦Åà·í
  Œ*texture_sampler0ë¦Åà·í8@HPhD
font_effectsŒ¡ëğØ¬ÒæÓ
  7*font_effects0Œ¡ëğØ¬ÒæÓ8 @ HPh"A

var_effect´Û–ÚŠÚ¨Ö  ‚*
var_effect0´Û–ÚŠÚ¨Ö8 @ HPh"E
var_texcoord0ñÑñ¢ÖÀ˜ã  *var_texcoord00ñÑñ¢ÖÀ˜ã8 @HPh"I
var_face_colorà»«ğº™«õ‚  ƒ*var_face_color0à»«ğº™«õ‚8 @HPh"M
var_outline_colorÒÿ‹Ï²Øå¨X  ä*var_outline_color0Òÿ‹Ï²Øå¨X8 @HPh"K
var_shadow_colorÖŞãşáıº°F  ñ*var_shadow_color0ÖŞãşáıº°F8 @HPh"I
var_sdf_paramsÊçıñ¯¢Æá  ˜*var_sdf_params0Êçıñ¯¢Æá8 @HPh"I
var_layer_maskúÚ¤¸Ê¼ÚàÊ  ¹*var_layer_mask0úÚ¤¸Ê¼ÚàÊ8 @HPh"G
var_decorationõÙ¢ß´Í  í*var_decoration0õÙ¢ß´Í8 @HPh"=
positionÆ«ô©ˆ£Ä­â  €*position0Æ«ô©ˆ£Ä­â8 @ HPh"?
	texcoord0ÙÕôÚÛœ¦ûÀ  *	texcoord00ÙÕôÚÛœ¦ûÀ8 @HPh"?

sdf_paramsşä™ÄÓÏÄ²b  ¸*
sdf_params0şä™ÄÓÏÄ²b8 @HPh"?

face_colorÏ›ÁÈäïµ  ‰*
face_color0Ï›ÁÈäïµ8 @HPh"E
outline_colorûîÊ×Í›²E  *outline_color0ûîÊ×Í›²E8 @HPh"E
shadow_color«­ñŠ¥¨Ï¸ö  «*shadow_color0«­ñŠ¥¨Ï¸ö8 @HPh"A

layer_mask³½Ã‡Øª®â•  ¼*
layer_mask0³½Ã‡Øª®â•8 @HPh"9
effect¡ã†Ó‚ÖÃÀ…  †*effect0¡ã†Ó‚ÖÃÀ…8 @HPh*G
out_fragColor„‚ù¡‡ñ»ªç  Ü*out_fragColor0„‚ù¡‡ñ»ªç8 @ HPh*A

var_effect´Û–ÚŠÚ¨Ö  „*
var_effect0´Û–ÚŠÚ¨Ö8 @ HPh*E
var_texcoord0ñÑñ¢ÖÀ˜ã  ÿ*var_texcoord00ñÑñ¢ÖÀ˜ã8 @HPh*I
var_face_colorà»«ğº™«õ‚  *var_face_color0à»«ğº™«õ‚8 @HPh*M
var_outline_colorÒÿ‹Ï²Øå¨X  œ*var_outline_color0Òÿ‹Ï²Øå¨X8 @HPh*K
var_shadow_colorÖŞãşáıº°F  ª*var_shadow_color0ÖŞãşáıº°F8 @HPh*I
var_sdf_paramsÊçıñ¯¢Æá  ·*var_sdf_params0Êçıñ¯¢Æá8 @HPh*I
var_layer_maskúÚ¤¸Ê¼ÚàÊ  ß*var_layer_mask0úÚ¤¸Ê¼ÚàÊ8 @HPh*G
var_decorationõÙ¢ß´Í  À*var_decoration0õÙ¢ß´Í8 @HPh28
vs_uniformsóù–ïéÁğß#
	view_projúì‡×Ì¤ë	  ( øDXBCŒÖQbê —7€ã›ÅXc   ø      $   RTS0Ì                Ì            T           \           x          ”          °             d                 ÿÿÿÿ   €                  ÿÿÿÿ   œ               ÿÿÿÿ   ¸                ÿÿÿÿ"/builtins/fonts/font-df.vp*/builtins/fonts/font-df.fp