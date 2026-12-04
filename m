Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399617;
	b=G3gNWxvQZBu78RYS9rGyeoUdBSwUAm2HM2mD0nmTI1mNjIl8wpjzIi4hGVQ4fT+zrvy5
	 ySA1Ii8HNrKP9eEaAvVCm4TqpSDYn804dVjLAxQnpWGdsr/n9TEIA4eM5tcHiYqvxGPUG
	 okNjP/0y/snAuHWjDDrEQpJ+GfLJ3qmBpqg6i9wV5ATvUZdLx2TtP4bRYrVTYQ1GNo9GS
	 CIPksKkbgQJCNo7eIS0+TcI7IjJwQraVEE5vp7FlNr6CHG8oRx6FXsRPok13y0Rly9K90
	 38YeQwKTqJAeF9iOE+J2IstOJ6n/CbhVB0MEpjqha4Rsu9sQckFrf6JZnpWImmdLikQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
	b=T1O/whG3n47rK0O6nnEOFSrKSZjfYt+PiJQM0V4r9ZjfyzD+aT0uOPmmBSF/p/5qbFxr
	 gWRE4lZlTOejyLuOE8DB/7SvdYNx8CpunU4o6sBse1ezSpWRWu/XSfzKpEeKsuuSohPVm
	 gVGJHK4HKWrA1BCqoXI5VsT8+UdCkoA3a8dGLqUu11Rq8ykRK9dwwWg9BWLy0uNeSOcsg
	 4awBsck+dOIFqd6rDN43fO0ipd8vaOqmla5bkc6kJlmanzp26VRNw9EZVUS874wJSUbQy
	 uckjOpyc2BjhHwm4MsbZXnkiMGCraP/KiB+tKmspZLM/oD+YNhbiGrEOruGphjG92tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ffhgw1cu;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18170606A6AC
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18170606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ffhgw1cu
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso10673635e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399616; x=1797004416; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=ffhgw1cufnhhorjBYdT5Vaa8KgHaax5LlTcbbBl6vQydXpXy9OodzY8vBNhvsSQ4xW
         uH6YiwM/McUvGicTiGyWI+KbgEgjVjcIyCtHvFuvaU3pXO6bfa3q4pEFUezvB+thr8E1
         2013KAFoudbPbId8Hv6QNQl19AxYBJDMMtK784OsUYLNZpZ3nmQud0X+/Xb5slNcBMkq
         HRYWMeduI09APimT08GNqtGxHRC4SlGujlf7wAkbm4Rm6KL0ZpFMc/i38w7DWTb4EAHv
         h+T1T/242GhCnI6/OtCxtGHn6awHT2uSuA53zczhLl1GS5mr+aZ6uQoCTTWesHCVAQDT
         tMQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399616; x=1797004416;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=0GJdKo7Xv5PEUIH8aNCuTDP8o6rBszTR/tITfQo+8V0AMDiyzEVUnVaL/xzKE5MK6s
         XpPPpRsL+3w59oL9mqZ3PLbHudRxTQyi0A5J3jG7bdft9LUPhf5R9Kyrr3zGxUS2lc57
         1LpPes2i0XOogXIxExXkBsyujlBNgSY/SPry0Pz7TtX9qSlsrs5DE1oK5YTaRmGb7b+u
         TiXKXDYPIvHqiCc7HDsDhd8ceAoI3htsiTc8eVSLDkbdIswgdgxUyApNuHW8KJO8iwMI
         syZwJ4DpFS+4Wjl32MfvcMRnTZCaVBy7BoQtORAuShanT4PMS+KQ0nQ+5kACj6NVfDsg
         L2Qg==
X-Forwarded-Encrypted: i=1; AL+hErGclRiYigGqOIPLxFi1xQ58slM+Bgrh4MkmnDCgi9dSPuL2VxnQcpYwmKe1w6XXK9OKYF9xufWRVqUZV+Cf@vger.kernel.org
X-Gm-Message-State: APuU4Z/ollSM0J7h7rSWbm8GYq3gJsLnam+4U5NXNrPeQIaBIScSQVVH
	tftMuZs5Oyx0fvVRUMHIDqXEOsCp/i7TTfszHoHxsIzD5RSyGFvigusUptUOnbA/Urc=
X-Gm-Gg: AZFdTZeGEG9JXYUBXlNi63tbQ0XurCvKBoLXEuzEDI6sGXx3Lx4EA3vUx9/4yhkIq3Y
	WQ6ZVNLZLgzVJzyQwqmXc7Yql7RdFjWR3Q3b3ma0Rnzu6jmkY7+5MsOzCS847hmhCWNzPpsBM4H
	FuPdsQTHFfumnU4qn0AD6HJXTZgbeLe9DKxADAXoaoiHj21N1kTbMT8II0iWuIuc6ZM1w9mzeSH
	ILS2JEdGTQszBzQezSoEZMaFzcBMXtoYv2AqRNgwqWjUGCF7SzXGymHaXCpy7w5uZ7xmkJKS3Zh
	MdEbZ35qlMC5TnUH3sj8gqPLL2Je6wKDelZcbqsqJ1ZKxie7VIjw+hg3Zf2g1WsRhgY746aR0kl
	zQ7vbrMbuKUayV3UUaBeNa6Dj5Ab0UU3Pz7Bu6Mx51CKJveT43xfkkEj+nYu+dt9AgDr6Vvs6VV
	soqLHiVyk4L7w2XrZU3mD3aIsw69wuQmOTAEq13a3tZj9Vo8rfA0Yq/JnLw/PKxcL3kFI06ynVL
	vDhR70CjLd4qJJoxI6GJyCghK6NP/YcmBCllujB7Vf5XjGfW4hFR48hQ2XXEHM6OVu8gvLwgxuW
	HFnqImIgVU7CnPWQvzaFQCHqvS7u89MHKKf/lCSwfIvhgkOXELY=
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr46783805e9.5.1796399615377;
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:22 +0100
Subject: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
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
Message-Id: <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2400;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UX1Tne2tKvwx98oB7eZ/uqM9X8LAabEMp74ho5pRl64=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHvxTfG/8nqmVeZJVJGwveZgP5Mt2r/KTBajdu3
 MOXcYIaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7wAKCRB33NvayMhJ0ZxzEA
 CzDa7hlRp5SbtGhO/Bx2KXZY+G/ig+U+TvZdXofkof1V9r+FI7DoF/cnGjZzrFauPyOT63s781m7Jc
 1t82hveLGKtfWnRo5tgDi+kFs0fC4yTeblr1MIKuKHlmCNxjJe5CHmQPST33WM+T1v0JSg8rZoegJI
 ZVVhUTnFW+YBwk556ZoUOYI/51xcqyFzkZutx3zXK4c7iwI2A5gd0Hzjn4PWCkVoelLU3wuhqcLhRU
 Ic9D/wopBp2tPYvMy1+iQYMiJdh85hikBVImsmQfAR+bHEZhrDvHhxr1RqCAhpb9e/sul4x0p9tSBL
 4AToeTVNnmMPtD3mHQEge6EYAjciWI49FgzlrMMd7tekawqhBRzC8sbF49/6M6FpS7n066d8gveuGl
 jnwh5GNmsU0Lx0uTgBCvjt5BPOlVBmrBrqCBPq2w2YRRB0JgV84nwpG4TlnoNniH9SboVJ2o3iZ+Q3
 4ZSYkEQBALH62z/D4XYCb86D8kquKEgZ97gxXfjNNmwHIpIekwyi0TOGL/XF4oLXqbqezpWIh7jgUK
 YYM18YrNV6RZVpEROojXWO4pUnjxEaSqoUoXssTQm7OHJXKA2V9FdJ0I48+yVZjOUaYWiVg2WtrFrf
 Cfqxh3/6eQZzif92IQn9uMF2hfHKbN39EaeMasJMApRedgwtO0F2VfvgILUQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When using MI2S on non-core LPAIFs, the hardware can only
fetch data from the LPM buffers and not from DDR memory,
like the RXTX/VA/WSA codec handlers, so add a way to describe
which LPM memory is used for each LPAIF in the MI2S
descriptor.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c |  1 +
 sound/soc/qcom/lpass.h     | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 902ad6554510..a83507c2cd55 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1437,6 +1437,7 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 						&drvdata->lpaif[lpaif_idx];
 					drvdata->mi2s_intf[port_id] =
 						desc->port_desc[lpaif_port].intf;
+					drvdata->mi2s_lpm[port_id] = desc->lpm_type;
 				}
 			}
 		} else {
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 70d64bf3f073..71f1274dfa89 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -153,10 +153,17 @@ struct mi2s_port_desc {
 	unsigned int id;	/* DAI ID */
 };
 
+enum lpass_lpm {
+	LPASS_LPM_NONE = 0,	/* DMA buffer in DDR */
+	LPASS_RXTX_CDC_LPM,	/* CODEC LPM */
+	LPASS_VA_CDC_LPM,	/* VA LPM */
+};
+
 /* Extended LPAIF MI2S layout */
 struct lpaif_mi2s_desc {
 	const char *reg_name;
 	const char *irq_name;
+	enum lpass_lpm lpm_type;
 	struct mi2s_port_desc *port_desc;
 	unsigned int port_desc_count;
 };
@@ -197,6 +204,7 @@ struct lpass_data {
 	/* LPAIF instance and interface index of each MI2S port */
 	struct lpass_lpaif *mi2s_lpaif[LPASS_MAX_MI2S_PORTS];
 	unsigned int mi2s_intf[LPASS_MAX_MI2S_PORTS];
+	enum lpass_lpm mi2s_lpm[LPASS_MAX_MI2S_PORTS];
 	unsigned long lpaif_port_enable;
 
 	/* low-power audio interface (LPAIF) registers */
@@ -261,6 +269,19 @@ struct lpass_data {
 	struct lpass_sstream_ctl *sstream_ctl;
 };
 
+static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
+{
+	unsigned int port_id;
+
+	switch (dai_id) {
+	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		port_id = mi2s_port_id(dai_id);
+		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
+	}
+	return false;
+}
+
 /* Vairant data per each SOC */
 struct lpass_variant {
 	u32	irq_reg_base;

-- 
2.34.1

