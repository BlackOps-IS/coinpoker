import QtQuick 2.12

ShaderEffect {
    id: effect
    property real interval: 10
    property real offset: Math.random() * interval
    property real time: offset
    property real magnitude: 0.5
    property real transparency: 1.0

    NumberAnimation on time { loops: Animation.Infinite; from: offset; to: offset+interval; duration: interval * 1000 }

    onStatusChanged: {
        if(status == ShaderEffect.Error) {
            fragmentShader = ""
            vertexShader = ""
        }
    }

    fragmentShader:"
        uniform highp float time;
        uniform highp float magnitude;
        uniform highp float transparency;

        uniform lowp float qt_Opacity;
        varying highp vec2 qt_TexCoord0;

        uniform sampler2D source;

        float rand(float seed){
            return fract(sin(dot(vec2(seed) ,vec2(12.9898,78.233))) * 43758.5453);
        }

        void main()
        {
            // Normalized pixel coordinates (from 0 to 1)
            vec2 uv = qt_TexCoord0;

            vec2 rDisplace = vec2(0);
            vec2 gDisplace = vec2(0);
            vec2 bDisplace = vec2(0);

            rDisplace.x += 0.005 * (0.5 - rand(time * 37. * uv.y)) * magnitude;
            gDisplace.x += 0.007 * (0.5 - rand(time * 41. * uv.y)) * magnitude;
            bDisplace.x += 0.0011 * (0.5 - rand(time * 53. * uv.y)) * magnitude;

            rDisplace.y += 0.001 * (0.5 - rand(time * 37. * uv.x)) * magnitude;
            gDisplace.y += 0.001 * (0.5 - rand(time * 41. * uv.x)) * magnitude;
            bDisplace.y += 0.001 * (0.5 - rand(time * 53. * uv.x)) * magnitude;

            // Output to screen
            float rcolor = texture2D(source, uv.xy + rDisplace).r;
            float gcolor = texture2D(source, uv.xy + gDisplace).g;
            float bcolor = texture2D(source, uv.xy + bDisplace).b;
            float acolor = texture2D(source, uv.xy).a;

            gl_FragColor = vec4(rcolor, gcolor, bcolor, acolor) * qt_Opacity * transparency;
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
