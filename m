Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913582;
	b=R6d6UD2yqkR1nyXjklMQwXG4LmASakKySTW7mWTC8mrS3Ybt15jmP2T7R59G/uiMOjSB
	 B6Q+UN/Bpux1vb1wqFpT6osLxt+PkhPb9TVUNe+plgUsQemFTvF1orTtET2njSCgoFP0e
	 oVw3TrrbBHuK3nPHE4muSHhFRvg1e03N9NMNcmNrflvm771WpN4ceIJcVqf9QXRQh9EWf
	 N+ZGa7oK1JuqKtzsGsjukBHzC4Q0+1dCmFCfCNz71hSctLeKKkMSKqVISwdhLszG3eo5s
	 5cLE6RZ//L4x7ScwGzyFT+XDtcptQ8uIyfvDYJohKC0JFn6A4s/n4wTvVmcZ6Cn+5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
	b=JWq5AgUWiVQBkwv84qAs+uTU0g+0iNdWm0AKal8Bs7coZPebzRuEELmJwxF3BRs//BU3
	 6sVvcHjNpeLL3Jr5k4Z5y4OyXfDnCfsFxFylGoUWl1WP5TO17TFZL5P8YLyAFSFOtbfwr
	 CShWvY4S7DSmFXLuBHV8BIRsCZJd6hfGUgR+RY1OpJ7kNpBqjlhWD2etrWpfY9klex7N5
	 K6T8s8hDc/T0EIAuyUbfHbYtByS0NdYntUXxH1emNope+1R91g6YkPgX4uhC+fKW8DwdE
	 Rx/qKdOhqFEWBhdAHEXVEBKbfvFxhSZWFX3UkWqTJ1XxU4gCS9WGDvFw5rus8MB9gww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHxzMQCy;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B6E606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B6E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NHxzMQCy
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso751459f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913581; x=1797518381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=NHxzMQCyEOkqJRzzXi37TQrp7QkItaLLhYtAFL66R9SDcBTZQf6u1R9EO51iP+Xmio
         H4lCpE4pEuFozVFlxKQ4scl9uIZgnbqYX2aqKFvr+BgnElrT2oy9EVJJO8z51VEpOLP/
         pVRiXTV4InJ7ghOfp7EYG8bmSo/iW9mH6saxBUYKKZ5RDTURtsZLmCIO9+rUuSxX70n+
         f2pXU+ITJirFfKnqmV004vpBFY8SDdfWS2SzJPecZEnU6EBpe5jOalRBXNlZxBfSeBdP
         NhHEkB9I5Cgd7IhTOuIZBGr/XfdASu/jyW7T8CNH2nNsuOCdam/QhB02vpXlWruD/tGu
         MTYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913581; x=1797518381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkc75H8eIvn7Je9wQiCdrZitxb3RFx1jNA7c7liZfUo=;
        b=P2iUkzvS6iTBxJ2Y5oZ7MSLu2/8o/789nGpSvuABHwmAH1Tc2SrBf1BxRk6qzKdzAQ
         JZsLWyStRr4N75JN7RUnso09MmKWgpYK+ClO5r4wyu0D9uxdX6xYClv6pMVaCaY9YbT7
         KoHmEoQp0tUzWYG3LFQ247Mwd07LOSPxGfIMvRU8/mt6nKB4KhlRxRQzs0MZuezEVAyL
         dWm08uBE7JCtOOZaUFmjCDrmfgDCLut2E2wNCVqbJE+Eks/uoQPhtq6HE1Rv7dqEm6/y
         Z4BvDMK2cqsu+WBX10wN9Js9aKH2DdxGtDPyMwZKqnfnkjlfCSaqGIVdAkeSB35rV4ic
         IGvQ==
X-Forwarded-Encrypted: i=1; AL+hErGHWga2iUMmYQIb0u+VPTR7TdyslOl+f5ppIW15650HDRTwnIkp3jjLqZzUCGOdZoTS+MUkWuukfeeOL6PE@vger.kernel.org
X-Gm-Message-State: AB4q+uH7Wp7oWl4POHwukeklJ/iEjKPsYRq9dJ+8IlObvPgty2SGVJpr
	TXgOz8SmlGJFNv9aCVzbY0jyR8ra7kKQlAtabKi7xxAP/do5dqjWFegpA+0/IRscVms=
X-Gm-Gg: AZFdTZdGa/jon2qzd1EMfoycrFYtf5zfi9uR6cKOFMv9y+Bw3HXp6OQjD8WyEs6gIys
	1HFqoZttolOJnv5VSk9SmHMeEpgHqHPEm3Su6JsBoXf/2kSb1PJ4LYw/kf7hAs3V4EJc2mTFqnA
	u/NOTQd50fRjte+n/DpxMEnkiWaQsHoX3conxoCI5qh2XDFWnd5uVP5C61pcy43lC0z7LAWYAOR
	nady7XuoVZGNpU4FdC7rdTk0YgbmJl34bwG49hnkyTRd+BJi4Igf1Igq4ggNUxxoJeMWdhKTIHv
	zi7qkpjVIF0hWWB3oYa6lMoPlu1EDeGwS2MFiYULoIe3k3sPvdHOa8huwcIibKfLLkflv+bH9Mb
	Lj8zRwPCuDFCWlrFHeRchnHTiAAEfRlQY8OMTyvpUS2rs7Z+MiwEWAuXl9L3yxcyGU0CWR29dty
	nCHG3t5NGM6hJvN2hKEWy4ASS41nNmD2j0E5cHpox0CBEHmnHze864PTGNY57g7FKHcHSxbwNJS
	icfMONhjLf4i2h8YoUcHpIu+k8fS8NRIY2shRZJ8G65FMtry9P+UxKFHn2dkBbTkHa+D/WJ+9LZ
	7k+yESAhfd0ShBzks4kxBMWh5A+VdgERxBBVdxSUiF/VtDRWpQ==
X-Received: by 2002:a05:6000:18ac:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4e04888e294mr11371452f8f.23.1796913580547;
        Thu, 10 Dec 2026 06:39:40 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:40 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:29 +0100
Subject: [PATCH 06/14] ASoC: qcom: lpass: only map the RXTX & VA LPAIFs
 when used
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-6-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8953;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=z1kPC0uPp/OlvzUtUUchCrhthmkYCevBW+d/p1pqo9o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmisEt46H0ve6akd5sMlN8eAu4vWHaOtTDTzCs1
 tkX74mCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5ogAKCRB33NvayMhJ0QIKD/
 0a6JSVunni1dsVo11AhdKjhyXereHKMYU7urcOrWaUyz5Ux/DiQMAoom5HbhRpQ8mqIZ8BxupeJjRG
 8kykz623IxLS7IkV0ddoikKgqhJmp0eK3mGKNfDwXa4uzHpZ65RSsRyuj5Qk/oBMznC4tbse7u5jLX
 Zr9EWAxJJaudwClQC0B+lzdYogU/JoVucugWpw2qnvkcYnf7dDe5eaT818I2sTmvbU5njziYS83Alc
 hgsCBBJK5j9FAFs990WkvYObSLzLP7fuvfxkaBKsW2/8nGTNmHuHNO7cVnrnWkx/UzkBQsoYrBPstp
 9ytxENPCrbv/U8EFAFZkHxEedbzEPjuhldHqDGDD9IJ+t6CpViqKGsP++dUeRuEZ0p/ihsDMODBF0T
 5vpV4VPlLNsFAYMBK5xN+m2sLZgavwMRTFokdNAxUQKl3chVz/VKIdr8QsMzwWD3b+3M0AhvbanJ5F
 3rsxlqCFemtloKq2VQmS0pp6FI0p4Xlp8ONZJ5kyuf1cEnwny6RAsZZe0dFaPtalQkbhu4ylFoypIN
 TcV0qB6Fl5lURJOnCzHU+PZImkmQj7RqQ1ALTSBb4X9lgekiSUM8EGZoP7Rbzj+nyUP1kzXotYc7BG
 4fZrrWu0pETlsCsHTLs8VvH6577zQtOqXklLcyHbob7Mvgo1RFR59KpfEZag==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Any codec DMA dai described in DT enables both the RXTX and VA LPAIFs,
mapping their registers, requesting their interrupts and reserving the
RXTX LPM buffer even if only one of them, or only the WSA LPAIF, is
used.

On SM8650 the I2S ports can use the RXTX or VA LPAIFs instead, so
mapping a codec DMA LPAIF for nothing makes the I2S LPAIF mapping and
interrupt request fail with -EBUSY.

Add an rxtx_enable flag like for VA and WSA, and only map, request the
interrupt and reserve the LPM buffer of the RXTX and VA LPAIFs when
one of their dais is described.

Fixes: 78926bf3f633 ("ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250270@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      | 55 ++++++++++++++++++------------
 sound/soc/qcom/lpass-platform.c | 74 ++++++++++++++++++++++-------------------
 sound/soc/qcom/lpass.h          |  1 +
 3 files changed, 75 insertions(+), 55 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a68ca4d4d63c..a49ffdbca0b9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1203,7 +1203,9 @@ static void of_lpass_cpu_parse_dai_data(struct device *dev,
 			data->codec_dma_enable = 1;
 			if (is_wsa_cdc_dma_port(id))
 				data->wsa_enable = 1;
-			else if (!is_rxtx_cdc_dma_port(id))
+			else if (is_rxtx_cdc_dma_port(id))
+				data->rxtx_enable = 1;
+			else
 				data->va_enable = 1;
 		} else if (is_mi2s_port_id(id)) {
 			unsigned int port_id = mi2s_port_id(id);
@@ -1342,14 +1344,19 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 	of_lpass_cpu_parse_dai_data(dev, drvdata);
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpaif =
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpaif =
 				devm_platform_ioremap_resource_byname(pdev, "lpass-rxtx-lpaif");
-		if (IS_ERR(drvdata->rxtx_lpaif))
-			return PTR_ERR(drvdata->rxtx_lpaif);
+			if (IS_ERR(drvdata->rxtx_lpaif))
+				return PTR_ERR(drvdata->rxtx_lpaif);
+		}
 
-		drvdata->va_lpaif = devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
-		if (IS_ERR(drvdata->va_lpaif))
-			return PTR_ERR(drvdata->va_lpaif);
+		if (drvdata->va_enable) {
+			drvdata->va_lpaif =
+				devm_platform_ioremap_resource_byname(pdev, "lpass-va-lpaif");
+			if (IS_ERR(drvdata->va_lpaif))
+				return PTR_ERR(drvdata->va_lpaif);
+		}
 
 		if (drvdata->wsa_enable) {
 			drvdata->wsa_lpaif =
@@ -1358,23 +1365,29 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 				return PTR_ERR(drvdata->wsa_lpaif);
 		}
 
-		lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
-					variant->rxtx_wrdma_channels +
-					variant->rxtx_wrdma_channel_start, LPASS_CDC_DMA_TX3);
+		if (drvdata->rxtx_enable) {
+			lpass_rxtx_regmap_config.max_register = LPAIF_CDC_RXTX_WRDMAPER_REG(variant,
+						variant->rxtx_wrdma_channels +
+						variant->rxtx_wrdma_channel_start,
+						LPASS_CDC_DMA_TX3);
 
-		drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
-					&lpass_rxtx_regmap_config);
-		if (IS_ERR(drvdata->rxtx_lpaif_map))
-			return PTR_ERR(drvdata->rxtx_lpaif_map);
+			drvdata->rxtx_lpaif_map = devm_regmap_init_mmio(dev, drvdata->rxtx_lpaif,
+						&lpass_rxtx_regmap_config);
+			if (IS_ERR(drvdata->rxtx_lpaif_map))
+				return PTR_ERR(drvdata->rxtx_lpaif_map);
+		}
 
-		lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
-					variant->va_wrdma_channels +
-					variant->va_wrdma_channel_start, LPASS_CDC_DMA_VA_TX0);
+		if (drvdata->va_enable) {
+			lpass_va_regmap_config.max_register = LPAIF_CDC_VA_WRDMAPER_REG(variant,
+						variant->va_wrdma_channels +
+						variant->va_wrdma_channel_start,
+						LPASS_CDC_DMA_VA_TX0);
 
-		drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
-					&lpass_va_regmap_config);
-		if (IS_ERR(drvdata->va_lpaif_map))
-			return PTR_ERR(drvdata->va_lpaif_map);
+			drvdata->va_lpaif_map = devm_regmap_init_mmio(dev, drvdata->va_lpaif,
+						&lpass_va_regmap_config);
+			if (IS_ERR(drvdata->va_lpaif_map))
+				return PTR_ERR(drvdata->va_lpaif_map);
+		}
 
 		if (drvdata->wsa_enable) {
 			lpass_wsa_regmap_config.max_register = LPAIF_CDC_WSA_WRDMAPER_REG(variant,
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index d8726e1c52e6..4839485bc3bd 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1540,9 +1540,11 @@ static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 	int port_id;
 
 	if (drvdata->codec_dma_enable) {
-		drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
-		rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		if (drvdata->rxtx_enable) {
+			drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
+			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+		}
 
 		if (drvdata->va_enable) {
 			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
@@ -1650,19 +1652,14 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 			return ret;
 	}
 
-	if (drvdata->codec_dma_enable) {
+	if (drvdata->rxtx_enable) {
 		ret = regmap_write(drvdata->rxtx_lpaif_map,
 			LPAIF_RXTX_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
 		if (ret) {
 			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
 			return ret;
 		}
-		ret = regmap_write(drvdata->va_lpaif_map,
-			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-		if (ret) {
-			dev_err(&pdev->dev, "error writing to rxtx irqen reg: %d\n", ret);
-			return ret;
-		}
+
 		drvdata->rxtxif_irq = platform_get_irq_byname(pdev, "lpass-irq-rxtxif");
 		if (drvdata->rxtxif_irq < 0)
 			return drvdata->rxtxif_irq;
@@ -1681,6 +1678,15 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing rxtx dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
+
+	if (drvdata->va_enable) {
+		ret = regmap_write(drvdata->va_lpaif_map,
+			LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to va irqen reg: %d\n", ret);
+			return ret;
+		}
 
 		drvdata->vaif_irq = platform_get_irq_byname(pdev, "lpass-irq-vaif");
 		if (drvdata->vaif_irq < 0)
@@ -1700,33 +1706,33 @@ int asoc_qcom_lpass_platform_register(struct platform_device *pdev)
 				"error initializing va dmactl fields: %d\n", ret);
 			return ret;
 		}
+	}
 
-		if (drvdata->wsa_enable) {
-			ret = regmap_write(drvdata->wsa_lpaif_map,
-				LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
-			if (ret) {
-				dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
-				return ret;
-			}
-			drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
-			if (drvdata->wsaif_irq < 0)
-				return drvdata->wsaif_irq;
+	if (drvdata->wsa_enable) {
+		ret = regmap_write(drvdata->wsa_lpaif_map,
+			LPAIF_WSA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST), 0x0);
+		if (ret) {
+			dev_err(&pdev->dev, "error writing to wsa irqen reg: %d\n", ret);
+			return ret;
+		}
+		drvdata->wsaif_irq = platform_get_irq_byname(pdev, "lpass-irq-wsaif");
+		if (drvdata->wsaif_irq < 0)
+			return drvdata->wsaif_irq;
 
-			ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
-					       lpass_platform_wsaif_irq, 0,
-					       "lpass-irq-wsaif", drvdata);
-			if (ret) {
-				dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
-				return ret;
-			}
+		ret = devm_request_irq(&pdev->dev, drvdata->wsaif_irq,
+				       lpass_platform_wsaif_irq, 0,
+				       "lpass-irq-wsaif", drvdata);
+		if (ret) {
+			dev_err(&pdev->dev, "wsa irq request failed: %d\n", ret);
+			return ret;
+		}
 
-			ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
-								     drvdata->wsa_lpaif_map);
-			if (ret) {
-				dev_err(&pdev->dev,
-					"error initializing wsa dmactl fields: %d\n", ret);
-				return ret;
-			}
+		ret = lpass_platform_alloc_wsa_dmactl_fields(&pdev->dev,
+							     drvdata->wsa_lpaif_map);
+		if (ret) {
+			dev_err(&pdev->dev,
+				"error initializing wsa dmactl fields: %d\n", ret);
+			return ret;
 		}
 	}
 
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index a37b980f69ff..b719bdb413d1 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -197,6 +197,7 @@ struct lpass_data {
 
 	int hdmi_port_enable;
 	int codec_dma_enable;
+	int rxtx_enable;
 	int wsa_enable;
 	int va_enable;
 	int mi2s_lpm_enable;

-- 
2.34.1

