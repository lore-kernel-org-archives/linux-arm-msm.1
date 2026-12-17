Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499307;
	b=4T14ZTcdz+ay8T5Vl2mTpBBLtFJ15TrMGsnlB3pN93NIjXZiNEREGTNpMcyGVSR7K5fj
	 Zb9hhsyfT+zuNraZvOuW19ZowrlMXl8bm9VAY9E7K/B1+Vu0pZ4jrhs4tpQex+eciy57Z
	 Thocf/8FBKgiGNceNp8kWp3LhSgUok9qq4/z2vQsMCboe/26PG83NaM8Ho2knbkCDcjUx
	 k7KwMxpSGUMbdrnBuKqrjJVEau4GgIrC1fl1k/IsEHcNuoqcDm7TToi8cuh3vw/QH1rVI
	 KPXwjSshXlv8GI1eYuETnH2GcFgAKGMBE6/oDCR18NfYKugybfzAvd9krFkmL7n7uXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
	b=hn08of3H+sTQCDXcmVAMz5miG8E+c/M5KNMFxXzZk03nsMAPer6W9E3jrk8mR7IFTsQ9
	 anCgLycCntqomCiURe2T6xTEt6ou2jU7fwG84hPk1Ws/Wny9Fyyl+xjnVq+tkSc1Fmj9i
	 Aoh3EjTMhi/PxKXwXSPF+MZEHFSoB+FJmZSoeKncaZYbIKKqq78dWZ86nZzoVY2RLavZT
	 mpFSQDc8UeRd+G8FjZnNcDavy2CbkmoqGiUi5fylnzbY5I7sBNRkf8V8bBD1mgpQiFrF3
	 YV+/NJqFmEQZNQloXSO9FT6Wokujj46MR2IHSUuedmfDuCar3cEYTL06OwEYfPmItZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OF99zi2y;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB054606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB054606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OF99zi2y
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so304292f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499305; x=1798104105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=OF99zi2yopFdpRLPmPv4Oq2A8c6Y5b7MB5BPGTpt20DBzqgGHEaFJ2ct2Bhk3hAOBj
         eDzn03l78nDhWayOwxP9HdSVPffo2p8I9yd33bHSX2FaVPYyJnVmPjKmRP2ZnGT63zwN
         LQNb3pdLBST6HHxY7wniS8VJ8vHf/PWn0mXb2ZNxC1m/spUA25dz/Mie98uOtSrP+4K3
         /6Rn6pioG2P4DayuVjvzgLRD5RwkegoIu8W+FBeYiTvTdAuO78e99Tv7JM1BB1MpVj8v
         qzKcMkI2DNmEWlvN0KIMcWyEyhN6uaJHGQkkJl8hKc1v+PRSHKMwq+urwnel+X6L+Iki
         DD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499305; x=1798104105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OGBvyrhvhOdBoNxVWY8MgmkAjLjySB0zfh1yeAci+a4=;
        b=jPS7gF0N80Lw9kJEvVhARr5EzUjL0wwcq80qqWJt+qDHYPwe7tjX7w1+a4MpBLQG9e
         aXbZ4EaiJOLucPGfaFBFFbM+WEBKHCB9lSxqTy1XMUoNr1y6rNiD8UOIjt+VcTIDvW2R
         3IqkzZ2CuXIp0WhRXkf5/hyPC/CB1aZ4zTRbFBtlcmV4DopeuHzc0UNfGnnHTODogI9J
         4MNaeWSF5EKsBXAmgDWdKbOp1fyviTxrK0zz+/Xm+hWvPN8QT81wihcTH96pk3HRpkdh
         XDe2oewH4wsalJfLXr5E2F+Ml51n4nvcnQKSFad2U0e1gnT02RIFLyusjqaLoMifBABg
         brCg==
X-Forwarded-Encrypted: i=1; AL+hErEIAttCNNpcQn1OiOclyJjTCTtlNqJuNdLtgqKBTAVAmRiSz3h2IaOHMtyNwoVjwGriNGrlQPM9Nqm5kE/q@vger.kernel.org
X-Gm-Message-State: AB4q+uGBYi64MaQqDCAJLYE91fnEfp8PW6DlEbMckls0E+f+sH3wA4YZ
	m+IQ6YsW1LwHYtJNiAt3ZHfCWIemsMgcpHVKp5xlS1RHjLKJbqT5LhvwZYSeu8Xniqk=
X-Gm-Gg: AZFdTZck9Io33hUZVBIJthvjQQ0KNODHOQPID331ne2ZOLPv82cKlzhblMKwmpVnTqa
	vBi8jmBAehEPUXsn19wvuX9iYh+ABSAfeKQIn9Gnsg2zln8c3qke1ohAxGXfF2pyHH5FZ+0GdDr
	qAUDArJjTBmkdV9mrkB2pXwhfjbTxBPsAJTOKJd+OGcRSnF5kl4wLqF1PiOfpIkUHfNxq4YCzLj
	Qk4qPboR45/orSS6H35V0eicVBiwjgKUQPlQA4EBDiNM2ynttIA+dd/j06lt8Io/01Km/MPrJT7
	mtxnaOSHY1bN+twuWzTj/9TgXZk1VNQBNGJsx2U1w/l6lKpyVczjDMlloi3PZxlGkufyIbuersI
	PjjFFFtzpZqhd/F7n+Ouuj4h1TxeCup0bhEV8VT0P1pplOYZy7MbLNST9GrmuUcsYFxkYZcsGqe
	phyDy+y/Z2pOtoZBm/BYQoT02K8RtD1VYCxhoc6C+WC6l2QKHVncr2q2x/MK+mng+GYdOX5Q8zY
	we6LTDfAQzU7LOM0eJvGrsIAcuFFQwxm74wsTF4Neyy9k+wJYiylNHghRf+TLYSW80NGD/fpLEV
	oGy1BUjWJNhZflNL35JsvmjBYhGuMkm1XTPe9oPFyquImX0/2pjgTKUBBDWfqr/RbfSpxmjGd0R
	UhwC7ddGD97cJKkRr
X-Received: by 2002:a05:6000:1883:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4ec1e70a23bmr1718795f8f.18.1797499304891;
        Thu, 17 Dec 2026 01:21:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:34 +0100
Subject: [PATCH v2 10/15] ASoC: qcom: lpass-cdc-dma: check the codec_mem
 clock enable in startup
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-10-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4634;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=hzzefD2ggiP6WQgVIwVsf+RKkS3iwIIJqVStX1gWZQY=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mcNnjstNdTdtBg8CTYdz04wZjrR2BnYMfmdMZi
 /3JvDRKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnAAKCRB33NvayMhJ0Z+0EA
 C50wcT7GSTbPJNHHaPmWzLz7B5f+wGpEJDfIrEXD9YiXqEgfcYw7euL0iyYg6qfFmVyQ7NfjlON6Tz
 kR530BkT9uVwFnvjwA2UMtdwKpPvKWKOpe+hrDUpvbGhK5OY81xKeTq/uR4E3a6kKKbEPbqlrPvtSr
 l4ZZsQmHfClMo+KZxhDXL21W3XrT9qbq+rf5Nmc6XvK+cN1jYJgKjei8iLZLVpoZKLIjafuWsHB1Kv
 Q+uCzNfRSGoO79NbCKmwYCmLLsupgfQgmY/yMkDdorAcneyMEbawUkQd1o+O0/gc8ugZu1wt0DRKdn
 IDOnlDI1wETZo+2tQa1DXb/W0l8GX8VYonxq2EnIGCycspIigtwMb1V5UAOKNvIFO3rHAduTt1BMUb
 GlPFLF5iH/S7BQPZ/5He55jQjtWUm29Yi01rLcfXMYYMWs7zQBoNrNCMhqa+30+yPZtDXVzkSLaoDD
 m6UjGGcY02ORTHvKX83QjDqwzAZTwavSqs8IleSa5JZKv/KmMieJQXDT4xh0H/6zWbbvQmx0WKaB28
 phuZEUNxJqQfRU7btst776Jn6FrOSadILB1RkbcLmQLKNfxP84HkaIab39dlLUWh5lck6wddH4KZrH
 GpoUyngsSFtyhlEYvhlNxUqY76CuaIjomgBo4Whd3janLstYoqnjMxBCWVZw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

lpass_cdc_dma_daiops_startup() ignores the clk_set_rate() and
clk_prepare_enable() errors and always returns 0, so the dai is marked
as started even if the LPM memory clock is not enabled, and the
shutdown unbalances the clock enable count.

Get the LPM memory clock of the RXTX, VA and WSA dais from a helper,
propagate the errors in startup and return an error for an invalid
interface.

Fixes: b81af585ea54 ("ASoC: qcom: Add lpass CPU driver for codec dma control")
Fixes: 5d7a83bac1f7 ("ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250218@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 76 +++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 7cc7f210a45a..dc2385bd2503 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -193,34 +193,48 @@ static int __lpass_platform_codec_intf_init(struct snd_soc_dai *dai,
 	return 0;
 }
 
-static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
-				    struct snd_soc_dai *dai)
+static struct clk *lpass_cdc_dma_dai_mem_clk(struct lpass_data *drvdata, int dai_id)
 {
-	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
-	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
-	struct clk *mem_clk;
-
-	switch (dai->id) {
+	switch (dai_id) {
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(mem_clk);
-		break;
+		return lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_set_rate(drvdata->va_mem0, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(drvdata->va_mem0);
-		break;
+		return drvdata->va_mem0;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
-		clk_prepare_enable(mem_clk);
-		break;
+		return lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
 	default:
+		return ERR_PTR(-EINVAL);
+	}
+}
+
+static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
+				    struct snd_soc_dai *dai)
+{
+	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
+	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
+	struct clk *mem_clk;
+	int ret;
+
+	mem_clk = lpass_cdc_dma_dai_mem_clk(drvdata, dai->id);
+	if (IS_ERR(mem_clk)) {
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
-		break;
+		return PTR_ERR(mem_clk);
 	}
+
+	ret = clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
+	if (ret) {
+		dev_err(soc_runtime->dev, "error setting mem clk rate: %d\n", ret);
+		return ret;
+	}
+
+	ret = clk_prepare_enable(mem_clk);
+	if (ret) {
+		dev_err(soc_runtime->dev, "error in enabling mem clk: %d\n", ret);
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -228,27 +242,13 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 				      struct snd_soc_dai *dai)
 {
 	struct lpass_data *drvdata = snd_soc_dai_get_drvdata(dai);
-	struct snd_soc_pcm_runtime *soc_runtime = snd_soc_substream_to_rtd(substream);
 	struct clk *mem_clk;
 
-	switch (dai->id) {
-	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
-	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_disable_unprepare(mem_clk);
-		break;
-	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_disable_unprepare(drvdata->va_mem0);
-		break;
-	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
-	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
-		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_disable_unprepare(mem_clk);
-		break;
-	default:
-		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
-		break;
-	}
+	mem_clk = lpass_cdc_dma_dai_mem_clk(drvdata, dai->id);
+	if (IS_ERR(mem_clk))
+		return;
+
+	clk_disable_unprepare(mem_clk);
 }
 
 static int lpass_cdc_dma_daiops_hw_params(struct snd_pcm_substream *substream,

-- 
2.34.1

