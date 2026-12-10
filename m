Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913584;
	b=cRUi1JvmUE178XlTXXGg/jHYCUicRXP4JRtzuyMzX7EugCIdGHLbz0TAzoj6NYkhTC9/
	 6O6UDJoAJKpZT+uanrTZEGzircwCXfBQVBHwc/HBs9zTtlpONibODn1G6svMS2ZuKcVRA
	 6n33YkE6zNxzF/B+9MlQPqh4f/KWTEVvrnbP6cFAR2mxhesZb7A9QyQLD3fGwSdU41f9m
	 TXoU+hPmwfbkZSHH/eflu2bZFPyrK0xSkEAx4iyt8k0qIHnANKNdqPrlB8qbesgqtqtlY
	 a2hXdKDmwnUXuufRVdqSz8yfexMluc8M+w5ptbwvQjbGiaESCZrxiden1cD9w8Y8+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
	b=SEHgyJOUjn+JPi9xoCSzWFL5BZHU2dPiM08qTLY1IzoJeSvUJoLzmdmFeYResxX0GgGV
	 FYXKu2HMTgYlGgjMSGKCAXn06/QrByHc5OUonm0mQJXTiDENTWFtnhuNBqtdKVxnX8SEn
	 QyEsg7NoCFCJyP13VvcQVK+2i0r+RzrWmiUK6Fqj3sxv5RtcAKEldrFO2+GAmNZxJ6glw
	 AUS5//Fy6IRoSVPCWw7CXgh7DULTb/4Ys9H88KNkRw2gpri1pj3R0jEiPzBp74eZwttv5
	 jTgfFSuS9Tg/r2RBTsJVp59UVo1+AsBTIgj1QbWemOVT7V73Vo22l2C4bL/l4tHiwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="hBWp/QqD";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB96606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB96606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hBWp/QqD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4369385e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913582; x=1797518382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
        b=hBWp/QqDgJHexVzcBCV0OSfCQ7kvQMkc7VBmmPp+Miw5gMiN2m8P1VaHCXlY/KKeU3
         8zBIcHB+fGZ/h+S5QYWK/yKgWWB7GlyAhS1F7oCW28B+r/Fv+DIC2xaud6ceqfLajiO1
         yG3/+P0pBUjSERxIHcNvF5ORzINZAMUIu/W5+OUbubfcNYT4Qjj3x2753+VTxvxwlF8Z
         LSQ+Yr87pgPkeGzsK+MSaM8BcaghpCh7MTLsKGMZz2i9WvgmMdhmtzrHyYEygz7jzOLz
         eddfPXPXJhqxlu7tHpCGO/YJq+R1ggm79MhuTPnZOdfc9paDuFha0CmKD+nRYtV9ZQAO
         R4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913582; x=1797518382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWouh/Z5Zk35RKMk9TnYCSlWQmzyfwWSaz71AHXiDSs=;
        b=2vo1cgQHO8WMJ6VVKqLiGdLiO5Hw4awXqTVE8mmToCqm70+c6vo5TQZRDjQR+379o4
         PDJk1z3ZXluCEF7tW9XFfwd1fpvgO/9nt7kEVb8GBMVYfaSH9gZWGcShtd4w0o6Fllyu
         gqq2Dvt4rRory0GlsNaBWE2J8ha5cu0ew6hdvrq9SZB16QbRS0xkGAer32Qd2GkZjbk3
         FAIbgn1egeLNjv7O3dljLjSJa71qGSnwcv2sgaM6TSEOywpEQGlb2yR9ATtSxbLcCl6x
         NXjiKwCSTTCiBSjeWEHWfvrRjqwKUmSLJ23rypUMNUFgi2IWr9lnXu+Z8/9Oep5DLWAZ
         gJ0A==
X-Forwarded-Encrypted: i=1; AL+hErHdrRj5yUYyE8AnA63ers8YPY3s7F6TJO4lA1By4BHrRhxouPVP68cmu8UCOPnb1NN04BHqlHBlFXaQ4okC@vger.kernel.org
X-Gm-Message-State: APuU4Z+eWOSrgX/7taeMQvb73uwggQ3ZowwDTz+MFqtWl/n18dnZ0FxK
	sNeSgKgwjlQBCI1KD0k8h0exb655hPElP39q3NGhyKff8kcvhrsRMOETskWFVn0UPVg=
X-Gm-Gg: AZFdTZfvUjLwSvuApVW7fMHkDK4VjTcCyv0tjzigTElb4ZUgGTXWoACGMoc+saV4YrP
	SDFZvbGqdEQqpl8Cob4btmEGjjjp0DYXT/gDHxAClo3r49RgvKWsyr5B7gmLX7E92tEDzhmyCef
	Myanl55K3/kSWfiSCXcNWK549uxIuOVHBcgH39mxsOT6sNkxuFh4yqfCFcZCa9ObkU3/GHrrBZk
	6h9/0iyi5qcjy/xVLSVA+chYPmX9P/YZbuNiUztl8gv7GiZlBiAMpBOvurDK0SURCdzLBGQ/f0C
	PUxVJZPwb849N0t0VY2fdxy5BwhtySsdNbtsGNXq4F5wU9Z0yf7+UDH4InAKH1BKlv4aMIDFbk3
	1hllxs7hX6MZQCaGCanHArKXz7B3301ojYVBOWp+rFZGGtnC9QO4LzNwfag/MBRrYYTQlH9EAYu
	erghJwqnoxhmVhu0d0d/tRyl5WK1+D656vywv4XSnHD97LANuQmmUs0NZeMuBGWZk07Sy/6MSiU
	knjp/IoAx5kTfAS2SbyCWtmEJE4iIf891uIpYezyMcRK78UAQjqUiaExCEQIgZNJGAiWg8zggc1
	0f9AeifTD+okPm6fm967PsfbuwIM5ZoRCpLfxrtAtgHHa/T1CQ==
X-Received: by 2002:a05:600c:8b62:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc0ed40fbfmr115091105e9.23.1796913581773;
        Thu, 10 Dec 2026 06:39:41 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:30 +0100
Subject: [PATCH 07/14] ASoC: qcom: lpass-platform: check the LPM regions
 size when allocating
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-7-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5245;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=yDdC98bAxth9xFBI4yyvmMSyaKfRTVMqYdVxi+tuow4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmj//Cnxl06OMZRxnA7SmwRC8zRWsnWXo18xMMd
 KvWJKlOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5owAKCRB33NvayMhJ0eDiEA
 DI3eLBbbvSXduv/05CeDzNxl79r4wfnREraYtIq2wbIkt9NgX2a7dV97skLIXn+/7nIaOqu9j7WykK
 mTJlUNFsxgRc3oYDkfRh4keh/scC8J4PmvMV8h6kRNq9k+031DP5whUJmZL1RE8NVhkN6PkbnbErc0
 nj/XZe3FvLsqgicGXSUIKQMsDYOSOEaxu9DkAMRmi4gidLt824lcOafA8cKKHbYgQ8D8j7Z1no5O9n
 OQdD7JhHscGuYw9G6qvpD8UC6DY4u9fEZfIEJ6QgPKmMoQQnpX0BFrFQT+W68M4cxn0Mep9LtTY7uJ
 eHR2dju5OIn02+IM0Q+bh0U+Y5i84+KqZfM8HHpqegU8yC+NLkcGMkHLEimxYllEvlX8F4FyAHGDMM
 HzBJYhtAhSiDO++uOwSSsRJHF+L2E9KchtC0oQUwU/hDBpFZ8JJFH6M+6Q13/kdjxGNSL9D72+N49z
 YgAUiGyaWGqqElm/LSoN2DonWRVts6T5AiLVarDwLuu/+YgTCoPmpfD2xi+L4Ttld3uhyScTsYaop1
 /GI7AHyFYHXNGFmgpQ4VtN3iYPjqcVGYorBbfWdRtO0vOQlfdwFAP3HENkmHaiH6zT5FVqUm4r3HUX
 HbxL47UdSCT5S62sUwqEMFlHzM9vTfnYAx4PWpCQKBQaly6xBfMjXVlN6fTA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The codec DMA LPM buffers are reserved without checking the LPM region
is large enough, so an undersized region makes the remaining size
counters wrap around, defeating the following I2S checks and handing
out offsets past the end of the LPM region.

Also an RXTX LPM buffer can end up on a memory block without a codec_mem
clock, like the optional codec_mem3, leaving it unclocked since
lpass_cdc_dma_mem_clk() returns NULL.

Add helpers checking the remaining size before reserving the codec DMA
and I2S LPM buffers, and that the RXTX LPM buffers have a codec_mem
clock.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250324@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 88 ++++++++++++++++++++++++++++-------------
 1 file changed, 61 insertions(+), 27 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 4839485bc3bd..7a264b0abf45 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1531,32 +1531,66 @@ static const struct snd_soc_component_driver lpass_component_driver = {
 
 };
 
+static int lpass_platform_reserve_lpm(u32 *offset, u32 *remain, u32 size, u32 *res)
+{
+	if (*remain < size)
+		return -EINVAL;
+
+	*res = *offset;
+	*offset += size;
+	*remain -= size;
+
+	return 0;
+}
+
+static int lpass_platform_reserve_rxtx_lpm(struct lpass_data *drvdata, u32 *offset,
+					   u32 *remain, u32 *res)
+{
+	int ret;
+
+	ret = lpass_platform_reserve_lpm(offset, remain,
+					 LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2, res);
+	if (ret)
+		return ret;
+
+	/* RXTX LPM buffers must be backed by one of the codec_mem clocks */
+	if (!lpass_cdc_dma_mem_clk(drvdata, *res))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 {
 	u32 rxtx_cdc_dma_lpm_remain = drvdata->rxtx_cdc_dma_lpm_size;
 	u32 va_cdc_dma_lpm_remain = drvdata->va_cdc_dma_lpm_size;
 	u32 rxtx_cdc_dma_lpm_offset = 0;
 	u32 va_cdc_dma_lpm_offset = 0;
-	int port_id;
+	int port_id, ret;
 
-	if (drvdata->codec_dma_enable) {
-		if (drvdata->rxtx_enable) {
-			drvdata->rxtx_lpm_offset = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		}
+	if (drvdata->rxtx_enable) {
+		ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+						      &rxtx_cdc_dma_lpm_remain,
+						      &drvdata->rxtx_lpm_offset);
+		if (ret)
+			return ret;
+	}
 
-		if (drvdata->va_enable) {
-			drvdata->va_lpm_offset = va_cdc_dma_lpm_offset;
-			va_cdc_dma_lpm_offset += LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
-			va_cdc_dma_lpm_remain -= LPASS_VA_CDC_DMA_LPM_BUFF_SIZE;
-		}
+	if (drvdata->va_enable) {
+		ret = lpass_platform_reserve_lpm(&va_cdc_dma_lpm_offset,
+						 &va_cdc_dma_lpm_remain,
+						 LPASS_VA_CDC_DMA_LPM_BUFF_SIZE,
+						 &drvdata->va_lpm_offset);
+		if (ret)
+			return ret;
+	}
 
-		if (drvdata->wsa_enable) {
-			drvdata->wsa_lpm_offset = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-		}
+	if (drvdata->wsa_enable) {
+		ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+						      &rxtx_cdc_dma_lpm_remain,
+						      &drvdata->wsa_lpm_offset);
+		if (ret)
+			return ret;
 	}
 
 	if (!drvdata->mi2s_lpm_enable)
@@ -1568,26 +1602,26 @@ static int lpass_platform_allocate_lpm(struct lpass_data *drvdata)
 
 		switch (drvdata->mi2s_lpm[port_id]) {
 		case LPASS_RXTX_CDC_LPM:
-			if (rxtx_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
-				return -EINVAL;
-			drvdata->mi2s_lpm_offset[port_id] = rxtx_cdc_dma_lpm_offset;
-			rxtx_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			rxtx_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			ret = lpass_platform_reserve_rxtx_lpm(drvdata, &rxtx_cdc_dma_lpm_offset,
+							      &rxtx_cdc_dma_lpm_remain,
+							      &drvdata->mi2s_lpm_offset[port_id]);
 			break;
 		case LPASS_VA_CDC_LPM:
 			/*
 			 * VA Codec uses 12KiB, but MI2S uses 2x8KiB for playback
 			 * and capture, so it must be large enough to fit
 			 */
-			if (va_cdc_dma_lpm_remain < LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2)
-				return -EINVAL;
-			drvdata->mi2s_lpm_offset[port_id] = va_cdc_dma_lpm_offset;
-			va_cdc_dma_lpm_offset += LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
-			va_cdc_dma_lpm_remain -= LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2;
+			ret = lpass_platform_reserve_lpm(&va_cdc_dma_lpm_offset,
+							 &va_cdc_dma_lpm_remain,
+							 LPASS_RXTX_CDC_DMA_LPM_BUFF_SIZE * 2,
+							 &drvdata->mi2s_lpm_offset[port_id]);
 			break;
 		default:
+			ret = 0;
 			break;
 		}
+		if (ret)
+			return ret;
 	}
 
 	return 0;

-- 
2.34.1

