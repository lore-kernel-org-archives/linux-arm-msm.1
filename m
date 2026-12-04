Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399615;
	b=c3NLP7sKJFuLLa/9dLV8fo72niI22qBPQzk3JrH9ohnML4+jNwpirscvvZfcq7NAkpLT
	 XDb9gdcs6SxaMv266mMUZM8WVEyVCk1Pb2MSRxQ7tsBNCtVcMi5NdUp5dAHIPrbukZwYn
	 K6qEbZYY3glv6f86ekkQq+O1r1dmyP9ANeGvb8NL+g07J2uVAOS+E55q87rNgOnwgmBQ1
	 EcXoqe/2csjuzjEwVUe/cgKHU1tj6iu0dcZy00zOAxeZsAqIKxbyRFcKt3bJqAZHy38sw
	 cUMbizH0zf4Azw4z+YAxcsy9geovzpKuz5MQF0gYNCkkSVGBQVan0MrAnayyNdlo4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
	b=LYL0QlxjoTSB1vCFQAgA0UUH/GA5KUy0NFxT/FlYuGBcWqdY/HJYLH766MZ5bePyZvDz
	 ALjgHAKUU5zIaJ00dxPaXZjWEAYvqhWz5Sw83RSUZJfo4EvgAv4ANTeOsnK9SH5w7SmUi
	 vNLo0pkuSIKeFdasG+z3I/Pjrzx/W6G131Ed0qVIAC3j4alqKFoE42nip3mOYfM7//6HR
	 BB+VK8G1Zqu4wR7bdH4zwTzbGOjSZX7ZXkUi3Uw/3rH7NFmhIP43ShSgwHe2QnbB1B7jP
	 IOVn2tLzATkj2pSwQxiR6Gd7aRo0aS+KphsArKr/ep9OUsA2IskMi4UYuTEG/nV8M7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GYpNNHsh;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2857E606A6AC
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2857E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GYpNNHsh
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so742757f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399614; x=1797004414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
        b=GYpNNHshUqwzbDDJ45HWKIM6wLtKZlTRP6jGEdlO0Ripki1kZwOIQxOE0p5ACwPofq
         aurIA4KDm3EpSFbvrwT9S3ca1AcDGH28CfCb41WSZeX+7lVMi/lT1TVxE6EoWoMkknP9
         PlFDbNMXtiDsfpQzqruTMDohw8LARpT8OC1tzGO0jO9Omegrv6qa8x4UfmkUp7u/cGDz
         wPvJZO+PkO/kKmba9PHQcziVRG2KR2NEB4+MQNQ3bnCWFAqMZdTW6odeaXuyi7dIHUhB
         9IjQW03T2sGAX+6+acVLyOGgEKd2CQUt79QnIYwsCpVx6haK5cjC1BIIb7hDsAUywMxm
         e6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399614; x=1797004414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PSgD/W68YaH7efqr8taXp8ELBnYE9u43mcbHYxUuxMs=;
        b=0xLPsW7fNYFL7LPpQTixkjcp3zbNHUGKB078VBQiaaup6dcvQGokOXT6Yh0Jpf7pWr
         hHIlkWCgpoYWbDWl+DLMLiQiNFdSzMiaSOZ0GUbKQ5EotRxyvlm1cwL7ZezjvTM1I6s0
         /g+1DpJkn9G94Wt6IFc21wkTc7XyatL95cZ/RMfe/6T0UF+uM0t7uIOEagTEXeDsxhcu
         SYmyOALvKp2+DVGfvO/ZEDa+1PQ9ws4S5MBCO16iMCFM4zHnQFrAVpD+2nbOGGqUckT0
         labX9GCHKuaF+IUSMnjXbBLWVtOg0L3IczI7smxq6Su9ou7ra23Z612DmLDH6XpSP774
         IZ1A==
X-Forwarded-Encrypted: i=1; AL+hErF/DohM49HC2Fc8ZQYXNGU55dc9HcXL4fFUgIwz0f5EJMUqxKWAwxx7hD2VfLF81AQjfs5PvBq032lBvWyQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEedBoB93wJ1Id6owB4V3wXr1sExZ6Y/H5v2o8QR9bdEPd1sTN/
	MAmC/tLsHSVKLJ+jfD5Z1NVB/UFP1uPUEydCd4gkXq8TqNCCENqL/bUbYiAhZ9wh5zw=
X-Gm-Gg: AZFdTZeW6/VuAKSWwCLAD3uPZ2r31wbVhk6S1nyL+ifRpRkZiFEQtUNo433vzTA3l/L
	7x3nKFox3qJ+k4Uv87cMHHji6fH5SKg088L+TRqfyrJBcR9/Pmj4rAfRC+ZTJxFhGw7KQpFdNqV
	EWMv9QOk+aC0tPQoEmqCOrN47IrUfHUQRNtyutHSlQmyuHBHJWV9ltmsqoPo9LyOBp3pfBKXvsi
	y1BGw97kLMaRXYmSSgb/5rmVkTbDuzE/kTEfiDxOxt4nLTwMOTJK4r/sIxTIpWWQnk9BUO5JBpY
	BtD3n5Jron6VIsEvzVQzOtwx1JFpsuuAreaYjTSXBh4lrEo08vdrJuy3yCjUAwXH3LqcJ1sK7CC
	6BrDC/ZDlM81l30L1L17x1g2QakXY9WGxDrtP/vMRf5l96FJevcQ5sQucpVSmqkcgGHkOQ7Lty5
	QJcE/4g40Tt6cMcn05yRxu1Qcn/lq+4vuviD9C3la1E42buNaFcEfNQiCcymRDmD1BH7Pspl/1K
	k3ZfxhSbEDqzkU5wlqxckKiWS2Uf8Y5aiIgj5xM9YY5ZWCTjVWRpIMMxcKcNo8Q3KZEbUKAZuBB
	1IYftM+Pcd2TcNpiesM3zXbN+glwX1b0aRwAzbagLboLgYuJaw==
X-Received: by 2002:a05:6000:4a19:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4d1e7999141mr5145342f8f.9.1796399613488;
        Fri, 04 Dec 2026 07:53:33 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:33 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:20 +0100
Subject: [PATCH v3 12/19] ASoC: qcom: lpass: add support for MI2S_SENARY &
 MI2S_SEPTENARY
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
Message-Id: <20261204-topic-sm8650-el2-v3-12-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4946;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yVnb29DE2IGNQ7oDvcYRLuCZxgQifYpU3d0rHMopktY=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHuPJTsVwAst4hmibJ8jJ51i3giHDIx24JIbz+a
 pUbp7LiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7gAKCRB33NvayMhJ0REZD/
 4+ZZV6kY+z5zJPt+O4zmKE1w/0LOB0LXL8zQsVwTL5dDKVVxIT61OuzqKpVekxvsEuBv4JmfKiPmKj
 1CGNQvp+vpoWFY9NicfQ9oUiJZ1jgfS64sq2SO7nfMXG7M90SDcwmpnE82H1uA2sfXvWw5QceYAa/2
 mLdJB+dg8dnnOsGNAHAAclF09pJqkgVH3vZ3idVfBTcqu1xBc+XCt5UMteP7rLj/P6+NYsdfeTfako
 T4Bd+KmnkNtNndLwW82gOgGDWvdZGyIn/TiCyEEjKar5mDhZo0e2JwqWwRTJfBdT6YJolqsxJ8TZwf
 AV+ieM/EdgyNHMbRUGJM+tooiWqsrPbogI3sqO310EwfUaEMxyfRhNi/Vk+8BoYk8Gjg7fhxUUDmfw
 1bn6NHYmIhmxH8h4Z4s5tAtX0TH1OEgqSA/BF7FNpss/+c6TaxuvTHzqZyWBdExsfBzfvH8Vcyjck2
 ledEBT5XoW314096C8hKicieiCjOA8Z84FL4vwGNdcy34rKwoqWE0g50vmaFamBShgpk8NsSMS45J3
 hMZHL6RdHrPekHE4fFhdoZtgK97yBmYSIe8qHjpqKHvNo9/TgZ0XXZMktXWFjgezu8uzh5T+APq67o
 4utrp6UrAramVRhL5/ccbxbc0mFVM1YkVYSD7OmpXAuuwEIFvaDlKaw1mVqw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Now we use the helper to translate the DAI id into a proper
MI2S port index, we can add support for the MI2S_SENARY &
MI2S_SEPTENARY ports.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 14 +++++++++++++-
 sound/soc/qcom/lpass.h          |  3 +++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 1e4fd1396b40..e2e1a6992871 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -274,6 +274,7 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		drvdata->mi2s_lpaif[port_id]->substream[dma_ch] = substream;
@@ -303,6 +304,7 @@ static int lpass_platform_pcmops_open(struct snd_soc_component *component,
 	data->dma_ch = dma_ch;
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 	case LPASS_DP_RX:
 		ret = regmap_write(map, LPAIF_DMACTL_REG(v, dma_ch, dir, data->i2s_port), 0);
 		if (ret) {
@@ -361,6 +363,7 @@ static int lpass_platform_pcmops_close(struct snd_soc_component *component,
 
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		drvdata->mi2s_lpaif[port_id]->substream[data->dma_ch] = NULL;
 		break;
@@ -400,6 +403,7 @@ static struct lpaif_dmactl *__lpass_get_dmactl_handle(const struct snd_pcm_subst
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(cpu_dai->driver->id);
 		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 			dmactl = drvdata->mi2s_lpaif[port_id]->rd_dmactl;
@@ -442,6 +446,7 @@ static int __lpass_get_id(const struct snd_pcm_substream *substream,
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 			id = pcm_data->dma_ch;
 		else
@@ -481,6 +486,7 @@ static struct regmap *__lpass_get_regmap_handle(const struct snd_pcm_substream *
 
 	switch (cpu_dai->driver->id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(cpu_dai->driver->id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		break;
@@ -518,6 +524,7 @@ static int lpass_platform_pcmops_hw_params(struct snd_soc_component *component,
 	int id;
 	int bitwidth;
 	unsigned int dai_id = cpu_dai->driver->id;
+	unsigned int port_id;
 	int ret, dma_port;
 
 	dmactl = __lpass_get_dmactl_handle(substream, component);
@@ -568,7 +575,9 @@ static int lpass_platform_pcmops_hw_params(struct snd_soc_component *component,
 	case MI2S_TERTIARY:
 	case MI2S_QUATERNARY:
 	case MI2S_QUINARY:
-		dma_port = drvdata->mi2s_intf[dai_id] + v->dmactl_audif_start;
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		port_id = mi2s_port_id(dai_id);
+		dma_port = drvdata->mi2s_intf[port_id] + v->dmactl_audif_start;
 		ret = regmap_fields_write(dmactl->intf, id,
 						LPAIF_DMACTL_AUDINTF(dma_port));
 		if (ret) {
@@ -811,6 +820,7 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 		case MI2S_TERTIARY:
 		case MI2S_QUATERNARY:
 		case MI2S_QUINARY:
+		case MI2S_SENARY ... MI2S_SEPTENARY:
 			reg_irqclr = LPAIF_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_irqclr = LPAIF_IRQ_ALL(ch);
 
@@ -910,6 +920,7 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 		case MI2S_TERTIARY:
 		case MI2S_QUATERNARY:
 		case MI2S_QUINARY:
+		case MI2S_SENARY ... MI2S_SEPTENARY:
 			reg_irqen = LPAIF_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
 			val_irqen = 0;
@@ -1064,6 +1075,7 @@ static irqreturn_t lpass_dma_interrupt_handler(
 	case MI2S_TERTIARY:
 	case MI2S_QUATERNARY:
 	case MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		port_id = mi2s_port_id(dai_id);
 		map = drvdata->mi2s_lpaif[port_id]->map;
 		reg = LPAIF_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 78125048b064..4407996fb145 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -45,6 +45,7 @@ static inline bool is_mi2s_port_id(int dai_id)
 {
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
 		return true;
 	default:
 		return false;
@@ -56,6 +57,8 @@ static inline int mi2s_port_id(int dai_id)
 	switch (dai_id) {
 	case MI2S_PRIMARY ... MI2S_QUINARY:
 		return dai_id;
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		return MI2S_QUINARY + (dai_id - MI2S_SENARY) + 1;
 	default:
 		return 0;
 	}

-- 
2.34.1

