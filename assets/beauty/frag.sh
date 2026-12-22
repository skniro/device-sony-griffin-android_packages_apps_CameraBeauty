precision mediump float;

uniform sampler2D uTextureY;
uniform sampler2D uTextureUV;
uniform int uNV12;

varying vec2 textureCoordinate;

void main()
{
	bool flag = true;

	if (flag)
	{
		vec4 Y = vec4((texture2D(uTextureY, textureCoordinate).r - 16./255.) * 1.164);
		vec4 U;
		vec4 V;

		if(uNV12 == 1)
		{			
			U = vec4(texture2D(uTextureUV, textureCoordinate).r - 128./255.);
			V = vec4(texture2D(uTextureUV, textureCoordinate).a - 128./255.);
		}
		else
		{
			U = vec4(texture2D(uTextureUV, textureCoordinate).a - 128./255.);
			V = vec4(texture2D(uTextureUV, textureCoordinate).r - 128./255.);
		}

		Y += V * vec4(1.596, -0.813, 0, 0);
		Y += U * vec4(0, -0.392, 2.017, 0);
		Y.a = 1.0;
		gl_FragColor = Y;
	}
	else
	{
		mediump vec3 yuv;
		yuv.x = texture2D(uTextureY, textureCoordinate).r;

		if(uNV12 == 1)
		{
			yuv.y = texture2D(uTextureUV, textureCoordinate).r - 0.5;
			yuv.z = texture2D(uTextureUV, textureCoordinate).a - 0.5;		
		}
		else
		{
			yuv.y = texture2D(uTextureUV, textureCoordinate).a - 0.5;
			yuv.z = texture2D(uTextureUV, textureCoordinate).r - 0.5;
		}

		lowp vec3 rgb;
		rgb = mat3(1, 1, 1, 0, -0.39465, 2.03211, 1.13983, -0.58060, 0) * yuv;
		gl_FragColor = vec4(rgb, 1);
	}
}
