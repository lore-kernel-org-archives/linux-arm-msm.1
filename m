Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728539;
	b=x6v1lR1gcDnX3/5QnbBHoLYckyyN//oLoNUUF8Y5bMuQdYeuodXn2UOJDVtM++MHmHgK
	 lr5I+ucDddnjibFhgPMWkGH1lXpkdQfD7URWlKpRtRHeD6szvOFRtSzb4IrD/DdFeA+/2
	 OO2X9SqPUomcwDE66176yKpdjNAXCtkbh7t6M97RoHVA6FmRyLTEmG/+hN7FFKkfsdety
	 c7Ngs6p4LV8BE5xr63Ne1m1vEu1AQ/Xwr9XNUSrhEwrIaRHiEPxJ36WoabWseSzZX+FXF
	 zVuNOS10ctJYRiZZ7oow/cjAvxYzDzBDYsXodAjgD8HErGMCuD+pGbJsId8Ly7fs9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
	b=jx+0Jci067z++3E/wQyfqUIvLVde7cq4LZJRMOm8bV7UM0Au/JvCNNPR7ZyWBq2Hz2uz
	 rVoCNe/CZ3fuE3NcMC9ZzcaBE7HeJFc6Z0RSfVxF5ai0KknuMeKppAIoldSGC1EDeFTVj
	 zl+Ba30pmNPWdurz5PrAfa5MpZK82/yJ5ulpqplif0OGCATac9cmU9tuNYXF1oWyQ+Kn+
	 habmNa6SEh1+vclxLUF2q4QlrkBng1cviXeTzAhl6t+pM3x7rHAqUUxkv4qeYgvko2Y+f
	 Kp5dzB+Y5TewM/FdQ0x5A4CQoBkweGWluZ7P41UWPj6E/KV7O14+t5lvi9em/k74nFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k00nNLvw;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C233606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C233606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k00nNLvw
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1543751b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728538; x=1797333338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
        b=k00nNLvww2M1XLAI53nZcCqqKJn6mJxWkdLMUj/YE9n70jwhsVUvD/i80/kMH75CLD
         lh2hUWMSdlaRYaTHmZmQipKX33Of6oKWh7MLL+1aiX/ggqp7ee5/qwbmrSlks0e+VlZf
         zjzjuiLsWwcHwbfF658H0s0QuHQL3Hw/I440fzoCSUFTHFVgwijp5bZzhg0FF83D0rWE
         OzZSCi+g8+Id7PZZ7HCsI341KJ+CzEg4rXnZaq9JaDmXPNc1FzzaLiIKB/ZCydABriVb
         VZk4dWutw4e/EvGWaH+hT7HR5mC2W579NA8M2AqNC/Hn7M6fvPW1uoJ1wexgaUDYCDHH
         3zTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728538; x=1797333338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3vpst4Odz2RSD7I8o69PYs0Nd+XxFpY8TFrTWNY4hss=;
        b=w8jIeC6ZAFCXGRCjfA9+fqC3QBTqD34qHApWEwStk8+TvDg3wT+vh6gSysiR2zyjzB
         NoqIW9d6fkK0UEtfzPgU63vyCjcMpeZo/AEkPChM3rzTh9hWMEy2Z8+l2EbmiJlULk5Z
         htsJB8UO7AQH1r+8GMuvTZ5oliU/p41UrSPnUgxaPOO8xADRUB2ZpfmXQ01TWTRzOLx0
         t+zl7GPHVc3K7ILhNIniCdrdkP4IV5qgwR5hEQG9GcxOETWKMImXnJsOlDZtmz1GZYBu
         kVJMIVKz4KCL5xigBhaQGaW/VMMD9div13q0Wc/3MraaPyc+XzESw82sjE3c6Zs8aSdQ
         e4Ow==
X-Forwarded-Encrypted: i=1; AL+hErGasHrxOwY8iE9WLu9mNrNe4BWXTkrwlGj0ek4qgtnDjpXXGuVFPv8HJE4cSrV0qgMs9nTe9hULG0KBXQTg@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xl8Fs3ryYzQixVbttfuDRG0Lb1WFuWE+mMAJnrjU40onBXYnL
	x+B7UvnZS0kNVivMhId5HgIZGkfGJUEzJqXN2j/ijFqPvMRZSZ5YNkfc
X-Gm-Gg: AZFdTZcaKP3oIG2cJtjgoppvW/lhYbk+wld+p1HA811E/aBu8BpAhiBU9A8N7SmZZ8c
	LO0QsEBDXSmnuQ6iJYl/hMsOnOEuYsz5PkgK1BDihN1m7JgdRKADx+XxgsE7sXYqEYSWEmJaszX
	5jH2HIvzicTh17dlK8PCipLfXEwVZ3By87zzKVRfLLL2of1NtarkLzhmO8mshGzfN2V96xVlvQF
	fa/Dqiagwz2yEIw8UcjRJF8coLtmxGzuXcXlU++Jr5qob94BFLW2MeoIfbtCxHQhKH3UjI2MjLq
	xgMsBpFkMRj80k+z8ucWFfDi+izKUbaAYRv64dy1w1s593oXKMETmVplBuv6o7Fjgm8/onq6Gbe
	JnickHgB3NvKuNAsLlkbowL+eky/6nzInZWQyFcHJ9ZjVXEznx9Fgqhq7+RcQC1xQlBD78apqJ3
	bl8nTKasMuHtJA9k+kwPf2XIEy6WVBFEtd/3qpgxt0fUxCtYjAR7rt0Kc6bAWCmJNEnXu6ly0Kg
	EBU+wN3lONkjW8rPrV0l80LYg1KQtGn7e7xawOP4tunohS+ouEfiR6FdNo4x1vcVTyVeibJxBlf
	EFUR6XixrGT2046kPprd3agZ7UUNCcHpntK+5i5cf9dvQxoO+t+zvWh/ouhJhi/un+id861yG2X
	RzlO1p4OJmKG1mTkOlcYK+OQNkP4hZXf/BEmBNrcdmUGJl8vZLVT5uHdMWoTb5ymgDA==
X-Received: by 2002:a05:6a00:1415:b0:8e3:8df6:2d8f with SMTP id d2e1a72fcca58-8e38df62fc0mr2395612b3a.34.1796728538382;
        Tue, 08 Dec 2026 03:15:38 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm7877203b3a.4.2026.12.08.03.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:15:38 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use devm_clk_get_enabled()
Date: Tue,  8 Dec 2026 18:15:14 +0700
Message-ID: <20261208111514.59108-3-phucduc.bui@gmail.com>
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

The clocks are only enabled once during probe and remain
enabled until the device is removed. Use devm_clk_get_enabled()
to simplify clock management and remove the remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/msm8916-wcd-digital.c | 61 ++++++--------------------
 1 file changed, 14 insertions(+), 47 deletions(-)

diff --git a/sound/soc/codecs/msm8916-wcd-digital.c b/sound/soc/codecs/msm8916-wcd-digital.c
index cffb7315ac2c..baabd6cbaa1a 100644
--- a/sound/soc/codecs/msm8916-wcd-digital.c
+++ b/sound/soc/codecs/msm8916-wcd-digital.c
@@ -819,22 +819,20 @@ static const struct snd_soc_dapm_widget msm8916_wcd_digital_dapm_widgets[] = {
 
 };
 
-static int msm8916_wcd_digital_get_clks(struct platform_device *pdev,
-					struct msm8916_wcd_digital_priv	*priv)
+static int msm8916_wcd_digital_get_enabled_clks(struct platform_device *pdev,
+						struct msm8916_wcd_digital_priv	*priv)
 {
 	struct device *dev = &pdev->dev;
 
-	priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
-	if (IS_ERR(priv->ahbclk)) {
-		dev_err(dev, "failed to get ahbix clk\n");
-		return PTR_ERR(priv->ahbclk);
-	}
+	priv->ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");
+	if (IS_ERR(priv->ahbclk))
+		return dev_err_probe(dev, PTR_ERR(priv->ahbclk),
+				     "failed to get/enable ahbix clk\n");
 
-	priv->mclk = devm_clk_get(dev, "mclk");
-	if (IS_ERR(priv->mclk)) {
-		dev_err(dev, "failed to get mclk\n");
-		return PTR_ERR(priv->mclk);
-	}
+	priv->mclk = devm_clk_get_enabled(dev, "mclk");
+	if (IS_ERR(priv->mclk))
+		return dev_err_probe(dev, PTR_ERR(priv->mclk),
+				     "failed to get/enable mclk\n");
 
 	return 0;
 }
@@ -1185,45 +1183,15 @@ static int msm8916_wcd_digital_probe(struct platform_device *pdev)
 	if (IS_ERR(digital_map))
 		return PTR_ERR(digital_map);
 
-	ret = msm8916_wcd_digital_get_clks(pdev, priv);
+	ret = msm8916_wcd_digital_get_enabled_clks(pdev, priv);
 	if (ret < 0)
 		return ret;
 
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
-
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
@@ -1239,7 +1207,6 @@ static struct platform_driver msm8916_wcd_digital_driver = {
 		   .of_match_table = msm8916_wcd_digital_match_table,
 	},
 	.probe = msm8916_wcd_digital_probe,
-	.remove = msm8916_wcd_digital_remove,
 };
 
 module_platform_driver(msm8916_wcd_digital_driver);
-- 
2.43.0

