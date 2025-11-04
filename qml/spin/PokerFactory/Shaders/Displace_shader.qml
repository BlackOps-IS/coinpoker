import QtQuick 2.12

ShaderEffect {
    id: effect
    property real interval: 10
    property real offset: Math.random() * interval
    property real time: offset
    property real amplitude: 0.25
    property real magnitude: 5.0
    property real transparency: 1.0
    property bool random: true

    property real displace_shift: 0

    property real scanline_size: 1
    property real scanline_time: 0

    onRandomChanged: {
        displace_shift = random ? 0 : amplitude
    }

    onStatusChanged: {
        if(status === ShaderEffect.Error) {
            fragmentShader = ""
            vertexShader = ""
        }
    }

    NumberAnimation on time { loops: Animation.Infinite; from: offset; to: offset+interval; duration: interval * 1000 }

    Timer {
       property bool enabled: false
       property real offset: 30 * 1000

       interval: Math.random() * offset
       running: effect.random

       onTriggered: {
           enabled = !enabled

           if(enabled) {
               interval = 1000
               effect.displace_shift = effect.amplitude
           } else {
               interval = Math.random() * offset
               effect.displace_shift = 0
           }

           restart()
       }
    }

    Timer {
       property bool enabled: false
       property real offset: 15 * 1000

       interval: Math.random() * offset
       running: effect.random

       onTriggered: {
           enabled = !enabled

           interval = Math.random() * offset

           if(enabled) {
               if(!scanline_animation.running) {
                   scanline_animation.duration = 1500 + Math.random() * 1000
                   scanline_animation.start()
               }
           }

           restart()
       }
    }

    NumberAnimation {
        id: scanline_animation
        loops: 1
        from: 0
        to: 1
        target: effect
        property: "scanline_time"
        duration: 2000
    }

    fragmentShader:"
        uniform highp float time;
        uniform highp float displace_shift;
        uniform highp float scanline_size;
        uniform highp float scanline_time;
        uniform highp float magnitude;
        uniform highp float transparency;

        uniform lowp float qt_Opacity;
        varying highp vec2 qt_TexCoord0;

        uniform sampler2D source;

        float rand(float seed){
            return fract(sin(dot(vec2(seed) ,vec2(12.9898,78.233))) * 43758.5453);
        }

        vec2 displace(vec2 co, float seed, float seed2) {
            vec2 shift = vec2(0);
            if (rand(seed) > 0.5) {
                shift += 0.1 * vec2(2. * (0.5 - rand(seed2)));
            }
            if (rand(seed2) > 0.6) {
                if (co.y > 0.5) {
                    shift.x *= rand(seed2 * seed);
                }
            }
            return shift * displace_shift;
        }

        float scanline(vec2 uv)
        {
            float fraction = fract(scanline_time);

            return 1.0 - smoothstep(0.0, 0.05, abs(uv.y - fraction));
        }

        void main()
        {
            vec2 uv = qt_TexCoord0;

            vec2 rDisplace = vec2(0);
            vec2 gDisplace = vec2(0);
            vec2 bDisplace = vec2(0);

            if (rand(time) > 0.95) {
                rDisplace = displace(uv, time * 2., 2. + time);
                gDisplace = displace(uv, time * 3., 3. + time);
                bDisplace = displace(uv, time * 5., 5. + time);
            }

            float s = scanline(uv) * scanline_size;

            rDisplace.x += 0.005 * (0.5 - rand(time * 37. * uv.y)) * magnitude * s;
            gDisplace.x += 0.007 * (0.5 - rand(time * 41. * uv.y)) * magnitude * s;
            bDisplace.x += 0.0011 * (0.5 - rand(time * 53. * uv.y)) * magnitude * s;

            rDisplace.y += 0.001 * (0.5 - rand(time * 37. * uv.x)) * magnitude * s;
            gDisplace.y += 0.001 * (0.5 - rand(time * 41. * uv.x)) * magnitude * s;
            bDisplace.y += 0.001 * (0.5 - rand(time * 53. * uv.x)) * magnitude * s;

            vec4 color = vec4(texture2D(source, uv.xy + rDisplace).r, texture2D(source, uv.xy + gDisplace).g, texture2D(source, uv.xy + bDisplace).b, texture2D(source, uv.xy).a);

            color.rgb += color.rgb * s;

            gl_FragColor = color * qt_Opacity * transparency;
        }"


    vertexShader: "
        uniform highp mat4 qt_Matrix;
        attribute highp vec4 qt_Vertex;
        attribute highp vec2 qt_MultiTexCoord0;
        varying highp vec2 qt_TexCoord0;
        void main() {
               qt_TexCoord0 = qt_MultiTexCoord0;
               gl_Position = qt_Matrix * qt_Vertex;
        }"
}
