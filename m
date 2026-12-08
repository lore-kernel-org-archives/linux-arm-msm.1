Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728534;
	b=lkVgotGkC2p0baamjqYjoy6oOkuXGbml+yriX+adaK4nN+I8mwFgurxNeawRoaxIH4FF
	 vx7gogiDtyaEET59LEyKIDNy6uteVzf2c1IxIGPHpkik+Gd4rU5km21Fg22l3T4zjQo8n
	 FJSmKMc0PyvSOQ/t3vwv8olMrfjike/ptVxZO2yw6glK0+djHyrq25KcCu1MRH20k8PS2
	 MSZYVY6XwcthWBMPs+9SxIoP3IDM6HIJvwjKgHRw3Fzj/oAf921lQUWGIoVxxLj2h1TjH
	 XLyYorvnOIarKH8nsubywLCgy5HKTRMy1dmyqxavTcPLokm45wzHF3scqLlkqm+2ZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
	b=5IUXbqTDqKHJ6AXsQIYtqSt3EJlbOhTsN6OlyMKn4F9xadSAAKmVR698Korxr4HuAmd6
	 uP5qgNH1RLLQHBnhW9argdzvZOzI3uWR8rAVLdft2GH6Azurlmj92r4pb5SqcqdoYWnKG
	 NZBWgYBfYOlRyRwFXyAiryr7bioCPBtIqotHuWnRNcqvkdxH89QW8fWBj8FV4TZvQIzaS
	 NVQFsgWquh/MqGwKdHgqr+nNwbyPM/mZh7l1g51egBiF8M+LCNIcjoRad/2CF/wmHbteP
	 UmsbiN4HYw2ulrfuEyHIa45pTvWeCWMuwrahUlBNu9nd+PfdZn6XMekfI6u/wcwW4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="atN/pn/6";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E3E606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E3E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atN/pn/6
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso537973b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728534; x=1797333334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
        b=atN/pn/67647HwSVSkwdu8zoP3yyThk0SA3geInRO4are6VRtrNB0IplTZ6WmezRnp
         V3LukzeP9shP4n3pJdQPGybxKtmHmmrhKffu64avlquUQSST0EL40Ln4C09kIYdEs/UB
         fqtCWSKfn0ZVh37lyM7CLAap0WSaCcGIu59Y9FyL6lgbAZd6znWLUcXhdLQO84DwB6V4
         Su/ffcALhjmhr/zg9FGzlE6/cctaKvkZNLRTNb10Gf/lDxzpYedmpSyDciihJrxbH/Yf
         bjS/wgK4iOIApuCRXQ7XaJVMMAHMq5kryUhdB7lzYFJTGdPblTQK94NU/1QQUct02pnD
         wsbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728534; x=1797333334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpZo6H/+JjmDKQK5UcVD38Kp1k4AQYXkkQn96/wHooc=;
        b=xnXNyp02bTCQ9f0SR6C5KezR0Aie3aXApsMBGKzXT2F5o2AHUNT+hl2nKB/yAnkPo2
         zPAe/iPTC+XvBgB6ThjXA+3pIKCO+bxOqKoxIzlLxMv+F72z6p1MJHqexIFlV7aHNjKM
         OK/odM1X2j+HjofN58I8qFR1Qaf1Q9YpUKl8qoX4aHuFxOfh4UEElvzyRl8/XRhDTG7W
         CQBLoswIMVOY3mbGSRQ2XXEsoLIr+86o/vXGzocqq2xScKQXXl5BFXD8KzCOPqSpJXYr
         /pWF/ZB4HXE5jGTCAhIFJNBkNcF/xpVyIrroi2lSaprqAwuLPvifLLJ6VP0+uj1A41uz
         edAg==
X-Forwarded-Encrypted: i=1; AL+hErHk4+pEKpII6wAvIwdAq4AxFPbyHG99E4EQhJNOkc3hR/toUz4g2St3xP/aKWHT/OR+vXE8kckmudHkZDgS@vger.kernel.org
X-Gm-Message-State: APuU4Z+mitxclXyha88nsMjFrhxpNQPRefATbUcXoUnRFoMFvtDLF0Q2
	1EgWprXzBI/34azT6SrrZaTAWjRRgdSo5kJXA22rNv2B5C2aOabbw592
X-Gm-Gg: AZFdTZemcQGE8yzOk/oxNNNl89Jory8MQXd+/E53LBU77cyOz+9vSxNRqrHa+LHor06
	6FlxpbZrSWCYApuG4PB2zfommb02pwlwnU27BWEJQZFCQEEhj4FRnZuh09WxzMqHrKSKTd5d8lf
	Ef4NZ8HiJGpEty+va41ngymHDY7VbfyI/jpahH1LNoZeJCxIe1c90tZwHqqnsmDyCSORNB9s6ln
	C5huvd7GUeU6Vp9+WJ8CfjVf5cmT/dwZtQMpMuNHSlORFlPWeOeDBRwtGRBLI2sJXhU9NlwTcrY
	eEUVOWuBJ0t7dg2kaNEMLw9nvKeVrjUcDwfUSY9hV/NH8iJSniRppVXaqfepKLVJVZAImDZPJV9
	yTH1gKqeeDNhzdAx/EnGSGPDDSvu/GfOHMjTHKyChYRuiNZoM6zfV5iOLh0P2MEzF4sItWZyZ0D
	jq0EMvX5ik33YGHMVvOUtg28K7ZiBz5pKu0qbIIQbz4boJk03YilfalMmp+uV0COisU8C3eXknA
	3PGDDWY2zYZhaKaOT3vMLPmK7bNBuBbRXfJlxeUc5gHw5O0Re7HPTO6SjGX3VqUw0j2Rjey1VLM
	CENFS2oZTnCRFzHFK48bcXLmcqDj9e5mylSMNbVTLxIdFsHYlzCW+7sUYcZVGC5/eFO16Q9939m
	QJOBwqfjTK5ycby2QTYCh0Lhz9DW6GRp7dUz4VW9oKija
X-Received: by 2002:a05:6a00:a263:b0:8b6:5d60:8059 with SMTP id d2e1a72fcca58-8e39b1f8aa8mr1414661b3a.6.1796728533888;
        Tue, 08 Dec 2026 03:15:33 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:33 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:13 +0700
Message-ID: <20261208111514.59108-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208111514.59108-1-phucduc.bui@gmail.com>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The clock is only enabled once during probe and remains
enabled until the device is removed. Use devm_clk_get_enabled()
to simplify clock management and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/inno_rk3036.c | 31 ++++++-------------------------
 1 file changed, 6 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index 3e5383862ed1..e8ef2da409cc 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -445,35 +445,17 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	priv->pclk = devm_clk_get(&pdev->dev, "acodec_pclk");
+	priv->pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
 	if (IS_ERR(priv->pclk))
-		return PTR_ERR(priv->pclk);
-
-	ret = clk_prepare_enable(priv->pclk);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "failed to enable clk\n");
-		return ret;
-	}
+		return dev_err_probe(&pdev->dev, PTR_ERR(priv->pclk),
+				     "failed to get/enable clk\n");
 
 	priv->dev = &pdev->dev;
 	dev_set_drvdata(&pdev->dev, priv);
 
-	ret = devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
-				     rk3036_codec_dai_driver,
-				     ARRAY_SIZE(rk3036_codec_dai_driver));
-	if (ret) {
-		clk_disable_unprepare(priv->pclk);
-		dev_set_drvdata(&pdev->dev, NULL);
-	}
-
-	return ret;
-}
-
-static void rk3036_codec_platform_remove(struct platform_device *pdev)
-{
-	struct rk3036_codec_priv *priv = dev_get_drvdata(&pdev->dev);
-
-	clk_disable_unprepare(priv->pclk);
+	return devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
+					       rk3036_codec_dai_driver,
+					       ARRAY_SIZE(rk3036_codec_dai_driver));
 }
 
 static const struct of_device_id rk3036_codec_of_match[] __maybe_unused = {
@@ -488,7 +470,6 @@ static struct platform_driver rk3036_codec_platform_driver = {
 		.of_match_table = of_match_ptr(rk3036_codec_of_match),
 	},
 	.probe = rk3036_codec_platform_probe,
-	.remove = rk3036_codec_platform_remove,
 };
 
 module_platform_driver(rk3036_codec_platform_driver);
-- 
2.43.0

