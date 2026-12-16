Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417174;
	b=L25SySUPD1k7cBZpPZs6mmoplFQHSU15s7rDsDC72uGOpq9245LtGNcYmT0/gzES9t78
	 UpOxEWQW4FRXY411k4v+hqqKV0aFpY03VPs9EpNbCZEsyiv/LGlrz7AkCZlP9FA64gkWn
	 qQtlx5CMKHOUe7GFr6bub4cXFrF2bWvhAYkBN4YUV15ZefYjRMZYEfI0MFMUk8nK3hKPL
	 PFruZhnzXIr6yhtom5CcaGTbax0Ha4oa3m0QIFXTDYIvCOsw/9sCCkSQX06HqItTDLyH7
	 G0ajQ/dMMSpdXlQ7MfGH2sd/2gYOrjRZE2vrsG6WVXiv7Sekjs7mUEFxIHfLtVZGPoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
	b=nQMLCPZqjJEHQzP3g+qz3xNj3iXNpcH/TTYJxDzjkg8kQD96wNqnQ8jkicoq0N+uPJf2
	 td4F4L5z62yB40/GN+nqAqrHjhy1NHfyuOoMjsoh7MA/+Xn6XwJlVCYTlDJa4hV1HoYNj
	 BNfAYfleBTsRzp+3NIVZ8UKcy+Zd5kn0ulz1pCl+w/LzNqiSQExGdBqFJJc5FHWBDXlie
	 ctaNdk9e77WPaJjOKqjC844jgTncabtXDpdmzFhA4YIXcKXtcy3ly1YIGEeqvatJ5SZFa
	 nQoJh9+ONpUbJYoyqVTOZr++E2BjBXONWkWunYpkapVygFs6IPj3+NRou2k7XGm7hfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="C/cuhpD7";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44627606A332
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44627606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C/cuhpD7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2028694a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417172; x=1798021972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=C/cuhpD7B0oF7PE1usoVMWHU5d0+0vVgRM/LlAHjjxAWuyeeJ8oQL0WjpXJhMfVjcx
         +mp6Ckm4vmUHrqKkBJgRBiAdYAs6Iprb3HSwxh+LMSImX/WdRbYOFTtWRMdlBUtZ5Qnn
         3YpoFS/F1JXDUQZWErCgvJygbOkwGljz1e5Rll3IU6tBOe8d1F3z211BCb37RGtXu4RZ
         5KiYyLaJtC7msJFMkeurhTMrAx5rNLtsCXEIp3P8GztZluL6GVuF1MbW+xDVXEtXZOEJ
         mdBPf1qmvxlPDz2oDqAQhh8W6sDYfd29L0zNwqFtjc6Fytrfpw9+riJUWrUzMOmw25SK
         fZ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417172; x=1798021972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLx8TwNDN35rKn2XcP1/n/a4R/kSwC1sC3EZHE25ODg=;
        b=o2V4FvY40bEQbGVyG8NqNaUylynTRpsM0ZFX/ErH7oFPWgZvFa5TAdyu5Schcz+VHW
         hoQ5v3I67Nbp48PGcXvYx5qlOhQ9qf8NhekdF9v08gwXQYtjaoS4pJsKVEVde4plqH4g
         YFMf+20l5C1jUqYcqQszCMhjV6/U2TensYHdluo8+MB8nwyb3jeIAKGaBUD5Jrmc1rNz
         KDhUo7Gq8w1AMujaTU3vt0/3hmqht6r33U+/lePHGJ9vgCeHcRTv+kW1xJiClcNnEEzB
         WzYtyHOC2ZniH2DKzpe0z6tTcwVbk8Fo2ATKGRMYQzeuDWrcAVOcLzi83kNAQ6jWg/fM
         KWfw==
X-Forwarded-Encrypted: i=1; AL+hErGzrjF94f1nI1Gg3wastKUX4VdpoLK2TEdoNHgZ9RoZNNQoZwK7WsCwy8SOCt9EShX1qYargCEobWngkiVW@vger.kernel.org
X-Gm-Message-State: AB4q+uEIKuD0HAGyRGlSODoNd/RWBYE2Rn5uY4rhLk69Pd8NWOrMgxn+
	d0lRdVxXsS8TJBb9JQuDvjnx7jlNLSZ+VpSPel+PqDQQyiBxst1Dn8rgePVcrTAudSQ=
X-Gm-Gg: AZFdTZcCrGoTvjnR9y5QwnzgUAFZhxjmaFrhwKz6t0LKwHMVRwQyA8c9Abts9BQyy/7
	hWj1CVKUk/1ligdGkuQTrUBvDz01WR4de5q0HXt2KWEOCfR4iHIsK79MbaNRr7WuwRiLg4rEbWD
	r+guaJecBbnYpC8tnbQHzgMV95tGciEJH9mvTf2EZsQie2EFFEFfUoG1Eb/OLtJkRGi/6uoaCQg
	Muu2h3DYdddqTiSnxiD3Lcba8+Rl4xBwnVqPk9MkBgVK2EyHP9FgCC09HZsAeWAeN9ArCblLEH9
	+18RQlegNBvZD8Ufsrm1DEWbvS1CJ018owOaQ1I2Qxldn8OR5jVKCamxzv9smyyBnZjqXnekaKO
	p3X73ywwKe3eJB04jdv9ECrxv01SYSN0X9fLa3WUiMYRBVlNNhNfquGNCNbAIq3/ytf+tp1ea6Q
	Ilz1U9LRRh3I8kNCeeZBkSHiXaSWSCkxA1uvrBTMyCyBl7E/CUjcRw8Hf5gQsISer6RoIDmYs5p
	tayWD04mZ3Yt9LININH6c13pN8AWxDfZZRurKcUcKoo3bnYgIHsY3mZh6oXJMC3AvWEzfDaH11m
	1zsGypDphxnUo7iC+Edv1vFgnm9X92+jcdKSDA==
X-Received: by 2002:a05:6402:13cd:b0:6bc:703f:63d3 with SMTP id 4fb4d7f45d1cf-6c95af41628mr1171385a12.0.1797417171137;
        Wed, 16 Dec 2026 02:32:51 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:50 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,dsi-phy-7nm: Add SC8180X
Date: Wed, 16 Dec 2026 13:32:41 +0300
Message-ID: <20261216103243.345527-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

SC8180X has two 7 nm DSI PHYs. The downstream SDMshrike device tree
identifies both as v4.0, the same revision as on SM8150. Using the
SM8150 PHY configuration restored readable output on the Huawei
MateBook E Go LTE.

Document the SC8180X compatible with qcom,dsi-phy-7nm-8150 as its
fallback.

Suggested-by: Krzysztof Kozlowski <krzk@kernel.org>
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
New in v3. An OpenAI coding assistant compared the PHY descriptions,
prepared this patch and message, and ran the host checks.

 Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
index f397ba3f..d6358daf 100644
--- a/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
@@ -39,6 +39,10 @@ properties:
               - qcom,qcs8300-dsi-phy-5nm
               - qcom,sc8280xp-dsi-phy-5nm
           - const: qcom,sa8775p-dsi-phy-5nm
+      - items:
+          - enum:
+              - qcom,sc8180x-dsi-phy-7nm
+          - const: qcom,dsi-phy-7nm-8150
 
   reg:
     items:
