Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499310;
	b=BiRdMAbpOnNB2sKhKWkd4dRB/EgTkoi0n7pcLlWxGTntU16ecb6+TikdYHg3X0jnjsmF
	 i1Gqwtz/zqjGO31F3w1qM7quxMZo7D7ocy8YFoRbemygZAlNXXXKo517tlhZ5yHZvFN6n
	 tNiOokVNqHjwDAGo6ofzeDPDmUaccOKkGIBfLLhUjaekpOLUUA4GlW+bsf536hySOlwWr
	 eCIY9/b4OrceAWxwAPKpXXG93yiQ1k1C/nJKI/x5UvHOPGa1nO+n77WLBkPjSBDjakNkl
	 Si/si9Gi/qx6T2bhSjgosXRdyueZ1nUqGwefBmcEtz5hKVPFFznW39rUDJrb/dgi5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LcfntX8M1wTy4LL7ed5zOF0pE72U4BRqe2cGPDUEA9s=;
	b=TlqJjjGfTm+KrnRoAJev1YnJMyXydfwHzzvjwZdY+IH4MFyTYfg0NmsEr9zYS+rdoado
	 +D0XjcktQyffHbhOBJ6ozsyEbgTCJovcEEGhD8Z3ZWhBWdTgxDidS5zMKBWfezCQ1lBW8
	 t0hz8ofr95hGXrxD0fzXoqjzla3MuPg8aZgKGRFgsXX6EzzfAX+DgGS36U2ZTsN0vmn26
	 uBWNP65KOLA5/WXU4jlI6FSo7Mt/C9L9H5+YCsYGUTv0JPOJIQ1QfHC/f707Zw4ToremT
	 S8GVhtyrSkTcNH7U+c8ZhIaQd44FA/MeeQ5X8g8yVJK3S9BxB6Ey/bouejZf1qJSoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QcJHAeW2;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85B9606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QcJHAeW2
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so309906f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499308; x=1798104108; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcfntX8M1wTy4LL7ed5zOF0pE72U4BRqe2cGPDUEA9s=;
        b=QcJHAeW2NP4xa/y9cFKvaoAX3AsYiqwVjlI1Y/q7Z/PJ9vlMmESwzoMqsQfQuuXLtv
         NINDR80w6ST6AgDge8xdhFxDfHbEFg7xu1IzsZZlBhQTfWIYupYzuTScXgk65dzjykWB
         BLV+k6486WPMJ+cnRdv15f2e/mxTs+pTuSiiHOKKZKigGr9GWhP1NYWo3lCnL7fpXUet
         Nnf0rH5/uNrFDy1MIXxLDfdn6X4xVB4Rtfk+FAKCscSq65fOzjwqZRXdtXRJxwKVPxvO
         Uf9uZcM3NvUmvUED+MeM5K6ubmDnua7IJ90Mbv8ElYJbPUKyzIZanjr7A7AwKALqLAS7
         Oqlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499308; x=1798104108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LcfntX8M1wTy4LL7ed5zOF0pE72U4BRqe2cGPDUEA9s=;
        b=XCSnCvz6nd3RsmDOrmooLl5lroVuU7QO3JRWUr2MVjkgZtBttCJJ4x8TCLXP1SQSAl
         tOVjjP0P9RNhlOSbLPrhP4J3N9ExUEc+JsPxqzWAbyHee0fI6Y38E+CIzO+NUzRWeLEr
         H+p473q3R5HAHmGzerhXtU/wAZeCtdm67fjQRVx9v5+4oc6lDhI4u/7pFrn16DboZMmM
         geCaydvVLC1eEzYnG9BHAlpVrMU9ZdH/aMMLYp8z1C26wSTNNHK0XYs/yOgcBxvaWie6
         1KxRB6jaCf9D6dLguwyJKRTW/gsSRSdn0P9lF6CnFIxrbfBRAC4sBauAaCFFoE0xDA6+
         sxEA==
X-Forwarded-Encrypted: i=1; AL+hErEMSCuHVYEvbILdP8XwRCDlb4SLvbFp+EhQFli+lf/DXiKL06tWHU0+hcYSYs4BmdGX7qMbho6r+NOYArxp@vger.kernel.org
X-Gm-Message-State: AB4q+uGDpYcmFMzpypsEricmlytRjx5EbRardAM0R2346RZxzplzvKkw
	l/a7RCekcKjeJZQkxjBUjJzIVGFBHE+4a7uAZIaoXgfdI+Ic/BWr4sHDJ2iDbTAr3+g=
X-Gm-Gg: AZFdTZfow3Em4h9R4KGaeY0cwo/dtNBJOrHdK18KiCkKDyT0mrr47+hsyCiS/5OsKfa
	ELzmPXWaK0rt1iL/yslJ6xWGVHeo7MicBOE2584+0RugIH8t8n1RYHQ8Qy7xxUqXzRU0Sm9jzT4
	h1v8ibGICa8E4ZqmQ6dsUZJd8i4iirpRqA0sOOet57WWIkiWds8RPxrmDnjfzZR1J9Zhw/nJpvK
	3Pu5E6RAQislA+X/KTlKMt0JKDyMnVWQrDv2idu8R5P3vcYsk5iZlherlsPiXxg+mfvGRsNnXk6
	2eh9PxxVqMPmdQ1noK3670lCs+5US6JN5kfPeQqGIJ5SiNJLVMp5il6vJDPQltT+pxtYhGrJQI/
	ggDmjRTBrFeUcImYUdp717M4siw3CcL9jAgHKnz/88MYDcB/q9j6zDsR4/7i7nsuKf7e4QujRam
	UVDrtIeYPs0vTxFq2CmyrUNOQz39Dhn2/1cr4p9TfdBd+xcRv9f6UZbwnDynqZGynci7WjVLZz3
	eZ9bGDPrO03+Kdg0Mq1SK9V56+GIYH2epk/9GY2G5KEaVJYDr0NCohQy5Rssu2+AA87YVOcD+yZ
	B1AZcP0MOrz519rKBJEG/a2ZRGKT2yyFV99j91kHunjts/u56CIfDbAc7YbpsrYTrkHneIs=
X-Received: by 2002:a05:6000:420a:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4ec1cfe512fmr1922036f8f.31.1797499307878;
        Thu, 17 Dec 2026 01:21:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:37 +0100
Subject: [PATCH v2 13/15] ASoC: qcom: lpass-platform: restore the codec DMA
 registers on resume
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-13-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7038;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=DKRrqMks5Kb+4t/kkkdoKkiTwqukujL5s6hH/zj4BO0=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mdzNqPGE9ICTx8Yu8YyoJxNc/UftI5DJJEjm8F
 PTlLNbuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnQAKCRB33NvayMhJ0QYpEA
 DQCWPxhwawBff6tJJ13bNB89CVRHUtGd8DcPIho/bGvRaeGP668A3VfU2dY3tMnbLmjUJN0+HZtyVE
 k+6VVzj5A6TT7ENyUgMh54+GMyt9nd7KUUkOiM7qGyGn7Zw9U7WiyFCVUAbt/VSFMch0rLBF8s8/wh
 YY3oxX57VWoKVY7E22BciHeCqZFxwadfUCosYzakv5LLEttBd4KZ9l1soRKO0rsbixW8bWADSSWKfp
 nWrTv5vLtAEBvTMDolv63rdg6Zika5LwMQ6I0i5X+BZ5p5ZQR/vuNpPNfAaVs4/Ui8xwceFS7/Upg2
 sBa//fSlhuo/6WB2C1AdgGpI1SQ0aCARhyUZE5JZ3wBcVxwt1hx2/u6KYluvg5zeHwJc2ZdSUyP9x0
 ZfqbGoByL1Cs+d3Yzij+fCHP5YhbSvmjKzsPY2lGIPxh7zgcS2Ww+arSZl7OC8vzt35kc9dPl4WSOE
 mX9htzrsm3vU/kQfzFXtF44LPc0TI6VrcXDilK++0xdMT9ia2BEXbAMi34Qp8rjOcASTVFqTGRsfZp
 zIz7wkYnq7UFKiYJBwRCBHPlppS2atA4QBdZ3JEnTkJ6bXSJxQ8H5c2n6whn5aH0QHw6WaNJHyP9sL
 9tAQ9yG563mXKAI4pK/ZTnnLKDoYqFaJOYv1VzyqEg/psiZPXMIkPssqQkOg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Only the HDMI and core LPAIF regmaps are switched to cache only and
synced back on suspend & resume, but the codec DMA dais also advertise
SNDRV_PCM_INFO_RESUME, so a resumed RXTX, VA or WSA stream restarts
without its DMA base, buffer and period registers if LPASS lost its
state.

Handle the RXTX, VA and WSA codec DMA regmaps like the other ones, with
some care:
- switch them to a maple cache so only the written registers are
  synced back, instead of writing zeroes over the whole sparse flat
  cache with interrupts disabled
- disable their interrupt while in cache only mode, so a running
  handler can't fail to read and clear the interrupt status
- disable the DMA of the prepared but not running streams on suspend,
  and of the not started ones on hw_free like for the other DMAs, so
  the DMA isn't enabled by the sync before its buffer registers are
  restored, and the next start enables it again

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c      |   6 +--
 sound/soc/qcom/lpass-platform.c | 105 ++++++++++++++++++++++++++++++++++++++--
 2 files changed, 105 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 357756282dc8..6d3e26b09dd4 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1114,7 +1114,7 @@ static struct regmap_config lpass_rxtx_regmap_config = {
 	.writeable_reg = lpass_rxtx_regmap_writeable,
 	.readable_reg = lpass_rxtx_regmap_readable,
 	.volatile_reg = lpass_rxtx_regmap_volatile,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_MAPLE,
 };
 
 static struct regmap_config lpass_va_regmap_config = {
@@ -1125,7 +1125,7 @@ static struct regmap_config lpass_va_regmap_config = {
 	.writeable_reg = lpass_va_regmap_writeable,
 	.readable_reg = lpass_va_regmap_readable,
 	.volatile_reg = lpass_va_regmap_volatile,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_MAPLE,
 };
 
 static struct regmap_config lpass_wsa_regmap_config = {
@@ -1136,7 +1136,7 @@ static struct regmap_config lpass_wsa_regmap_config = {
 	.writeable_reg = lpass_wsa_regmap_writeable,
 	.readable_reg = lpass_wsa_regmap_readable,
 	.volatile_reg = lpass_wsa_regmap_volatile,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_MAPLE,
 };
 
 static unsigned int of_lpass_cpu_parse_sd_lines(struct device *dev,
diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index e77103702b92..753c0194666f 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -731,8 +731,19 @@ static int lpass_platform_pcmops_hw_free(struct snd_soc_component *component,
 	struct regmap *map;
 	unsigned int dai_id = cpu_dai->driver->id;
 
-	if (is_cdc_dma_port(dai_id))
-		return 0;
+	if (is_cdc_dma_port(dai_id)) {
+		struct lpaif_dmactl *dmactl = __lpass_get_dmactl_handle(substream, component);
+		int id = __lpass_get_id(substream, component);
+
+		/* Prepare enables the DMA, disable it if the stream wasn't started */
+		ret = regmap_fields_write(dmactl->enable, id, LPAIF_DMACTL_ENABLE_OFF);
+		if (ret)
+			dev_err(soc_runtime->dev, "error writing to rdmactl reg: %d\n",
+				ret);
+
+		return ret;
+	}
+
 	map = __lpass_get_regmap_handle(substream, component);
 
 	reg = LPAIF_DMACTL_REG(v, pcm_data->dma_ch, substream->stream, dai_id);
@@ -1478,9 +1489,80 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 					    component->dev, size);
 }
 
+struct lpass_cdc_dma_pm {
+	struct regmap *map;
+	int irq;
+	struct snd_pcm_substream **substreams;
+	unsigned int num_substreams;
+};
+
+#define LPASS_CDC_DMA_PM(_drvdata, _name) {				\
+	.map = (_drvdata)->_name##_lpaif_map,				\
+	.irq = (_drvdata)->_name##if_irq,				\
+	.substreams = (_drvdata)->_name##_substream,			\
+	.num_substreams = ARRAY_SIZE((_drvdata)->_name##_substream),	\
+}
+
+static void lpass_platform_cdc_dma_suspend(struct snd_soc_component *component,
+					   const struct lpass_cdc_dma_pm *pm)
+{
+	struct snd_pcm_substream *substream;
+	struct lpaif_dmactl *dmactl;
+	unsigned int ch;
+	int ret;
+
+	if (!pm->map)
+		return;
+
+	/* The interrupt handler can't access the registers in cache only mode */
+	disable_irq(pm->irq);
+
+	/*
+	 * Running streams are already stopped, but the prepared ones keep the
+	 * DMA enabled since prepare. Disable it so regcache_sync() doesn't
+	 * enable it before restoring the buffer registers, and so the next
+	 * start writes the enable bit again.
+	 */
+	for (ch = 0; ch < pm->num_substreams; ch++) {
+		substream = pm->substreams[ch];
+		if (!substream)
+			continue;
+
+		dmactl = __lpass_get_dmactl_handle(substream, component);
+		ret = regmap_fields_write(dmactl->enable,
+					  __lpass_get_id(substream, component),
+					  LPAIF_DMACTL_ENABLE_OFF);
+		if (ret)
+			dev_err(component->dev, "error writing to rdmactl reg: %d\n",
+				ret);
+	}
+
+	regcache_cache_only(pm->map, true);
+	regcache_mark_dirty(pm->map);
+}
+
+static int lpass_platform_cdc_dma_resume(const struct lpass_cdc_dma_pm *pm)
+{
+	int ret;
+
+	if (!pm->map)
+		return 0;
+
+	regcache_cache_only(pm->map, false);
+	ret = regcache_sync(pm->map);
+	enable_irq(pm->irq);
+
+	return ret;
+}
+
 static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	const struct lpass_cdc_dma_pm cdc_dma_pm[] = {
+		LPASS_CDC_DMA_PM(drvdata, rxtx),
+		LPASS_CDC_DMA_PM(drvdata, va),
+		LPASS_CDC_DMA_PM(drvdata, wsa),
+	};
 	struct regmap *map;
 	int i;
 
@@ -1498,14 +1580,31 @@ static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 		regcache_mark_dirty(map);
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_pm); i++)
+		lpass_platform_cdc_dma_suspend(component, &cdc_dma_pm[i]);
+
 	return 0;
 }
 
 static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	const struct lpass_cdc_dma_pm cdc_dma_pm[] = {
+		LPASS_CDC_DMA_PM(drvdata, rxtx),
+		LPASS_CDC_DMA_PM(drvdata, va),
+		LPASS_CDC_DMA_PM(drvdata, wsa),
+	};
 	struct regmap *map;
-	int i, ret;
+	int i, ret = 0, err;
+
+	/* Always resume all the codec DMA maps to re-enable their interrupt */
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_pm); i++) {
+		err = lpass_platform_cdc_dma_resume(&cdc_dma_pm[i]);
+		if (err && !ret)
+			ret = err;
+	}
+	if (ret)
+		return ret;
 
 	if (drvdata->hdmi_port_enable) {
 		map = drvdata->hdmiif_map;

-- 
2.34.1

