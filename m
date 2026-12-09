Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823719;
	b=SAT78XMf1m7jLtE89JdTNKr+FYxgvfsudW9CjoZ+pAHImP+poSpQevVCHl09JRzuLPKo
	 RIhKQBKljIpxjNfMmLQ4gNb//6u5tqaH+XBFEDmThQLWFJkd1nNSv7Ywwirh5wu72bACO
	 zGapJvlsXgZk9k1bISz+7kBeGUL8VX7T51uzNqKuPo4YH+Wr8hAMLQXGhVSVv/wImwDVB
	 YOTUtjLq3smb7KGS69IDddl1tneF8McMD/vxik/zaxei0G/dqb22lRd+aCvhx9BIrfPL7
	 HgeoV4H93sAmVPTR8a/zMphNX/w1uXCHcTLKs6cT+9wrdAv7wW6oxnkEZek1hBWsyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
	b=RXMJplW2IptYDGTRd0XBl3bSeZTjGKGYZVmJC0IYQFkFgfCt9bqVVrPniSXWCvGExn1S
	 2nADVp5r2auYqSZUW0H9MDp95X5Xj4nf45o/oqjHATRJbsiFNXwYps/YrVbacbzsIT+Bf
	 OeDZG5xDADuurQl9+QKUUHR8DkbN3t0QFXBnTZYZOuvJBk+KYRyfquRRZVpTiydOPhEdM
	 csdoi/mYohRLgtil39ED4vYrYGXdmxJZoBauod2YgtVW7jK2JrxE2sj/OQQYKQhCmoqli
	 yyTKF0rMoZGfJY0ivwUz/W/QMi0ZVNyIi1AeNsB54X0PQ5Ml3XjvBXdKynap3bymhnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbxIo8yN;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF45606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF45606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbxIo8yN
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so1498009c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823719; x=1797428519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
        b=GbxIo8yN1aQsJEIyFuDA1eyef2cqEtHJWbhSI6Z8CmrQiMu3L9lN9Gem0qRl3sGZUy
         6ai+2Ut8BDcOJ2kObG2pp/IpslBt3pKbN2q89W3Eu9dBMQU9wR6kY8UBi3TODFINvZQj
         Il+Zhn6anAms+GTH0kwJJz/+1xQKTsiNISA5GBzRGA3X2IuVWR5+qT5KR9WC2EwTV7VS
         g4Bf6GDK93bZGRToLvDSb6fBuiz+hE6gP4JRsQDxBH0V2FBn0sxQVUvoTOUZqaBCf3d2
         Rqr+EuTARbigQfd0jRTcH6uZDlLaZ4i+pupZe5PlzojfbID2KJaFFtZgvEjC55LndNii
         JM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823719; x=1797428519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ac9PNr5Xf6tn5z4Od1eRaQ794hdcRYdjxg1ufuM3XuI=;
        b=XS1ygf/MqVTqi//jd13l0016ICuTOGdlc6mxL5AWr0TN8JH01+t4W4XvIM9PviGy51
         JTKC3aok0B4W2AmEr1my+WD0vntV62D3D6mK6xhm8F+Cggorfl2qYT65oOlSpsnwX6NU
         orMrpW8kFJPQVH9+B+LxUDntnSjRHleJcpKvFjfIEGB3LfN+TmsOeKgtE5XBu6v0DMml
         hlHeGCextUsP3UK66psqR0Jmm75ixNsYOOrQdDbd918fZbxj3LFDUnvxGk4+WRusRpDa
         Y2jkqtEanTjNMM35wrFOI9/hONXxAQqiX1oqzt9TSXSNrX5CoWUHFfhcQXYuhbD86sGr
         RGbw==
X-Forwarded-Encrypted: i=1; AL+hErGZxrJpjySBOrtIe20I316+H8IkK0c31R7yOA/yYknQi7O8BhHtTJ3KnKnYxC8qlnr2tba90dKgQZKDgRJo@vger.kernel.org
X-Gm-Message-State: APuU4Z+qtyttTQ0qhDefqGurwBqHG/CR3dn81AehlVM9OTYXcW9yaszQ
	1k6cdTG5hOFJ9XktFpy1VwJvv2l0l007sLaVWrmxVes/GPXxPz7TpNrg
X-Gm-Gg: AZFdTZdLNRf2jb3ZFjlx7+oIDRc8aoJDHj5tlv+eWLOwj4Tp6UWW3W/pqzh9nTSiqK/
	yy0MZ91e8V6QN2tJoASVXV0EwaXA4JWpbHkzGuEYlg7WKjqEP9HgYQCvHjN6ZiMVEuMhP5Gjzmx
	fEnvENuW1pc7KQSViPfaAm2qsDRJrU4u9TqOAydqwVm29kdfn9CJH6IXTE5XtAoA74FHScDchic
	Jly9bB6RgFfZbTLkVp+XLb8ol5csv5ddAbiPoWiM65a1xqismooQEwIiGOPO1CxxM/KhTHBi2aU
	c5i8mkigLrm6b6JMbYMTjH0cT/t5TVaMiN2Y+Dtq0sV3bVFI2pvhEtD2Y0lXBygjuc0/EwQUwwv
	t2+MhzCi4XGwX2nnBESivCqWR2h+G98SA3JZgdC5Yo9rckINXDWX+lbu0iMYHVPKePIZ6S4AKmR
	Rib85A3sUQ+rnBf5NThu/Ms3B4fK+OlFCUNBgE+jsBTq0WghGiF3UYRHCVtgum8mHd1FBZWlF8U
	ypOWkA8ZiA3fbqR6zvORU3cem4mzoGPaMjqejn1wComx47WI5rcWTh2KHMZSzpF7ME6NCxGAp93
	EMY5axH0vN1XiNDQRzpdm4Z1LetIaWZXuOXo09dT013L7dpqzsgSwofNxFr9YMuuWxIIBxACi3E
	9O53elyU7nBlO9lLchLWd1DMF0dn/ZRwH95fsf6SxPV+mGXp8wuM8dJsfBdsSQHtrDceM6s08xF
	vb
X-Received: by 2002:a05:7022:3f07:b0:19b:39f4:88c9 with SMTP id a92af1059eb24-1b5fe8209a5mr2239980c88.10.1796823718496;
        Wed, 09 Dec 2026 05:41:58 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.41.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:58 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: codecs: inno_rk3036: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:42 +0700
Message-Id: <20261209134143.1296-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134143.1296-1-phucduc.bui@gmail.com>
References: <20261209134143.1296-1-phucduc.bui@gmail.com>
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

Use devm_clk_get_enabled() to enable the clock during probe
and automatically disable it when the device is removed.

Since the private data structure is no longer needed, use
local variables instead and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1:
 - Remove the private data structure, as it is no longer needed,
   and use local variables instead.

 sound/soc/codecs/inno_rk3036.c | 61 ++++++++--------------------------
 1 file changed, 14 insertions(+), 47 deletions(-)

diff --git a/sound/soc/codecs/inno_rk3036.c b/sound/soc/codecs/inno_rk3036.c
index 3e5383862ed1..f5dcc6804db8 100644
--- a/sound/soc/codecs/inno_rk3036.c
+++ b/sound/soc/codecs/inno_rk3036.c
@@ -24,13 +24,6 @@
 
 #include "inno_rk3036.h"
 
-struct rk3036_codec_priv {
-	void __iomem *base;
-	struct clk *pclk;
-	struct regmap *regmap;
-	struct device *dev;
-};
-
 static const DECLARE_TLV_DB_MINMAX(rk3036_codec_hp_tlv, -39, 0);
 
 static int rk3036_codec_antipop_info(struct snd_kcontrol *kcontrol,
@@ -412,26 +405,22 @@ static const struct regmap_config rk3036_codec_regmap_config = {
 
 static int rk3036_codec_platform_probe(struct platform_device *pdev)
 {
-	struct rk3036_codec_priv *priv;
 	struct device_node *of_node = pdev->dev.of_node;
 	void __iomem *base;
+	struct clk *pclk;
 	struct regmap *grf;
+	struct regmap *regmap;
 	int ret;
 
-	priv = devm_kzalloc_obj(&pdev->dev, *priv);
-	if (!priv)
-		return -ENOMEM;
-
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	priv->base = base;
-	priv->regmap = devm_regmap_init_mmio(&pdev->dev, priv->base,
-					     &rk3036_codec_regmap_config);
-	if (IS_ERR(priv->regmap)) {
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &rk3036_codec_regmap_config);
+	if (IS_ERR(regmap)) {
 		dev_err(&pdev->dev, "init regmap failed\n");
-		return PTR_ERR(priv->regmap);
+		return PTR_ERR(regmap);
 	}
 
 	grf = syscon_regmap_lookup_by_phandle(of_node, "rockchip,grf");
@@ -445,35 +434,14 @@ static int rk3036_codec_platform_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	priv->pclk = devm_clk_get(&pdev->dev, "acodec_pclk");
-	if (IS_ERR(priv->pclk))
-		return PTR_ERR(priv->pclk);
-
-	ret = clk_prepare_enable(priv->pclk);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "failed to enable clk\n");
-		return ret;
-	}
-
-	priv->dev = &pdev->dev;
-	dev_set_drvdata(&pdev->dev, priv);
-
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
+	pclk = devm_clk_get_enabled(&pdev->dev, "acodec_pclk");
+	if (IS_ERR(pclk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pclk),
+				     "failed to get/enable clk\n");
+
+	return devm_snd_soc_register_component(&pdev->dev, &rk3036_codec_driver,
+					       rk3036_codec_dai_driver,
+					       ARRAY_SIZE(rk3036_codec_dai_driver));
 }
 
 static const struct of_device_id rk3036_codec_of_match[] __maybe_unused = {
@@ -488,7 +456,6 @@ static struct platform_driver rk3036_codec_platform_driver = {
 		.of_match_table = of_match_ptr(rk3036_codec_of_match),
 	},
 	.probe = rk3036_codec_platform_probe,
-	.remove = rk3036_codec_platform_remove,
 };
 
 module_platform_driver(rk3036_codec_platform_driver);
-- 
2.43.0

