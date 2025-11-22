Shader "Custom/VisualSoundShader_Circles"
{
    Properties 
    {
        _Segments("Segment Count", Integer) = 8
        _CircleCount("Circle Count", Range(1, 8)) = 1
        _SpikeIntensity("Spike Intensity", Range(0.0, 1.0)) = 0.2
        _OutlineThickness("Outline Thickness", Range(0.001, 0.05)) = 0.01
        _SpikeBaseWidth("Spike Base Width", Range(0.01, 0.2)) = 0.05
        
        [Header(Circle 1)]
        _Circle1Radius("Circle 1 Radius", Range(0.1, 0.5)) = 0.3
        _Circle1RotationSpeed("Circle 1 Rotation Speed", Float) = 1.0
        _Circle1Color("Circle 1 Color", Color) = (1.0, 1.0, 1.0, 1.0)
        _Circle1Color2("Circle 1 Color 2", Color) = (1.0, 0.0, 0.0, 1.0)
        _Circle1ColorSpeed("Circle 1 Color Speed", Float) = 0.5
        
        [Header(Circle 2)]
        _Circle2Radius("Circle 2 Radius", Range(0.1, 0.5)) = 0.25
        _Circle2RotationSpeed("Circle 2 Rotation Speed", Float) = -1.0
        _Circle2Color("Circle 2 Color", Color) = (1.0, 0.0, 0.0, 1.0)
        _Circle2Color2("Circle 2 Color 2", Color) = (0.0, 1.0, 0.0, 1.0)
        _Circle2ColorSpeed("Circle 2 Color Speed", Float) = 0.5
        
        [Header(Circle 3)]
        _Circle3Radius("Circle 3 Radius", Range(0.1, 0.5)) = 0.2
        _Circle3RotationSpeed("Circle 3 Rotation Speed", Float) = 0.5
        _Circle3Color("Circle 3 Color", Color) = (0.0, 1.0, 0.0, 1.0)
        _Circle3Color2("Circle 3 Color 2", Color) = (0.0, 0.0, 1.0, 1.0)
        _Circle3ColorSpeed("Circle 3 Color Speed", Float) = 0.5
        
        [Header(Circle 4)]
        _Circle4Radius("Circle 4 Radius", Range(0.1, 0.5)) = 0.15
        _Circle4RotationSpeed("Circle 4 Rotation Speed", Float) = -0.5
        _Circle4Color("Circle 4 Color", Color) = (0.0, 0.0, 1.0, 1.0)
        _Circle4Color2("Circle 4 Color 2", Color) = (1.0, 1.0, 0.0, 1.0)
        _Circle4ColorSpeed("Circle 4 Color Speed", Float) = 0.5
        
        [Header(Circle 5)]
        _Circle5Radius("Circle 5 Radius", Range(0.1, 0.5)) = 0.4
        _Circle5RotationSpeed("Circle 5 Rotation Speed", Float) = 1.5
        _Circle5Color("Circle 5 Color", Color) = (1.0, 1.0, 0.0, 1.0)
        _Circle5Color2("Circle 5 Color 2", Color) = (1.0, 0.0, 1.0, 1.0)
        _Circle5ColorSpeed("Circle 5 Color Speed", Float) = 0.5
        
        [Header(Circle 6)]
        _Circle6Radius("Circle 6 Radius", Range(0.1, 0.5)) = 0.35
        _Circle6RotationSpeed("Circle 6 Rotation Speed", Float) = -1.5
        _Circle6Color("Circle 6 Color", Color) = (1.0, 0.0, 1.0, 1.0)
        _Circle6Color2("Circle 6 Color 2", Color) = (0.0, 1.0, 1.0, 1.0)
        _Circle6ColorSpeed("Circle 6 Color Speed", Float) = 0.5
        
        [Header(Circle 7)]
        _Circle7Radius("Circle 7 Radius", Range(0.1, 0.5)) = 0.45
        _Circle7RotationSpeed("Circle 7 Rotation Speed", Float) = 2.0
        _Circle7Color("Circle 7 Color", Color) = (0.0, 1.0, 1.0, 1.0)
        _Circle7Color2("Circle 7 Color 2", Color) = (1.0, 0.5, 0.0, 1.0)
        _Circle7ColorSpeed("Circle 7 Color Speed", Float) = 0.5
        
        [Header(Circle 8)]
        _Circle8Radius("Circle 8 Radius", Range(0.1, 0.5)) = 0.1
        _Circle8RotationSpeed("Circle 8 Rotation Speed", Float) = -2.0
        _Circle8Color("Circle 8 Color", Color) = (0.5, 0.5, 0.5, 1.0)
        _Circle8Color2("Circle 8 Color 2", Color) = (1.0, 1.0, 1.0, 1.0)
        _Circle8ColorSpeed("Circle 8 Color Speed", Float) = 0.5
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
            float _Segments;
            float _CircleCount;
            float _Frequency[512];
            float _SpikeIntensity;
            float _OutlineThickness;
            float _SpikeBaseWidth;
            
            float _Circle1Radius;
            float _Circle1RotationSpeed;
            float4 _Circle1Color;
            float4 _Circle1Color2;
            float _Circle1ColorSpeed;
            
            float _Circle2Radius;
            float _Circle2RotationSpeed;
            float4 _Circle2Color;
            float4 _Circle2Color2;
            float _Circle2ColorSpeed;
            
            float _Circle3Radius;
            float _Circle3RotationSpeed;
            float4 _Circle3Color;
            float4 _Circle3Color2;
            float _Circle3ColorSpeed;
            
            float _Circle4Radius;
            float _Circle4RotationSpeed;
            float4 _Circle4Color;
            float4 _Circle4Color2;
            float _Circle4ColorSpeed;
            
            float _Circle5Radius;
            float _Circle5RotationSpeed;
            float4 _Circle5Color;
            float4 _Circle5Color2;
            float _Circle5ColorSpeed;
            
            float _Circle6Radius;
            float _Circle6RotationSpeed;
            float4 _Circle6Color;
            float4 _Circle6Color2;
            float _Circle6ColorSpeed;
            
            float _Circle7Radius;
            float _Circle7RotationSpeed;
            float4 _Circle7Color;
            float4 _Circle7Color2;
            float _Circle7ColorSpeed;
            
            float _Circle8Radius;
            float _Circle8RotationSpeed;
            float4 _Circle8Color;
            float4 _Circle8Color2;
            float _Circle8ColorSpeed;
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

            float4 RenderCircle(float2 center, float distanceFromCenter, float baseRadius, float rotationSpeed, float4 circleColor, float4 circleColor2, float colorSpeed)
            {
                float angle = atan2(center.y, center.x);
                
                float rotationOffset = _Time.y * rotationSpeed * 2.0 * 3.14159265359;
                angle += rotationOffset;
                
                angle = fmod(angle, 2.0 * 3.14159265359);
                if (angle < 0.0)
                {
                    angle += 2.0 * 3.14159265359;
                }
                
                float normalizedAngle = angle / (2.0 * 3.14159265359);
                
                float segmentIndexFloat = normalizedAngle * _Segments;
                int segmentIndex = (int)min(floor(segmentIndexFloat), _Segments - 1.0);
                
                float frequencyValue = saturate(_Frequency[segmentIndex] * 2.0);
                
                float spikeOffset = frequencyValue * _SpikeIntensity;
                float targetRadius = baseRadius + spikeOffset;
                
                float segmentCenterAngle = (float(segmentIndex) + 0.5) / _Segments * 2.0 * 3.14159265359;
                
                float angleDiff = abs(angle - segmentCenterAngle);
                if (angleDiff > 3.14159265359)
                {
                    angleDiff = 2.0 * 3.14159265359 - angleDiff;
                }
                
                float isInSpikeRange = step(baseRadius, distanceFromCenter) * step(distanceFromCenter, targetRadius);
                
                float normalizedDistance = 0.0;
                if (targetRadius > baseRadius)
                {
                    normalizedDistance = (distanceFromCenter - baseRadius) / (targetRadius - baseRadius);
                }
                
                float currentWidth = _SpikeBaseWidth * (1.0 - normalizedDistance);
                
                float angularWidth = currentWidth / max(baseRadius, 0.01);
                
                float isInSpikeWidth = step(angleDiff, angularWidth);
                
                float spikeAlpha = isInSpikeRange * isInSpikeWidth;
                
                float distFromBase = abs(distanceFromCenter - baseRadius);
                float baseOutline = step(distFromBase, _OutlineThickness);
                
                float alpha = max(spikeAlpha, baseOutline);
                
                float timeFactor = (sin(_Time.y * colorSpeed) + 1.0) * 0.5;
                float3 blendedColor = lerp(circleColor.rgb, circleColor2.rgb, timeFactor);
                float blendedAlpha = lerp(circleColor.a, circleColor2.a, timeFactor);
                
                return float4(blendedColor, alpha * blendedAlpha);
            }
            
            float4 frag (Varyings In) : SV_Target
            {
                float2 center = In.uv - 0.5;
                float distanceFromCenter = length(center);
                
                float4 finalColor = float4(0, 0, 0, 0);
                int circleCount = (int)_CircleCount;
                
                if (circleCount >= 1)
                {
                    float4 c1 = RenderCircle(center, distanceFromCenter, _Circle1Radius, _Circle1RotationSpeed, _Circle1Color, _Circle1Color2, _Circle1ColorSpeed);
                    finalColor = lerp(finalColor, c1, c1.a);
                }
                if (circleCount >= 2)
                {
                    float4 c2 = RenderCircle(center, distanceFromCenter, _Circle2Radius, _Circle2RotationSpeed, _Circle2Color, _Circle2Color2, _Circle2ColorSpeed);
                    finalColor = lerp(finalColor, c2, c2.a);
                }
                if (circleCount >= 3)
                {
                    float4 c3 = RenderCircle(center, distanceFromCenter, _Circle3Radius, _Circle3RotationSpeed, _Circle3Color, _Circle3Color2, _Circle3ColorSpeed);
                    finalColor = lerp(finalColor, c3, c3.a);
                }
                if (circleCount >= 4)
                {
                    float4 c4 = RenderCircle(center, distanceFromCenter, _Circle4Radius, _Circle4RotationSpeed, _Circle4Color, _Circle4Color2, _Circle4ColorSpeed);
                    finalColor = lerp(finalColor, c4, c4.a);
                }
                if (circleCount >= 5)
                {
                    float4 c5 = RenderCircle(center, distanceFromCenter, _Circle5Radius, _Circle5RotationSpeed, _Circle5Color, _Circle5Color2, _Circle5ColorSpeed);
                    finalColor = lerp(finalColor, c5, c5.a);
                }
                if (circleCount >= 6)
                {
                    float4 c6 = RenderCircle(center, distanceFromCenter, _Circle6Radius, _Circle6RotationSpeed, _Circle6Color, _Circle6Color2, _Circle6ColorSpeed);
                    finalColor = lerp(finalColor, c6, c6.a);
                }
                if (circleCount >= 7)
                {
                    float4 c7 = RenderCircle(center, distanceFromCenter, _Circle7Radius, _Circle7RotationSpeed, _Circle7Color, _Circle7Color2, _Circle7ColorSpeed);
                    finalColor = lerp(finalColor, c7, c7.a);
                }
                if (circleCount >= 8)
                {
                    float4 c8 = RenderCircle(center, distanceFromCenter, _Circle8Radius, _Circle8RotationSpeed, _Circle8Color, _Circle8Color2, _Circle8ColorSpeed);
                    finalColor = lerp(finalColor, c8, c8.a);
                }
                
                return finalColor;
            }
            ENDHLSL
        }
    }
}
