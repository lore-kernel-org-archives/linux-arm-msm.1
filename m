Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399612;
	b=HZOwUR6Rv60UZLt82KEGKfsGWzgYNhQdptPsHE/FUN62TH5fKODVGWsxg6250LZuX2Oy
	 VYKGEDBjaiHyK5W5Z/H80msmIOJyMKDVz7MgGrKU5WaeFTeMF2LZAFFOTEL8RjkLMlli4
	 jy24zvo6VwL/vDMlSH7D2srqCPLSLQLJRIeqNDItPrQNwOBymyTl81D3ZJRoBNBv80a3S
	 bm/WecZcKvN0elWrcTiZLqy300lEvBQxQ3rxAVVAtaZerGmaHQg2NlsPGAIdCw3dwYmJ2
	 9DftORzifyWVt1kb9HQHJM+nZlHuuigoFBTPQ04Fb8L70ViPmJH7MO6k0yF3NchYBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
	b=pdNEDehYEvoai1V9ns8pU//MxaZJ3zsd7jix91U2gTIurBGoIjdJ8LLPLYoFbkaR5LU2
	 wYXhN1TIV968SfNRDKxSjz/r6TpOz4zEpPlMnRx3FvSmjCD/KyCiHMo+ZO+V6HER7q/DB
	 3lFaCb5Zet3OFQl21uhZE68AQxq2QTdXbNpmOwrGU1gUKzRBm0UUg6OK0cR1Q3xuet4g1
	 zk/V5JfhgARXa3to7wjS04vbzeqMD6VXXaMfV/RESJJpPRXHfDKmuoIJ2/xJ0OdGkeVYf
	 0rFMpA6HcQiSSKwPK/ckGsNwFhU863nDahrfLjVLXyv0DdmC/gFC+5q6nNVVQZQ6x9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=okeepu1S;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FAB60A380E
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FAB60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=okeepu1S
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so991297f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399610; x=1797004410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
        b=okeepu1Su++DzhsnoNIsuep0XMfpX9nX7bVivqNcBl1SL0tMMUXGtaug0+GVQPPdbg
         jgH6FiorPI/CpS/InlyHiWOy2jTWSKTZsRaHwWfj3Kj2+cqaXvDBNb78Fh66gCvx3Cfm
         5MAwEDQ6nE3KT40a7A3O7wBp3WLnNCyYBCR1WIWm920HybXWn0u81dqGKedhpbsFrDQK
         Pd3vdoJ5EUZ8G2t2LZKwLmxZgJVIKjh9oHJPnVbP4wwTccW/ZV+NuPjqkGzK/Vh1C9cF
         e+Ghk8x9fikgbRhprfwpyJrmJ+r+SiAIVY8c0lCLAF2FSc3uk11MLTFOx7b4LOEPcuV7
         bfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399610; x=1797004410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
        b=blcGTVeNZAq4BniPG/zXzT/3b8BBz7XMAby11McQHascJS9oNN/0P6/EOVwBld43K1
         cuTrpWJ1dOTbLaO01VRlH2cmWuvq+BvSysoKv303Rl+0pANc3e3zzfqmB/ozytyLSs71
         w48E+5xWDFox7jZ6pL9s5RQb3BiJv6dQNg5I8Qx3Ti4/PMddvDSHXcdhmQE8hHucajbX
         gHVYl3rAz2ZNrcAMjS7X0g1U4H4ikiRD+oZ+Zckl3WcA9Yux9BKC0chxy5Qkqfi66Mkb
         X443RKUC4WUQK+YMADgQ/zujYVieB+7RpZnnRC2UlFxyqJW0JPqsijjBvPr1Ok5IHiYm
         9HPQ==
X-Forwarded-Encrypted: i=1; AL+hErEKtOyn9j2lBdljV1et9237TUHPZx5qi0zXb8Me0BpZzefoUn7ce/gIYtXgC24vel8mqNdcNvlnkZ4lcOxs@vger.kernel.org
X-Gm-Message-State: AB4q+uEqZ+PFEBQssUhhORlzAC9ZyqbjjiJhLlggojB2aAsifzhSU9RY
	8aasOykCp/tTM0NDtNUCmPeR2rKG9zAfvxgQ3ERzJP7LeO+NYTCXKDRHbG9tl7MX+Ro=
X-Gm-Gg: AZFdTZfBfTqNfOQ1clhuAb05yeT+nJEN+NsF72cYYMppQft0rzonsG2DpJX8ika8138
	tTGuMUrhNkfsooGDV87Xj4lYFg0MArcCT8aszU7hTmR22VQrd8fvCfvgaoA0LpoP5zdgWByR/N6
	YRb+RzN4bVvKyO8p1ZXuejebUwuFWErqXA8exILN9Iuahdg6pMA1ZDBsOsozP2j1A0/r1P60riI
	hI5hQnGFf4qR4nKu4+7ipwONakKJmrhFR0/CAPATCWoteS0Pi3nNSX7VUWsB8SYmyl3OpRcwqOZ
	lC05D1o0LjejrbUpAVUL4K8a59HY1PlarMYNunwVuSLkDroP1JTdZdhpBLgUHsrWV8/Ippz5Y9F
	uUXA0RXbC/22CrfgBfZcttH4+/ZDr7r15AGEaaQSvXydmmuEIe9fqnvlC5kATv/sRWhgECjBjfC
	UuLbCKlmV7llnTUfdvdZK/FQwrCvG48OthHbXRSifT9jUNyqxlDqTNYH5ekI1rNftmbYiTeFdB6
	bP56j+hZ54n6srVWzZYQv5jdADu+xSLEl2/CpmYDY+ToGUBv5QRZivyC6gRC6hoMSwSJcG/6u+j
	mt+4CpaRIyggUo/Yupb+Xid38oj3S/9VkVq9/tNpfWYc/h8o5w==
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4d1ec91ac4cmr4753423f8f.51.1796399610031;
        Fri, 04 Dec 2026 07:53:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:29 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:16 +0100
Subject: [PATCH v3 08/19] ASoC: qcom: lpass-cpu: get the optional
 codec_mem3 clock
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
Message-Id: <20261204-topic-sm8650-el2-v3-8-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1381;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=pXnTVAJqMJDc+ez9ePxnZpJ1MFfUD+R6xCuBW4vIYFQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsTAH4uTz2trKCupvoiMOkayLVTiyauMnWrGiT
 /u9m4sCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0XjyEA
 DLnpXhviUSsACHb4HZinP12XnjHa4htdWvdXcsU5OXfIHsB2Tc2rSHCoEN6/dOTFVtOE7P1pI93wM1
 0osxDfL8+In20SsfJApliHNiHPqxMzK8RnwpecIOjpYUZQgDUMSjJKX1VtaPiofDmGIBVZItYMdkjJ
 izUZY6aYMuj/WWlq8GrnvMBj7O+zvksUptLxaL4hMON/qKuz298WUxoFvny7lHdSd05l3X6QYC18PZ
 KhHG4dSGn+KsEhZW13oweUurC2SL/1QJsajRU6A3sewMMw+TdxsmlQNVTeTbHjVVv1q2QsPx/dZeS7
 84iBqPdzE1CExtg/Pq4IQBRjLlY1WEItGW7Asa95FX3ffc5wWsAszINOh/saKvSqBfl1uU7XEsZB7T
 Q6ZsXUtLJtJCoPSbCymxn2NKAq7NAUqDf/4vkre4DxHSfsHmAjryHwn5+gpRoI6p4z5y+oaqRom7X3
 7dIK5fnzhriVgqHNRZAoEnqCSAM84cfZBzWEOiySaekySeAEmvs1Qw8qUNihUBtF9KuQjs6QKfPk7A
 pyq8EzdjWLLtx6hcWNCXW/Pp1AQWtXU3Hped6KYA2smWXrsfM0zjDqCK4XxL001Z9KBWOC62SgyzrE
 D84yZoClRdMHzBBCd+bZQRoaeMNsbwqZ3A65bbTxx9QBhDilTH9ZCsl71cgA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Some SoCs like SM8650 have a 4th codec LPM block, gated by its own
codec_mem3 clock, which the driver doesn't get.

Get the optional audio_cc_codec_mem3 clock with the other codec DMA clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 4 ++++
 sound/soc/qcom/lpass.h     | 1 +
 2 files changed, 5 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 5fb20e284afe..308910744223 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1072,6 +1072,10 @@ static int of_lpass_cdc_dma_clks_parse(struct device *dev,
 	if (IS_ERR(data->codec_mem2))
 		return PTR_ERR(data->codec_mem2);
 
+	data->codec_mem3 = devm_clk_get_optional(dev, "audio_cc_codec_mem3");
+	if (IS_ERR(data->codec_mem3))
+		return PTR_ERR(data->codec_mem3);
+
 	data->va_mem0 = devm_clk_get(dev, "aon_cc_va_mem0");
 	if (IS_ERR(data->va_mem0))
 		return PTR_ERR(data->va_mem0);
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 68b71039b981..4231466928d4 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -107,6 +107,7 @@ struct lpass_data {
 	struct clk *codec_mem0;
 	struct clk *codec_mem1;
 	struct clk *codec_mem2;
+	struct clk *codec_mem3;
 	struct clk *va_mem0;
 
 	/* MI2S SD lines to use for playback/capture */

-- 
2.34.1

