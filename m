Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399607;
	b=AZalhr+qVVpYmV0ndFalfxSMsApm3BNzAyTSqYoVwwuF+zI8mAqV+R6hT9zMO+K+3hq2
	 qq8SiA/OzP0/IBfy0sjR1coqY1f9eBWgK3OfY4rWn5fofs3PwyEcFgWa3CjnrVdfSapHj
	 tVvXPRaaZo8Zn8PfPF7tLVXT5Ajg8JSbI2EJe1QFobqZvv1T0QVNpFho6LBrdkp65ydaa
	 LLK7pOKo2fyq0k/5qJZyUbEcy1Hgcbz54CSgJ0iA545+oFirmacz72RjUNkjhRy24triJ
	 9PU6EUYcvaTceDmKUAOfpOUQ2IhAhVmG09fDqmNT8YtRJkOevqYCF5z6vRuOZJIgLVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
	b=4aUbxXjKC16CYnMbsL4XHvfDjzJbwgRx3FUbcpb2ITes0ysw3iJKqpHWdxWsSATG5YUU
	 c+VgcWebNXIYXMV4UB6kphiMaZ+ujfcOP+glsy8n9pDe3wjmBf12vwUbUR/rzbl6VeQzQ
	 tJFJ92pw1vz9Lq88XlOO4nQxSxJ56GHOsXi9tCb1xKO5eIsrKxIp6G5Tj/vfaXOHjju/P
	 959V+78G8ge1koz3AimiJZz1dSXFTxIMb1l7VMd9JUra3DeCJsHvBHkoJGGz0VpbKg4Zy
	 9lsxAgx49esN3uoIqjVAZv+dVmFdbtNy/VOROrskUb1cxrGqJyc1fmOmfgrT+RZFatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6FsdYuG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFD2606A68C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFD2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6FsdYuG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso6460865e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399605; x=1797004405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
        b=V6FsdYuG98rHYJIsUaFqa38wDPCgpvTifoDvhSHFYKs6brbMnCpLz3JgbXj7TUocQ1
         XeZ7x2po3shHHPY2ln7okPj/RQjDI4c8ZJn7pavicRFbTl2+gTddQSoqun0vHZjRJfzA
         GlAxUS0PcFUr1FfBPli11Fkj5E+p9w27CEAORNWcl5EzjozYDWr+kwjnVYJDBAE8mttb
         U4tV5DJeHkN6BASTUN+b6teFnzX3LXSpirXP8ZClzgYIkPClKdfhq/6AAz/WwO1amf+X
         wZIB3NvZx0ZAa2STG/RexKhs1afisybwjEeCS9lyTx9w0GPtmhwQxOArR6m+BHUwSube
         cDqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399605; x=1797004405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OAu/MSmf3rrzBkpfePOqXGHA/qBnhKgILmOD+VOgDQ=;
        b=C8LJTWcyXoWVZyrABdvZqQqNE4unyxCwLeL4dfPc1HvsvHybGsuZ6dumBO6diHtxai
         u7XWKW5nbrh5FBfUJQuTV2GtRe7kjiqv3U6cpS+qeZXWZYt6TlyB0uxhX2Rtq/AV2MLC
         3mhoQDNCH7+9+lTYqsxKn14bjJqqTcMn7FihAJj3qaddWo1+Ih9FITXoDLwR5b8ZmCSM
         wWT9I81bmXEE8Jrwbgsc/jX7SblZIwOZcXK14rZ5n1HeGWlu8eXutvIe6noErYBXkg42
         bA5/BUBU0DsvaB3L29IpBXTjW/4JuhX980gul7/m5W1N+8fptCTZ+AmX8TDTU8/QfBu1
         wiSQ==
X-Forwarded-Encrypted: i=1; AL+hErFnvYLuGTgia8eI6CWkYJe0IiOQlPRhrpDmDmhdiVrtKrYVh9kRjDRnD8OqVUqjMu/q1KrDMFZ5e51mA+p2@vger.kernel.org
X-Gm-Message-State: APuU4Z8pebvNe1Ei4DmJ6Aiktew4y0kgAnwd3c0PRxTmOtU7OQTJDiOv
	e13CZOvkLgL5rLNodc++gIXyw/VCdzpoWAbP9OmHOuom/VghegEq71L7dcye0zZAWxc=
X-Gm-Gg: AZFdTZdN/RgQMwKpmhuUFe3HGQtlgm7HNUKcq+M7xItc3oFlzKadkH+6TxGoJgLw/P/
	/4cWZqDjYIVY29Se4ldlXyhTYfEjbfDwzsEMUkdVXKvgyyfNLonEp69J/aAWqqzCkfRpOm06Omh
	H8wKbFOKggI6xTCRHF8ZC9Yy1rrujqI6axem5V4FvdMepaekaI+kVfG+A/QsjKMwBnDSTgYk4zc
	+rABiCyyaLiG/Pw2l1yJKSCbDf0xPEAqzfuz1SZneBh7h90+fVEkH0Vbb4JcYz5Nj/ktAW10edZ
	PtzoEpDr54h0eSybWzj0T3HFvkx9oK+jw51Va+k/N5cYTI6Q/81axuiz+oaK8wu1Ft2JjaRGfjo
	2z9VXEas/cJSnXEtRmG0GAY2YhkAJXSuV4Nt9yaDfOMy6zooVF+jr5jU6orReyTnCUI6xEjwVj9
	RSXH7fDcgfa+8sAkIJYgq+4dhfQYoxUFTitD/s1U3VVRQNgmhPRili1+VFmgDtyiIGaVe1X5pD5
	kqt1VrzdX5zNuWSsz+0g7SSrhyxACQAGDiBHsRo/G0B6LYgFgQ1zrh/cN/TZP2C0P/92yFb33Ok
	BmKRD+egZS3APPH8txcXdgw96A4I6Hobw/xxOYyEedBpnZmT0Q==
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr15055105e9.29.1796399604574;
        Fri, 04 Dec 2026 07:53:24 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:24 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:10 +0100
Subject: [PATCH v3 02/19] ASoC: qcom: lpass-platform: disable the RXTX & VA
 DMA interrupts on stop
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
Message-Id: <20261204-topic-sm8650-el2-v3-2-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2073;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=iI4tlw/6EvxIwv4dxBsE6gwsQjSRSkUUMu1NBQ06jLg=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHq7FecAkSjW0LBbz9lFTpOBTxxE4lwfmYFQDsK
 odavG8SJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6gAKCRB33NvayMhJ0XYZEA
 CL2vcgCbRS6GNuBMIl0ezZOo0nPx2Q+YnFGoyQj/fBFNBcx1BDgjDT0XEM97vMPRiZyGQX26H9r9Cx
 MqGDCpPwyssm6T3xqzBUNGSjLV4pL/M0V1hkfkzZrMNWlIbmG6l+FUEXE4uClzUt+rRgeVKgLThVKj
 3YtCLp4vmAZASBQI4j5DQXMxwpYBt5UhvjSA2mwdweJGyUab4foW7vjKh6/EEkneM6xDCLXsdY5OFp
 AtYI+32ZhJlFL3+xz0uMTjd8tmWjrmJS0BGAA2/rBQ+cxSqDc7GtgDKTfYWvffh49XArJmS2pS8Dfs
 9wzU/t2k0uBiWAuXOeRckAP4QPNX1h9uBsaf1g7Bx2xYtfnMnyUfCxLRM0jOE2Z8qYKbiA/ZS1Cjn3
 clUtybzLacmAE/E/pPq/ZnhMzC/6Tz3KXrKf+tE6NAclHxl/yYH2Sfyr/mM9ZYEnhWTSMdUHb4mhkf
 A8UNEFR8uoNnjsuALz3rxwCngnVITKI/WG8SzZNRv9ViGNUdOO6rYGSwvPpLYrDpntqkOEmnNvXVAe
 HDYlMFGZrcgKc1KFim3Ce/z5xPOB31Gk3PT9+fHGiTab6c6Efs1EAAijJbZoklUnMj5AQdDLQ5dCXq
 poKySwEuGQTajT4ybUKXenIPhkq/o6hLhnFgn73ZUfkjbiRou+pNZtzt3I0A==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

On SNDRV_PCM_TRIGGER_STOP, SUSPEND and PAUSE_PUSH, the RXTX and VA codec
DMA cases set val_irqen to LPAIF_IRQ_ALL(ch), so the channel interrupts
are kept enabled instead of being disabled like for the MI2S and HDMI
DMAs. Once the stream is closed the substream is cleared, and the
interrupt handlers ignore the pending interrupts of the channel
without clearing them.

Disable the channel interrupts on stop, and drop the irq clear
register setup which is unused on stop.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-213518@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index 594cdd21c3d3..7dfcae4e6fda 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -814,12 +814,9 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 				return ret;
 			}
 
-			reg_irqclr = LPAIF_RXTX_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
-			val_irqclr = LPAIF_IRQ_ALL(ch);
-
 			reg_irqen = LPAIF_RXTX_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
-			val_irqen = LPAIF_IRQ_ALL(ch);
+			val_irqen = 0;
 			break;
 		case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX8:
 			ret = regmap_fields_write(dmactl->dyncclk, id, LPAIF_DMACTL_DYNCLK_OFF);
@@ -829,12 +826,9 @@ static int lpass_platform_pcmops_trigger(struct snd_soc_component *component,
 				return ret;
 			}
 
-			reg_irqclr = LPAIF_VA_IRQCLEAR_REG(v, LPAIF_IRQ_PORT_HOST);
-			val_irqclr = LPAIF_IRQ_ALL(ch);
-
 			reg_irqen = LPAIF_VA_IRQEN_REG(v, LPAIF_IRQ_PORT_HOST);
 			val_mask = LPAIF_IRQ_ALL(ch);
-			val_irqen = LPAIF_IRQ_ALL(ch);
+			val_irqen = 0;
 			break;
 		default:
 			dev_err(soc_runtime->dev, "%s: invalid %d interface\n", __func__, dai_id);

-- 
2.34.1

