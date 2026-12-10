Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913588;
	b=txkzhXw+bZU8WRKztb/cL1BGvOMcCmyeorSTkPz/VD2JEy3G3hUY0xpK1ySwuF2LnS/g
	 eoXuHiUlbuFoME1kcZ0AOH/6HcWGM1vUQbI6okjnyoPey98lrYcoygOUai78u5dXpKnwz
	 aVrzSJxqvxPv6kurUYnajGQPVEoiwFSP7JK4DLPYI0D+qhg0U8jZoEPiFXIUavlm3qOFI
	 AAXtnymjFhjOjOrOxxndbgbE8PnvQ6H7x2Kzf7weMgaZzP0u3JCnaCK0LIpLPCZPirA0p
	 7IfBiOslnv+fR0MGn9/yOMhwqwl4aAw48fRNKLMnCxs1Gu8+PZQL5csFMV8BlKcf74Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
	b=XzBK0fFfHqjlm2FTr5kruLxum+ZsYDFF0zl2TpaBA50Oli543nwP/loPF3ynCsDlh5Fb
	 aCD3HKo34DmPaIy7hJnTy6w6AP92YRZqTMbN03/Xdw9pV/hF62oYrIerMgJQoy9Te5qgx
	 DrZ3bQGWoTSwqmVQOSgp0zywU9e5+vMrkD8ZiAA1H9RZ2w2lsT2+jed6O0h6qtT83SPYn
	 mFeiBQm38U5K2BpkYMI9c0PipwZvFFSDlZc5bAt4/AMcBAhc+X3NvtUNeL9zodCZBvXnd
	 ompGAOGhDIObjhopAYfCnxiOsXYi9HdjXc/oOR31RsrUKhv+IP9fVRRVQk7tyh8EWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="BD/WtaoL";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C822A606A696
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C822A606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BD/WtaoL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9828425e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913586; x=1797518386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=BD/WtaoLHKWnnk/3nEa0yGpfFzsAAoB0mQQ2GYyCtrdtxgh+23VFllcavYh2YUpxwc
         jRvAdRH1f9KUOpNBd1znnPWID1RpnrwVsoL7dTq0ESzpSDWNHjmOcyUlamyWuJ34Tjxd
         v2mpEP7XWcPgeavN3CLWApaOYvFkbqZcIXwlZIh7Lw7nv86HwuKm4a1pVUcqX4XSdcmr
         whQqM5+pZX2ugDCQ6iF44cFPbbrOUZGg2+h1PHZMsjSLRsapK1SPAn6oLbEk0oYIPB4U
         JE0ADtsl8JXlZBITxvkARigQS6TNVF4/zkcKvILbFNVHCqwcbwv2CN3WMf265Qiu+7D+
         g34A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913586; x=1797518386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=dG1Zu74uarGdI4K2t2o1ur+DEXB71FsvEuitpJ4g9kNSJcSYX/Pk8TiGr+tAWBPnJ1
         zeaTjwhnNxlj/uS8AwUABNw446OURzuo7P/04pQnjVU4+MK8QCeS5BqeXwDAMKPpky+O
         GKNegR3O+Co27SJ6hyu9AX1W4ZIySiNphtfeVnhb1Y38JEh7psFkrsx3XeBqX0oIaV/q
         2AjF/qKUvzgf/G8E3cxV4zyxh1q/Tr1WxiVvzjBZGIkROIvPqYJAaWecsIXA7ZJyBXiU
         aW3ZIH9xs3hHEhT8EhhqktL+n+hMmPBxbJuIFc41b2+kU6gKW8cs+KIbv94ztAf0LvSQ
         yMeA==
X-Forwarded-Encrypted: i=1; AL+hErEH3Hd4gXef0j5MfyMLM2Z/neiGSiO0Y5QgWmrjJVCkHxoIg1QRFQ1+Yf1dQbWH/J/F8baVSpMxymHVFNND@vger.kernel.org
X-Gm-Message-State: APuU4Z/afnygWEOZs1Fa/AujKNWKU8X7lgGtiVY3KA3xqwiBI3F1t6+d
	NqtN9W370Qi5ht0gqRCt0cSSevF55eRoDwIHd3aQAOAaGOU6kYtfVfdyCuFEkc3JIz8=
X-Gm-Gg: AZFdTZfCIVFUgXv5KQCehXsK0d0NPiB1AyYRPEDoeWcmETJ5NWZQ/f5EQVJHQpEuY3K
	IHbYv3pXd5Sio9Yj6hgWSGArSZ6HhiMfHioySTzAC1eI4WZ70r09JPX4AUX9vf4yX7/WimYMGfB
	xLvuPOunRejs/HNHyoT0YxRR2iBwTwWRZNkriOU8hUz72E6hJ2/5uvplgJzbE1AZjN+V3wMtcKi
	Z0ZHYZE0QdvqU4AERoqCWTW3j2OteVS/prwQwegF73Jt2V2oZT6S5EbsRcJ+r8mGXqHm1c2ac7E
	qmjRBw8oAzxD0n22/UgmMnBEP+pTx8tfxZeHBzaFdBzb+mX4ojQMcYJO0Jl7HeAwrrRSc4QfMls
	yhjcDS+C0PwGwB6Gc7yR2tyJ603M+EqVCZUykrgCWYTatELtk3FDkvsNijNxfrPGXu3SDLtdD/p
	vAMcn6IyGrT/uhh5DLux0j0A5QjVJcgw4JJzNU9WjSr/E7q67cmKZ4D9CXgTGa2AkWWbnPwA/op
	2TEMUJ3DpbQFmDQtpj89BETsajZ9wBumxLt0MqHHeXoMbYBzvBVZjveSOE5bm2/gSvp+HgvD4eV
	7lz3LjnArknKULUJjuMrusKaHBR29sR0YGnR87IBmlRfZvdQNg==
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr34496915e9.15.1796913586067;
        Thu, 10 Dec 2026 06:39:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:35 +0100
Subject: [PATCH 12/14] ASoC: qcom: lpass-platform: restore the codec DMA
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-12-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2548;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=PcwRd81kgRCuDlF73JfcBOPK2j2hFi1ax7PczNCWyNQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmludokFFMl+d1MRYIU2sLp0LYsLqNkwtNSFIcC
 xUDqtZyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pQAKCRB33NvayMhJ0ZqjD/
 4gyZBN4wZSTrG7D7VN6sW6fIdWLoz8HcJliZ25+mJ2YSmFi1Zaj5WKpT9vQFY0kRygPEgo8LZaainO
 mhq5lBqIQ0+eKPFxYMP8AjEK4OH2pDIqHSpzDJvjsz2MghVEDCEHYfqzb+j0i0YCsidkSDpbzFZPsp
 InYhIpBAokmyXNTh0F3AMrf83bcuH4/6jzhPkWvQ0GXZ31nzd9gyFSxEC+XDTXdM6OaQdxXEPQUBbt
 HENADwTPvabmQT1AO5i39bxSjveMPtMzbpz5AjRqFaL1jb0JmFev75sUAWlHRDg0r9qUm/Q9ldLlEL
 zENFz4gMERtsqH3TTiWOEL8jYK6rt/qyr4/8pXtrDtbiXYadVlx+sUDJv7XWq1NcXuXseevlZwOSSS
 XuiLhFZz5Q/Mgxg9Ods1dknWBgHjX5D7MbDTmTWvrChLcD/58z9aZ2zdlgjvWcG19qEVavOtjAu5c3
 NtvlMTBl22g3pbLp8pYY/+cyM9ayleocVPhDfbxYrfCEIFN9I+i9HCrXOa55gc5F5mtvZw3vX6OpBe
 qdzhv8WGFo7xnrnzlDhc+VKsxFmb0mWC09ESqXIdrxzrzU4IWbkxHvumG4J2uP3I2g6uldf+6aQ0Qm
 L8BIwfULM2rcNi8/OOhzDic1TQBFVsx1h634oUOZ/aESe89CUtGL5Zu18SCw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Only the HDMI and core LPAIF regmaps are switched to cache only and
synced back on suspend & resume, but the codec DMA dais also advertise
SNDRV_PCM_INFO_RESUME, so a resumed RXTX, VA or WSA stream restarts
without its DMA base, buffer and period registers if LPASS lost its
state.

Handle the RXTX, VA and WSA codec DMA regmaps like the other ones when
they are initialized.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index a4bfdb15f8bd..41eac130bddb 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1449,6 +1449,11 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i;
 
@@ -1466,12 +1471,25 @@ static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 		regcache_mark_dirty(map);
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, true);
+		regcache_mark_dirty(map);
+	}
+
 	return 0;
 }
 
 static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i, ret;
 
@@ -1493,6 +1511,16 @@ static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 			return ret;
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, false);
+		ret = regcache_sync(map);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 

-- 
2.34.1

