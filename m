Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399605;
	b=sBmUPR819MwAUsWdy3hWFhmG/HieI8ucE6c9owiQPyhfkht+G3sJBGYRB4BGuUD5+iF6
	 4QHZQoilB7On8p0eyeTTrf4ZUnfWRRTjWH6Z9dKgV194HODaOwZ84pOCc8gVMp3k5CAKn
	 ME20oyXKKuZ/VBPQvAnVFVd/ij3rp6oAzKuDeWF42qNs24q/jA5U4DUC1WATgx8i+chDR
	 7dtcDhxx6HpnflQ2xwq1KnwglghVsxYiOm5xYT8H+KUiRr3XLVkrWTnM+cJ7cisu2bxCL
	 nCeNjka+gw+4WVgBMmULshV5wPSbfIWvv/Bp6t3BavITWgPvqzxxzRIBAz5sWIcFRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
	b=Krfphv7x6C39pH+yIwA6gdL0K6SculCH94KnY/ofnaXJu3axkYTRjgKyCSogbJiE4hIU
	 02ygPyXfHmXyDO4SrTH8nCXGNWH+VUkcoz2QyQQEIO8Oj64bHSQ+c6DIteD+g6KYsNh2Y
	 X4fXo9ehbm5DwZSv+d8tVrQDRuFDvHk78hw6M5rjMbzV3q9D5sTCZP0gORI05BNpUr/VY
	 t3XdSCPjqsSMT2FIVGm9DxuYO6brF8uI0pFwyhA+JvywjW4G+grgXIVuysfknKu7NQ4Ba
	 LnDXBOzzfEx20nSJJV3Q6byi3ks70x5MKFQ5A3jsrr5dBbMHGDZYsy0rq8EQkJQI9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631B8606A334
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E4F6Dccs
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e09aa5264so712800f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399604; x=1797004404; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=E4F6DccsZhbQZecVfAKQ2yrG+WmmrMfkyFuVXNIrX4t+aH3GWrVv+133PIeePCn4ak
         HLcZNvR2QKo9wZVBgzHRw9Q8JzY3dF/q+2hJq/voReEsrUuE+9P+QMDWJsOilfsoZpSn
         TXhae9UNaut64lpOs61XXP8S/aPicu3pKMHJ9vWgu+9OXU19tr97BHAWoUDOSuJqbKE7
         eDkVB3X6V+/cW5Q1uNxsyyQl6eXHhKG4HaEkJoQLBezFhUubuZj5MszpSlG5wjX9805T
         71OIMnyQWJ760CeVLauIvxnjHD78QbI7I0I5RKeIX9eztWnpIGVfEgROKaNnLHAZdur4
         ketg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399604; x=1797004404;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E1l3muk9mvj2eUO9vG6GnMDOjISfB3yngVtzlHm1Fos=;
        b=GB4WC45ObWfVY3R9gshL017MVFpAOCd/82gLi6zjIykCQmOFITAmOHwgDRJ7H1icIy
         sgEq/M79t3wsGYMk0QOgN9swfa5Ij+HrgNUrOTAVu4Eax7+TBT/lowPs1pizz9/LYgzy
         QZAOIyC/WbHi0oHbOBW2ixKfge2ywwqCf982pDzv6PNLUdz+qBu9IkgEVSHDo7HkIB08
         UgE633aaJQ2HoWvUu5u0FSzjcR8sUff+YkLlRoTHUoXSF0y8ObzRrVDEXto9ehJoxQrW
         88PD7bS5mK6IDTyFaO7w8aYnKnlxxpvhwBdpQwQ0WbDTBGeWvP8QlyZQ+yMZTLjzHqke
         WyBA==
X-Forwarded-Encrypted: i=1; AL+hErGIs43utbdHuvQI//w+8e7mtgmcNk1nwx1r1jg225a9/VJivW+N/SERTjABJoL08r7uf0a7ERrHR1w8Ab/G@vger.kernel.org
X-Gm-Message-State: APuU4Z+N2R4Z/LFNq8cJmzjacV97Gqs0yOsMhJHAeyGQy/iPXmxEKtRx
	WGBAZo3VPwHxOZvZ+8HwqBIESIFhjL/iGID5Y7jtpJAIBt66vpKs3oFcH+eDaHa5lCw=
X-Gm-Gg: AZFdTZfIFe5xLu9kC45TjUdqT2hzHYQ6BNhkpAG1pU1vatU6gK7p/Lj0umz1dWmD42X
	UKVbBnbKTZBgiPsrQ2wuYCuFLzKxXqJAiGcUUERvBqtUWkdxAElAc0MV5RlmIdSk9KzugvaUXeq
	LWsh6vvzHZAmgXdQcpZH3lXccF2qWfewhtENne+pmjIWkWQLULyCoghWvmLGuluT9S1Z3cea8r3
	HEcFS/hWZV5wr6IArNKjr3iU3wZIvmCPFjnReWGyqITuHJOTVlZ2McQ74qYCqFU4z/eu/zZ0qqf
	T1jaWGe4FGb5gy/uYf06QFU6nn83Eefm/j9WE8xmx8P6Oep84L645rMDuEcq5Nz15VpL3miVSyw
	FNTf5RBzes8hZUr368rOwUs/SPExsUmCg8wMx1eiYcHpy8IHb3ghbpIuOXuyKcKTMFcKlR3eZm8
	RHZn3x3W3gP96VVWigbcB5jQW0Ps+gmmrbqa7aFIekxYV3X/NE8nc6X7ziyNlWp79ld3zKjAetq
	lk3IBNL5JdEN7W/eT0y2WIneePyfvlaWw/ltBknVm9J5OE6Q8eyNZRYiOx38if0pCg4D5TOwyC2
	aqkMTQoUE5T0jwjkA8L+jWCCRHIWD3RuhHUQQO5YtoFarpok1w==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr50197975e9.19.1796399603732;
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:23 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:09 +0100
Subject: [PATCH v3 01/19] ASoC: qcom: lpass-cpu: fix RXTX WRDMA current
 address register readability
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
Message-Id: <20261204-topic-sm8650-el2-v3-1-8384ef0ac751@linaro.org>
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
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1433;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=ZWtXXIAu1ROHouXHoyzPIX41ZECCUibcP81WQj1ZjMA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHpobOFBH4KpY/Sgq0uunTFa1XhEW8M6dcK80Tw
 18G0ynyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6QAKCRB33NvayMhJ0RPeD/
 9kwQnH99iWTwLwBUH6nYbs8cqSaKMe5Zpm2RLiLWcaXxTwuslO2NGMrvwEWmaGQnfYjw9pipsbbZU5
 m3q7PPMB9C/sMox1ovfOr4ufHZ2QJrsnwDj+K6oPHTtmfJk05zKQK89ASYUSjfkQxTK12uO0nbtVvv
 NLSZC1N/zFHfpReNp1ZLT1Q8dDkK1srIS67IFMyw0oOQ9shwOdfBNqkzaYkNuCbp+6ZL1pWgul7rN8
 Vb2XsDvpHOA6P3q7ZUb/vIxgQoIbracBKLmpDVDMUXZCv6058cISFRKDnwG+gm3aJWsZuKJI2nq20W
 pup5SIGLKEEpAiPj7W6djBd2Mruk6awrab3qCf9cKGdWPV5U5qh12QLG4N7G0P4ZDZLFEH5d8npRYG
 GsVKSAmEDGp2BLXMao20oXoCLB1n2a6j3yPbJgy2LvMU3bxZMNk3xtH8TA1XaIaLOYbeoQE3Ht+C9n
 MlmxKDZMO22wkb5K8IdqyEkkk6NTtxeFk9w0wOJuc0vxlPyg71hSutkUOxM3KNwMprOnRW51CzTExM
 EujPa98cJeXdlb4Bgp5+AdSvVqRpLHjqEmLdsS3rJBi4oX2k9VlSgeTxPurZn49nMvhYQP9lbmo3tO
 C5YKn5SNfVO1eJtpieg+Aoln9kJ+EiYgRbtFy7rF/jw+Ci/8SL7sspckGtHA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

__lpass_rxtx_regmap_accessible() checks the RXTX WRDMA current address
register without adding rxtx_wrdma_channel_start to the channel index
while all the other RXTX WRDMA registers do, so the current address
register of the last WRDMA channels is not readable and
lpass_platform_pcmops_pointer() fails with -EIO on those capture
channels.

Add rxtx_wrdma_channel_start like for the other RXTX WRDMA registers.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-213518@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 81eebfabcc9f..5fb20e284afe 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -843,7 +843,8 @@ static bool __lpass_rxtx_regmap_accessible(struct device *dev, unsigned int reg,
 							LPASS_CDC_DMA_TX3))
 			return true;
 		if (rw == LPASS_REG_READ) {
-			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i, LPASS_CDC_DMA_RX0))
+			if (reg == LPAIF_CDC_RXTX_WRDMACURR_REG(v, i + v->rxtx_wrdma_channel_start,
+								LPASS_CDC_DMA_TX3))
 				return true;
 		}
 		if (reg == LPAIF_CDC_RXTX_WRDMAPER_REG(v, i + v->rxtx_wrdma_channel_start,

-- 
2.34.1

