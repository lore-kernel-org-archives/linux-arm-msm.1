Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919304;
	b=hIeV34ExfRnH+w9S/OE7KM+MqmiXRjtGGSZzWFqgaXXNvF8BdXrm4SZLV8IK7XZb59MV
	 TClfZPDcerQW7JTX/Fh2qYxwTv+R8O7Xa8DA2eV4WldCefj/q9AxQQ8gki13kiAoVySwo
	 v533pFzD2Xzqy8O1Zq8vha5799Rq+tRGfFXkG3NQ35XrGQbsTIYV+wwSTxexNv1ayhyuh
	 CcXEfHVZRux51h9UrmQBnJsYxQEqk0fo6mCicTGM/4mXyrlHSo9XivHl0WCxfeTMnZAOQ
	 xMHqT21inz/Pu+NVuB3RmzXmIx8GjlFyMp1DtFNtvvOjve0ZiS259iVgOs0ec6a1sfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
	b=pJo210t9KTpaYESuXFgqTol1iU/ZpdwD9hxSSircUJKnOGdw9vf+JR3tPQxWLhWcQpDH
	 MQHlUqOg0Uh0YDUk85vlXyx5uVgnh9kl5pQ1Zb3zp3CSSS90AHZ9qLnSUOFkbRjHkQaq8
	 uTFb2ednFK00pR5k+mCOcr3n/eI/ULFbalnUjGlsHtfM/91Pt4CVg3SJYkM65TP/BlQsZ
	 T32u5RgdSGJlWh0BLWud4UuTeI7MUbyv7SYn/dTbfc3ZyyCPWpzFfJzgTYm7y1RcFo6YN
	 BvuvUDjC8wrj/EL1QseTek76pr8SkrTTwvHi0uM6gfD94MAjMRNBylenOGnFBGvMzwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7B3606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E7B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=S4RSjnpX
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so17631715e9.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919302; x=1797524102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=S4RSjnpXBGc7qr6FY+xbOxuz/XRHxAkLVVyNyGJBZekdiGfTcGQvrGR6wLVhWb6IjS
         ixUPHUFUhz4yI/3rvOgpU2ta4Lwe2yszHbH9FkU2Hnl6MJfPoBZQGM80tlPDOVcfGSu9
         zNR+f+r3hsEvWVxRb9TgYuf/HMTRjzcyGK/xs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919302; x=1797524102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJidTKXMxtEEMmtXSchDhz5qdrb+FQOSsaGLu+auMfg=;
        b=SQpOBoM5DmSmJGBUmG2hROPYPOxdJkax0TWCFWMEoacR0zHRisKEp5cgEI9aD4s41H
         LjBy+uRe+T6lIqdVwJkp5vzD/Mc0DfWbQouIqvBPMZRTYH8flAUkp9s4gMIM+dRoVd7m
         7prUkqafb2as2/uhXCrFJ4d10dJD5G02huJ0DBTViwbwpwIeMeNNBDvY+vTlI+2qut53
         o1GwyQe03NrH5YEYvpKeCnstzA1JCPJIxdWK/FbsYw6M1fzKEPlf5Kd6Q7o2XWJMfXvM
         7dBwhGdzzjjwPZ4yTetbb7PbBw5wWjefYGzZXIeElXuZq4O0A5vET50RwB8QWylU6Eci
         mpQA==
X-Forwarded-Encrypted: i=1; AL+hErHIUGSmpImKIZqcu4WZobRyjHJaD4c6fA5mxxIE5HWyGgvwcnmD06hDTZ8VR78H29OlYvxJ5uJPGg1JX6eu@vger.kernel.org
X-Gm-Message-State: APuU4Z8pHPPve+70gaxormjj67BuWwA71FKy9ouRaXf9oF3E2DfTOhPq
	V1vGxE7iRYPjN32/4dWuREhrtE9grp6lmuyAYvpofqGiZN9SrsALZnCJi7GxmXe3ooA=
X-Gm-Gg: AZFdTZeNWojBaJL5DKzaNIucehsNAaLjrQnIR7TQbKGbEHBX6YP9PsAUUKpWsKGCcdN
	Q3nr4kiQ6EHAjpoxjfIhwPFq+4rsPwwqsvnV1rPC8SpX9NlBKYTmOgRDvoTc4MOf8a/mO54AvsQ
	zHadxJwIx+ZlUY3f4UJpkxw+QRlAu2KccZHhMhQGnPjnOktQDrlWTEoya7iY0MrZZmtXQCu5N71
	1ycJLL+iR8iw2xrrXhMULqB2HOC+SDh8KUyXxk9J67Rn6bnP/kqhMfsnpbx8UqArMrMCbkDLHtH
	0tw9FB+X7zlJM+TFLxfkZSAa1v0ck0juWz8bxZz797/JM99Av5z9GxODdYGlaCpHvfGgZFDyTOG
	XDyFCoX0lZlKxzjuYH4MkHlKrtAwDJpdWn1AEuA56Au5eOmv2UOhD2coB+Nn3hvpqG+8APxYZyi
	IJx32YlPx0cfR7AGoTQDC++5/4RF7+wUyMxcSJhggQPJjMwkBI8etWpCczKFP9GcgLBdHjI3/pN
	kUXmu/GdIP6c0EHK6tl9KO381Yf5ZbwFYCv62FA/6fPsXPG41OobJaBAuE7YPhuAWNo6T/uCsGL
	q9ENo+uthaRDJ0BcWpObJFvMgTUyk2/fi/gf6+hHZZ7c7pntyxYI/CwwBwveFQ==
X-Received: by 2002:a05:600c:4eca:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bc0ed409d2mr114965175e9.5.1796919302441;
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:02 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
Date: Thu, 10 Dec 2026 17:14:55 +0100
Message-ID: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1

