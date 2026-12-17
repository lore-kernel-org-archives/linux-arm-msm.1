Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499300;
	b=gbgBQyKjNBK+Zk4LS0c+ycce3Yt44GNuNJTgMlZLhAO1q3hI4qIXGCzDLPggYK3Sho9W
	 czC/ulk36ntX+QxRFMLo9GgdlqP3p+wTU8JKPzgUf20CaWjE4jILpYD7PnkiRqR/jCG0v
	 8pivmQA7H7XBgROF6nXTRVM4nV/FOuAaAd5uC0iJCIcbhJCCX8NWe/nRr2wffnaxpjHga
	 gC5hONrREi6wjL1yhUHiE6O+UTa/X/QBWgTiDN1e9Zh9pUnUBgOL3k66qHMT67CWVSaUo
	 BIJcfAQDzBx/vw1mA9OJQNHeN+41S0pL+qyMW50L3VP26NP7iv3I2Jlw0yXmBOYzspA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
	b=30O9hCEUSaN2DqOYM6Xh61qLEo5duYPnL41XdKjwqwgEUsKAO7WHDudsVlOraAnT6f4A
	 6aWokUNXDzyMgq+bSruLUP9nj6277Ltk5EtQ7xdgTSYB1BYvezJs4uNvCP/fdbh3TywmR
	 4HMLUo8E2U/wQpmbXDf1M8viEHerpxU2e3Fyr57R2WJGUwOKDEyEXmA3wdiS3SqgkqoXU
	 Uwyf+7IdtfDB9dgRHK1I8S8i98FDmxtFnk3SW4ZoE6ZzTUy0zawppS9HzfEumaJ2+zDG1
	 aqhv0fg0yE16DYHXidbvpEGmocrtWCNXxGeiE5r4z5reDysg01hDtwfDgNwJ7HI24rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469E9606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so4295915e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499299; x=1798104099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=zwyFzKZ0EGHV4rJwelDB3vdqGSIwqnBr1nIF8WRKmYPFZDfMQJQo0E+K5V3bA0475h
         kt0yntIeL5iKno7scGXd+rVTcsn05ROULgvtyjNv1/hxfCe0Mx/KOEey48bIINNf/1Rs
         36Z9KBjySPXfIRkHLACXm+N6XgYgCYw8AkkoaMdD86RYVf+eDHX0k7dTAWtVKJrvhfo9
         vMirjRr++POx1P6cZkl9k54ZYGOomx70MflBbAewPTRqy1HOw3wdxT7YSTNlKFNCi30t
         bvXkArVJGJNUvCj6Qg+TqlhIjx7+nGyfZ82CcNPZYgPsbSfXylejXFB1SCBq/3B8mLfk
         eooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499299; x=1798104099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=BQt4tKuQnaLcduDCDpT7sgK4DUojQR7selQ7hQqVqwV2nU0liycvr1pkz5EkHpaRP0
         HfYuaZMgZu1JKZMLkm0IRRW7K9VZTNplzL0sobIUjbXRhOWYW0sfc4hmdTSN4mVwfb5i
         6EUUaGs+dvGp5TrTBuUjIN2CVNzNFYBXgH/88yjXx6RrjQm+43/w+GV2hIgiFbtfewlx
         mnYMiYzV51hyHYgO7IlFeQ0ofcjeP2AngCKGN86T2Fr2/YNM5NoSiS66btIJjYDMVzT6
         vQEG8rtoMYs4ZYjOhncJpjCBtMlbcBJp2RtisdqOixWrlRfRYUGqG/3AT7UK6AqNHkc5
         FjKg==
X-Forwarded-Encrypted: i=1; AL+hErFveAysr++8OLR85+Nqb7pkqdhfI6v6QZ7IhlVuC4WF5jXIw7G1ufR0mlvEUjPrAnVBlVpc+JUWx8HIFJ8G@vger.kernel.org
X-Gm-Message-State: AB4q+uHtjH5yAsmpM7eA7K0UtemZxHUDZ+wzZs4IkFxt+kNyllMeOLo/
	HErUdXAte/jBm8k7rnPam5KhX9pNH1t9QIFyUK4p99DCCeZ/6kEpltbJ6SPq/rIqOFU=
X-Gm-Gg: AZFdTZefJxBiHOiIW21bqgsenceOuMEJ+DEN3GGkC0jE8dhB3i7h28dmevMXJkqR2uw
	SDP29QdjycijqGZinjqwkCx8kcxwGtBvR3XRPqDE+SnW6ItASCyWtJaycBCT+Rb7pJxqN3ZZjUh
	1zT+rxYmTc/KHdWKspqWx3+B6qTVGDHhIvtANfJBYfCUIcc+7XSkyHSZdwmwPKZVK1WZJGYWky/
	KA8DurxBJgdlPb+PsMIi9TIMdlm+XqDUznk9nE206L0fcQvNkcuDGZaEfQc+E3E02OrgDZR1HAI
	+YX0j9RWIIeONfxJ3uuPVacu+LClru9+uj+Sz98SzJrvSTPFsDE0HlBKL8Ew5VUhC+kTZRt6zev
	CLPxaMlkaQcs18Lu6DnsLwBhDbErPkjrXJMZiz1t2vZm7M2Cf2iBlvqNrDdqCVGdf6KElwStRbm
	7wh+9CjKVQ9bjDvx47dGOG4DuLIlWd45X41Lng0wrPyxoUf+0RDjwF3LxWu39O+qF5pa8XnoDMG
	86po+UUo7IP4A17gD4B4RtKjbzyJp1ZXUax8uYmmn6jg8oV/8BcEPCXs8w+46+ayaNnI/4lruyt
	IW3GnbjpPwi3GNfV08BPxh8VvU0KGiyqNENKIqwQy8KyX1O9Fdita+iRser7wYmxpcVIQaCpBTG
	hJg==
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr38947475e9.6.1797499298451;
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:27 +0100
Subject: [PATCH v2 03/15] ASoC: qcom: sc8280xp: detach the DP jacks on exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-3-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2843;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VnO12VjE+QNIof+WJ/E9+PPK3UqXFZW8gZq3spP0Uis=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mZrCr6B3PwtqAqKYCNWCJ5laQ3Q2RklffU62mf
 oQWf2YOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmQAKCRB33NvayMhJ0SwUEA
 CHA2TKh95Q75fcxoQDRQRG/J8Z5GuFAoSSr+ctTQZabhc2q5ObVLgZ1oqY//BgcDEMG4OhZswKGwDg
 QIhU/7Yn5w8jUgt4SZgL6eE9aYqR/i9ihXOO2liw6E5axVFAGfnID9nhGTyT9pbN71tfNp515JwV8L
 ZsCvw5GSyHH34JShkYjIGO4CZIR6LnyFDF8qjH8adXjx9sx8nCR7tMAHmS8QZmCDJKvLWpNeLHPSqO
 uZ6q7kl6Ef6XwXFmeHw8eNKodw2IR2MFAwbQ/VTs9Mnsj+0jNRqRq6x/9Kuz61z66MyyOZNMmkCDzk
 5zPSTAmKA6SGRW3Q5dcoPQp+glxNoun5di8dm/M8Y1ubeL5T9JGrfaadV1NykPFrznrnNYqCAlICmX
 oYYnceM3C/xs6iWYF5J7kis+XF84CNjGNeviZMu39+ZdFH/AmcVWKYej6szSXJVHwxcz7uaM2Fjubb
 mLA8lNA/2J0IW4ucJ2bHUBFdRh/93PNmsVMwTGeemObPlM5qbUCzKyDD7rnB1Ti/wbcCM6Me/VaU4I
 T94vGGlXiZGr+NdkBoYyGAOocWsy7GeLYjB8Y3WRgF+FE3/nG28+APREiNwxjFfBDI3pGQbi/1Mbca
 KtEc9b6jtmCeIWQjgt83yfuHDMM5cMdaFmMOqXvdGQx6MSC05aiXH150ZVlw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DP links init attaches the card DP jacks to the hdmi-codec
component, but nothing detaches them on exit. hdmi-codec keeps the
jack pointer when the card is unbound while the jack is freed with the
sound card, so a plug state change reported when the codec is probed
again on rebind, before the links init runs, dereferences the freed
jack.

Add qcom_snd_dp_jack_cleanup() to detach the jack from the codec
components and call it on the DP links exit.

Fixes: 7e815bb9abd1 ("ASoC: qcom: sc8280xp: add Display port Jack")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-261468@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 10 ++++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 3 files changed, 21 insertions(+)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 79f5f34e87e6..aafe12981cce 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -563,5 +563,15 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_setup);
 
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
+}
+EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_cleanup);
+
 MODULE_DESCRIPTION("ASoC Qualcomm helper functions");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 6ce8aeeb9ab8..927aa7c5b5e8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -32,6 +32,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..1095312509f3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -566,6 +566,16 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	const struct sc8280xp_dai_data *dai_data;
 
+	switch (cpu_dai->id) {
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+		/* The codec keeps the jack, which is freed with the card */
+		qcom_snd_dp_jack_cleanup(rtd);
+		return;
+	default:
+		break;
+	}
+
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
 	if (!dai_data) {
 		if (data->priv->wcd_jack)

-- 
2.34.1

