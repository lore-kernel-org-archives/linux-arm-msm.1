Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499298;
	b=zdg4zJE3Lq8ajXRRkJCHMXoP3B3Ig5J0NwuXPC2UYengvJt5QfjDfkedSYJEVP4j1oOI
	 W87mRgWfgRyH71NyvuI+N4bz3XKDz4lUoltH0K0n9dM0rdOxNYC1zf2XYPhNJ2hYazeRp
	 wI+VY/2nA6rCoB2xgNQ/2/YO/vvUq5QjkdhMX+45GLLNib7SnNsr03eJ48s71nx+vNcXR
	 x/rEVBHrQlJqUEjbUxsz5nyHBJgO6Lx6ojUP5hwoUO2Niygq+WCk70L1RrVFfVpXmQcEU
	 SZ/1E3hYsGPGNdNy6FL35PvCx+DRKGrhX4Quy4Zy3z2jVrCV6FWY23ivPu0vi2s3C4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Bfr9pQxajPu8oBmh3QRAVezOKlbASVBhwEeXzpT4a4E=;
	b=uAu+CiVZCLc3mONSFTFVBnTlOLHnOJ2RAgavp5SsQClcnA2bJniPrSfqFeorF/4kjF5H
	 Eoesclsj/D4shYa/WYI8Jqtoab8LjNicS9Dxy3neA49IlKz2mumYSNyRkKfIAlgP2JsNr
	 jyLuigvHKJ0gwNIpgRh9SzvrWqE/DnCHE0n+xPXMB8rYfGPy0euiszaMjgXiWlHVnb/3D
	 YLkKHuRntYjlLg5zVYJmue1Mw42cyj1MWyP+QWi2y00oB2ox0rkvUWv2HFVGpd90q3uF9
	 66RWY9hnATn7IDGXBH7qAILRgQ9AWaO9BJK0KNbnJZbjoqzQJiqSqNBwjP5HmNUieyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OSg8FPPd;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AA606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700AA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OSg8FPPd
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so635369a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499297; x=1798104097; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bfr9pQxajPu8oBmh3QRAVezOKlbASVBhwEeXzpT4a4E=;
        b=OSg8FPPd1ykLNLZzy3jNX2ejjkF0e8CNWNJ22cA9eJROUv738Zxlqta/A7A6/VHlzS
         Imzs4UyUEKjlnJ+ADfSb+2yUplbjDONalcQqz7MeVc+6C5l4x6Uq8+QVBOqRP7Kspu5r
         yTa+3T8zGK3m7usw+f+WNcfrb8R25VK/3hJxfJ2F2R8OyFVvci07Wfk4Y1h3QheMbWi1
         DO2G0Galv6wyeev8+8peu0/OxMcXgWIIvX7/hylTMvOsO4DP8WAauVInkN7Ooodumy+D
         VjwF+CcdzWA0CY276q9sIRrWXa3/W6O124MJalU6MzjHRmIstD7+WxFcQ/rx46zw8St+
         RtxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499297; x=1798104097;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bfr9pQxajPu8oBmh3QRAVezOKlbASVBhwEeXzpT4a4E=;
        b=c1PP8J/PBi5HiwFzLAD9exxHZSSE258h9fltSMbjAp8wWc/yDSvAshmBebEpooCp/N
         /fh+aAAzoNPE8XgJq4kVxJqFxVg7/DNriwH3ofJsf+8LqWb7nbORkxf5LKFaLW6uEBz+
         +Qcjs6tXs6oCv0AVzc06Jc0M0gQC78NTvJuYub+w6ttlJkHpWL2buB/s2shPlzMdZuvu
         TQGiUnQxwa0EFHG/TLzXoGVyZPOpIGn3nGf+llIGpeSBcjHZShd82I+3iCyP01ppBsAj
         qwsYupX5v4WZHaZ5n8jrzSrnwb0n6vLeP3sN26jN0R1533S2TDJGzUk2oV4Yl/v8kifr
         hNCA==
X-Forwarded-Encrypted: i=1; AL+hErH0ru24r9lHysM/QJ9lqe5GFuWrvrFmWRjwUlm82/u5aClIeIWhX7dGBU/9Ce1sjZvo338rXmbQEKRAXmGF@vger.kernel.org
X-Gm-Message-State: AB4q+uFWMiS+6B6wA/kR1XvjjMmeb/7fqk2ErkpSgtIEWgchWXcsXo0k
	hKKiutCTA+PZ/rsQ7RvA3+vfoBXLbIJrpHDamdr+8jVwEhq1T9UgF/J4puv50ZlwAtiVn9wkgc9
	K5Iaq
X-Gm-Gg: AZFdTZeB1+5mkaf607KcFek4bwtXFWvi+35lx8oEtOOsigTKtFtXTjDT10intWdNmON
	NKd4jOBAF334wGOjzwYpqsXL7Kxy1HfFe1R0pFZ89LHJ5LMBf25xPJOmpvtGfxSLdOXsEJ0tVGE
	u5gBUnLMY0Fo8ceb933jIiyrp2i+vqUMawncdReNKpSScydVK4kw47qeB/ZpU0xaEWGRdf2Sw26
	1oBTPaa24Q0P48c8r6ut2o/pCcDthK2nwLcJW6ClWpNp0tF+wGvZ0YCQYwCgh5U5/LJj9GsV9XY
	IxmXFpzKVnqJ6t8g3D6o9tEudb6BCeJ3sG/0JcwipyFiuWDJfSGFypCvoDihfOI0G8Vtc++W9mD
	4IB+0yYmIgmoCSCktQsOZHL7z/HnVcD6WZuWgwXR9hwrCutaE1mwFevnTKFMxax6/X/bErRRS7T
	zxPIzFW5phChOrrso5/ZNOMRm8Q0YZv6BGUBjNM0t1DP31QHRMoTAybyX8Uk4iCF+yrAM6neVZS
	UCdkOl8nN1NKDvGYHEsmR5j8k9lcsDV7hl8HbkuA4O9lhSdUuqCyQF5pjM9+maiopBVK9S79Sqv
	fTXIcfNVoZMqfq9C/pdX+3sPPjQRyTaDfrF1cRr55UakW94ssM5E2BAFk9aePFfyaV6N4gM=
X-Received: by 2002:a05:6402:450b:b0:6bc:a8dc:54f2 with SMTP id 4fb4d7f45d1cf-6cb350a5766mr730332a12.31.1797499296654;
        Thu, 17 Dec 2026 01:21:36 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:36 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:25 +0100
Subject: [PATCH v2 01/15] ASoC: qcom: identify lpass-cpu links by their cpu
 dai component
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-1-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4710;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=jqNRe8SKmwOrgvGHXOHen3GzqzPuUB/gFLuNNLHhszM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mYwDaW/WldiZAdivvIofYia0k8XWvvvzDY9deU
 qad63heJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmAAKCRB33NvayMhJ0ebnEA
 DCv06Z4JZ8WTyCofLJxFckWwOl7NqrqqL3tcnuiLjqvxNvxufwmp8Om0WEPOaR7gzzz6L9pFC+/sRV
 UjPfQtpPqvzfjccgjW8xRFLwkgK3cdN43ZL5j+211O+V793iCc/F7QeSdMx8b9BCb0M9IXsim3hb8r
 zNWD03dTZuqoUhJfEDJ3su7rRbmcMULgc2BXfmACtAMsX8spCY1vEnmTRQ7eLxL6jfdbaWBiHPhbc6
 3LUEbAG+5jI8LdZqPUS46nlGX7f3rnidRztMGIpQz+xKZEwOnUZgLH6oa6/AJANJO8uIGiVUJbg6LG
 Puox9cwOZwgoKwS+NwBB5bbh5gM94xWFE3BelLoj3b1e7JmTJ7YIDwJ2T3EpZi2ZfAewhT0ITdya9J
 eO9SniEqSHaa201LlNLw1uMmf6meALcTKyi0QALw3KBfT4JnkkxG58fOmKaU3UOa+l828dYLlTY6Tl
 sd/EAa2LC50OZSDJ4+7Kf8+LcKXOZU8gnbTvxWr+5HOG5DJL/YwTpgs28Y9A7rYkejUQIwX//lrJLo
 doW+7gaeJmiHIprTAc5b8xMc2pljN0td1LvDdp08RJqZiN4FdVeciZFNj2hJEjzjpDSDkAIAAe0GeZ
 d6Py8/H2Tp/nP3xTPl8QItZFOQN+/dBNSplmj0CfAuwR4eibh83SZLjeeqeA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

qcom_snd_is_dsp_bypass_link() assumes that every link which is neither
a DPCM frontend nor a backend is an lpass-cpu link, but the QAIF links
used by the Shikra sound cards are plain CPU <-> codec links too and
use the DSP dai ids from qcom,q6dsp-lpass-ports.h.

This makes qcom_snd_is_sdw_dai() return false for the QAIF SoundWire
dais, leaving the SoundWire stream unallocated, and
qcom_snd_wcd_jack_setup() skips attaching the WCD headset jack.

Replace it with qcom_snd_is_lpass_cpu_link() which checks the cpu dai
component is the lpass-cpu one, and move the WCD jack link selection
in a helper so it can be reused.

Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai")
Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250349@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c | 50 ++++++++++++++++++++++++++++---------------------
 sound/soc/qcom/common.h | 10 ++++++----
 sound/soc/qcom/sdw.c    |  3 +--
 3 files changed, 36 insertions(+), 27 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..80a115459f42 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -475,10 +475,36 @@ void qcom_snd_headset_jack_cleanup(struct snd_soc_pcm_runtime *rtd)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_headset_jack_cleanup);
 
+/* WCD headset jack detection is attached on the WCD TX links */
+static bool qcom_snd_is_wcd_jack_link(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
+		switch (cpu_dai->id) {
+		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
+			return true;
+		default:
+			return false;
+		}
+	}
+
+	switch (cpu_dai->id) {
+	case LPI_MI2S_RX_0:
+	case TX_CODEC_DMA_TX_0:
+	case TX_CODEC_DMA_TX_1:
+	case TX_CODEC_DMA_TX_2:
+	case TX_CODEC_DMA_TX_3:
+	case VA_CODEC_DMA_TX_1:
+		return true;
+	default:
+		return false;
+	}
+}
+
 int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_soc_jack *jack, bool *jack_setup)
 {
-	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_dai *codec_dai = snd_soc_rtd_to_codec(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	int rval, i;
@@ -487,26 +513,8 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (rval)
 		return rval;
 
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
-		switch (cpu_dai->id) {
-		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
-			break;
-		default:
-			return 0;
-		}
-	} else {
-		switch (cpu_dai->id) {
-		case LPI_MI2S_RX_0:
-		case TX_CODEC_DMA_TX_0:
-		case TX_CODEC_DMA_TX_1:
-		case TX_CODEC_DMA_TX_2:
-		case TX_CODEC_DMA_TX_3:
-		case VA_CODEC_DMA_TX_1:
-			break;
-		default:
-			return 0;
-		}
-	}
+	if (!qcom_snd_is_wcd_jack_link(rtd))
+		return 0;
 
 	for_each_rtd_codec_dais(rtd, i, codec_dai) {
 		rval = snd_soc_component_set_jack(codec_dai->component,
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 4d489db39356..dce66a9e5f70 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -34,12 +34,14 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
- * DSP Bypass links (lpass-cpu) are neither DPCM frontends nor backends,
- * their cpu dai ids overlap with the DSP dai ids.
+ * lpass-cpu links drive the LPASS interfaces without the DSP, their cpu dai
+ * ids come from qcom,lpass.h and overlap with the DSP dai ids.
  */
-static inline bool qcom_snd_is_dsp_bypass_link(struct snd_soc_pcm_runtime *rtd)
+static inline bool qcom_snd_is_lpass_cpu_link(struct snd_soc_pcm_runtime *rtd)
 {
-	return !rtd->dai_link->no_pcm && !rtd->dai_link->dynamic;
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	return !strcmp(cpu_dai->component->driver->name, "lpass-cpu");
 }
 
 
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..c61dd9195175 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -13,8 +13,7 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
 
-	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
 		switch (id) {
 		case LPASS_CDC_DMA_TX3:
 		case LPASS_CDC_DMA_RX0:

-- 
2.34.1

