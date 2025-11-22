Shader "Custom/VisualSoundShader_Bars"
{
    Properties 
    {
        _Bars("Bar Count", Integer) = 8
        _ColorBottom("Bottom Color", Color) = (0.02, 0.0, 0.0, 1.0)
        _ColorTop("Top Color", Color) = (0.5, 0.0, 0.0, 1.0)
        _ColorIntensity("Color Change Intensity", Range(0.1, 5.0)) = 1.0
        _FadeAmount("Fade Amount", Range(0.0, 1.0)) = 0.3
        _FadeCurve("Fade Curve", Range(0.1, 5.0)) = 1.0
    }
    SubShader
    {
        Tags { "RenderType"="Transparent" "Queue"="Transparent" }
        LOD 100
        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite Off

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/core.hlsl"

            CBUFFER_START(UnityPerMaterial)
            float _Bars;
            float _Frequency[512];
            float4 _ColorBottom;
            float4 _ColorTop;
            float _ColorIntensity;
            float _FadeAmount;
            float _FadeCurve;
            CBUFFER_END

            struct Attributes
            {
                float4 posLS : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float2 uv : TEXCOORD0;
                float4 posCS : SV_POSITION;
            };


            Varyings vert (Attributes v)
            {
                Varyings o;
                o.posCS = TransformObjectToHClip(v.posLS);
                o.uv = v.uv;
                return o;
            }

            float Bars(float2 uv, float height)
            {
                uv.y = abs(uv.y - 0.5) * 2;
                float barHeight = step(uv.y, height);
                float barWidth = step(0.2, frac(uv.x * _Bars));
                
                return barHeight * barWidth;
            }

            float4 frag (Varyings In) : SV_Target
            {
                float barIndexFloat = In.uv.x * _Bars;
                int barIndex = (int)min(floor(barIndexFloat), _Bars - 1.0);
                
                float height = saturate(_Frequency[barIndex] * 2.0) + 0.01;

                float barMask = Bars(In.uv, height);
                
                float distanceFromCenter = abs(In.uv.y - 0.5) * 2.0;
                
                float normalizedBarPosition = saturate(distanceFromCenter / max(height, 0.001));
                
                float colorLerpFactor = pow(normalizedBarPosition, _ColorIntensity);
                
                float3 barColor = lerp(_ColorBottom.rgb, _ColorTop.rgb, colorLerpFactor);
                
                float fracX = frac(In.uv.x * _Bars);
                float barCenter = 0.6;
                float distanceFromBarCenter = abs(fracX - barCenter);
                float maxDistance = 0.4;
                float normalizedDistance = saturate(distanceFromBarCenter / maxDistance);
                float curvedDistance = pow(normalizedDistance, _FadeCurve);
                float sideFade = 1.0 - smoothstep(0.0, _FadeAmount, curvedDistance);
                
                float alpha = barMask * sideFade;
                
                float3 col = barColor * barMask;
                
                return float4(col, alpha);
            }
            ENDHLSL
        }
    }
}
