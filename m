Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823732;
	b=VjDHX+FuBtyAlMTptuwOrZczzpm8KM6svxRmb3JF8mOSgYvP9DATU2CKQWTVuR7AHehQ
	 4drna+/6AvCBzUxmquD4OBCBRqgFWYXhmcH8gNTDIn1YCBuphv5i9VMo/RkhbeU+9IrCA
	 X3fTnloJYwzA6O8//QWU+vETjckl6qLTNaUnsQ4OsbPw2EPD6Xyu4MngSTUEcaF0NGfCc
	 3drRDLqiDCeQfIaK1q52HYqko1wew4lqDwNEzS9niu4HI5ASev/Y2SEtN7YIQe3CFFNNh
	 Gkh7MnHp5REmI0Quq4GBMMbj7k0U7TQBL24qsl6KctFPt/HbpLYn94rgNYICr5o1JTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
	b=SeIg6zReH2V4j2TuIij1pbCcOtBmK6pKDSv7k15lkuoeeUnzy44f3EUQ2oAyjWGodGHJ
	 SOfZ+9NWmrGsoyAGcJxNTUdl44UsLwDTe1IGTrLo/o8kKO35sm3YOdhyPfuA36MBzzod9
	 bVESjrOboupkIUCJ6Kpo0yhR/aVytqQEt9xzwzfzbrFP3/3OKZ5GSgmcU46VlnlEdfzeZ
	 Tyj4s1WzQhSzBTXPGH7BeqYDd54B2R568S2uOMdu9e0bgUUz0D6MXP0RyzjyGZUjknOvm
	 Y1pSttMxSKGUbej6TYOTE98i6URCVn/tl3G415fz7a7kcAZDqNKpuVeZdILJmTsOGvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWa8E56w;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B28606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B28606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWa8E56w
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so807539c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823731; x=1797428531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
        b=KWa8E56wrttzrj7inIBvIHczXs7cNNJ+dHayYcstCxohBCbUbKgieXI9Q4Kv/ir4kP
         y4ctdXB59IrWy/2Pep/JFcXgNSHdxJfqlDHkG57+iUghH+7QwZKBBts4MzilrQ9LI8uZ
         iQaESbZmxZTFXSZHkV41tkQGA95t84LXVby/+wo2G3SpGVuUgFwHzw1oZtPM89qR7kID
         KIgd8u4EAHOeCBcpQ5MzEd9xjCfa1umEDNAc2bgXmrvgxoVdH3NGeEcs4l6GIEHB3mWW
         W7kY9Yx2+uamh+kaGGNk15jcqpkvkFsNngqTA0REDLvIKSG7ZHIU68SBAQZfvElq++J1
         nENA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823731; x=1797428531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdevPab6c7t5Ib0HVbDhEdMyciwny/sGqw4gut5x9qU=;
        b=l7xo5mesHd3f1ClsZRhMrnvsilTaCWHWtF5QVAkIQLN0DgOybRLzZMW8I5SM+QNm7D
         D9rtbNoTWWuTlDDd/zipOHrlkWCgF1q8LI//s6Lg8XfH8iHvSkOGMjnWd+f7coY89hrq
         frkRUteYLw/VISs0/JNI/DGIVtuCUufvKQyNp13XnnlaAlXy0a+HcNGLyMTbZA4Gxjwt
         BJBb014s5DkTepIAOe2P4L3+fOvFKmyY1YB7IC8xnQcG73tXeHvvpCQgw3Ee7w1qktyJ
         p+s8O5HA9wqjEGl17w1+KPB5PoWSxM9HtMQBoT6VSG1d4Z0BBmaruNQhX0T2MW+pLADD
         Ks8Q==
X-Forwarded-Encrypted: i=1; AL+hErEc+eA1acSKaZ/1Xf1kGXhrqUN26Ssxce56wsl2Moz+6mAk/VkbdxGNJBvURmyPxbrhT7cjafotUEZWELYa@vger.kernel.org
X-Gm-Message-State: APuU4Z+5gQijzsATiqTiukTwVvHRxaOXRvX4ZfSqD14rTENmF8sT62fh
	OJj+hi0dQn2tLE/lqLqrNMCRHmNHibNOZnvSji/s1tF5zR9sfvEiSLsy
X-Gm-Gg: AZFdTZfwEmd7FXkA9lo3ZGjY+s0pvhni6NjDNe3zxPIFy5ZBwS2uzTNPO8tja7rPEpJ
	YC0H3LtWjvhIe36pvqdyBewJNjL1DiARmpxQBSJxB68n3rbHQLdhd45J49Xsr9eWFHwahAM2mzs
	pBwX1RFlrB7y3NxiPkxK9eoVk/bS9wBK0/TT0GxH4rpC/aggsmkdVFuWWRQnnyxPfeJPBNdBcw1
	edAE22AvTx/rLy4/T7PCCY0iNh/lPfJe+/DZGngsbqCRMpwj7SwYaMuBFJHkX4gL0CyjpSJUE+l
	39VfTbWIk3B9yX3sgY++hlFOLd7QdRGBySyQX6L/RZ1DR3nKXxHmQSW48b4n+ctdO/SCg9ixvpH
	L3ntaVdHt6/fLbsCBo2cnJE7Cm/gVRB/ipkp5Q5moiUZ6ALUDHvzlVvY/r9XsHzkxAUDtc2jpYq
	9yrVC0/EbWezIM9k0RkMY5dGXC10B8EeZuMGwKIM+5/PHzKvksJasfzz6wCbkGx9uVofE6KOpuw
	V5ZDWxToHePY3KE4McDCKqZZtxw/zrpbd0xyMvmPTJPUE7ObZY8hFWv5NBkqrixEyVD+Y8rJ0E4
	Ca/3MPLTbxoCt5J9Wc1l1RmVsRI+7vCU7fyLVyqPuX8mXkUTgwadHCGye64wvGST/BeTM9S4MXx
	64190z2dRj0Mv2aaIMmxRuDqNwOA+zq6CTP6YAmP74YEZeyHaBRN88yRpTZi8KNJcanvCCZW+oN
	KP
X-Received: by 2002:a05:701b:2052:10b0:1b5:a8b5:34f with SMTP id a92af1059eb24-1b5fe88d25dmr2350100c88.15.1796823730754;
        Wed, 09 Dec 2026 05:42:10 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm9305775c88.2.2026.12.09.05.42.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:42:10 -0800 (PST)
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
Subject: [PATCH v2 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 20:41:43 +0700
Message-Id: <20261209134143.1296-3-phucduc.bui@gmail.com>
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

Use devm_clk_get_enabled() to enable the clocks during probe
and automatically disable them when the device is removed.

Since ahbclk is only used during probe, keep it as a local
variable instead of storing it in the private data. This also
allows removing the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---

Changes since v1: 
 - Remove unused fields from the private data structure and 
   use local variables where appropriate.

 sound/soc/codecs/msm8916-wcd-digital.c | 76 +++++---------------------
 1 file changed, 15 insertions(+), 61 deletions(-)

diff --git a/sound/soc/codecs/msm8916-wcd-digital.c b/sound/soc/codecs/msm8916-wcd-digital.c
index cffb7315ac2c..eba5b672770d 100644
--- a/sound/soc/codecs/msm8916-wcd-digital.c
+++ b/sound/soc/codecs/msm8916-wcd-digital.c
@@ -225,7 +225,7 @@ struct wcd_iir_filter_ctl {
 };
 
 struct msm8916_wcd_digital_priv {
-	struct clk *ahbclk, *mclk;
+	struct clk *mclk;
 };
 
 static const unsigned long rx_gain_reg[] = {
@@ -819,26 +819,6 @@ static const struct snd_soc_dapm_widget msm8916_wcd_digital_dapm_widgets[] = {
 
 };
 
-static int msm8916_wcd_digital_get_clks(struct platform_device *pdev,
-					struct msm8916_wcd_digital_priv	*priv)
-{
-	struct device *dev = &pdev->dev;
-
-	priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
-	if (IS_ERR(priv->ahbclk)) {
-		dev_err(dev, "failed to get ahbix clk\n");
-		return PTR_ERR(priv->ahbclk);
-	}
-
-	priv->mclk = devm_clk_get(dev, "mclk");
-	if (IS_ERR(priv->mclk)) {
-		dev_err(dev, "failed to get mclk\n");
-		return PTR_ERR(priv->mclk);
-	}
-
-	return 0;
-}
-
 static int msm8916_wcd_digital_component_probe(struct snd_soc_component *component)
 {
 	struct msm8916_wcd_digital_priv *priv = dev_get_drvdata(component->dev);
@@ -1169,7 +1149,7 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	void __iomem *base;
 	struct regmap *digital_map;
-	int ret;
+	struct clk *ahbclk;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -1179,51 +1159,26 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	digital_map =
-	    devm_regmap_init_mmio(&pdev->dev, base,
-				  &msm8916_codec_regmap_config);
+	digital_map = devm_regmap_init_mmio(&pdev->dev, base,
+					    &msm8916_codec_regmap_config);
 	if (IS_ERR(digital_map))
 		return PTR_ERR(digital_map);
 
-	ret = msm8916_wcd_digital_get_clks(pdev, priv);
-	if (ret < 0)
-		return ret;
+	ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
+	if (IS_ERR(ahbclk))
+		return dev_err_probe(dev, PTR_ERR(ahbclk),
+				     "failed to get/enable ahbix clk\n");
 
-	ret = clk_prepare_enable(priv->ahbclk);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable ahbclk %d\n", ret);
-		return ret;
-	}
-
-	ret = clk_prepare_enable(priv->mclk);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable mclk %d\n", ret);
-		goto err_clk;
-	}
+	priv->mclk = devm_clk_get_enabled(dev, "mclk");
+	if (IS_ERR(priv->mclk))
+		return dev_err_probe(dev, PTR_ERR(priv->mclk),
+				     "failed to get/enable mclk\n");
 
 	dev_set_drvdata(dev, priv);
 
-	ret = devm_snd_soc_register_component(dev, &msm8916_wcd_digital,
-				      msm8916_wcd_digital_dai,
-				      ARRAY_SIZE(msm8916_wcd_digital_dai));
-	if (ret)
-		goto err_mclk;
-
-	return 0;
-
-err_mclk:
-	clk_disable_unprepare(priv->mclk);
-err_clk:
-	clk_disable_unprepare(priv->ahbclk);
-	return ret;
-}
-
-static void msm8916_wcd_digital_remove(struct platform_device *pdev)
-{
-	struct msm8916_wcd_digital_priv *priv = dev_get_drvdata(&pdev->dev);
-
-	clk_disable_unprepare(priv->mclk);
-	clk_disable_unprepare(priv->ahbclk);
+	return devm_snd_soc_register_component(dev, &msm8916_wcd_digital,
+					       msm8916_wcd_digital_dai,
+					       ARRAY_SIZE(msm8916_wcd_digital_dai));
 }
 
 static const struct of_device_id msm8916_wcd_digital_match_table[] = {
@@ -1239,7 +1194,6 @@ static struct platform_driver msm8916_wcd_digital_driver = {
 		   .of_match_table = msm8916_wcd_digital_match_table,
 	},
 	.probe = msm8916_wcd_digital_probe,
-	.remove = msm8916_wcd_digital_remove,
 };
 
 module_platform_driver(msm8916_wcd_digital_driver);
-- 
2.43.0

