Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499306;
	b=00sIl8k8oXxddXjUguFzH+gsVexOMmygLyd5DbqDgQatoy7eae+LzI0UHCSpLH86pJ9i
	 J9utuffGKmzLmbMW35KzQAF0DnN6v6NuV8MIIDMz+VFot31rBP6hHSSflbBNFC4E2E5Gx
	 dCrxm6BIMFgoScuOmTFYi4ULyd5uzOhmKLyAMg2Zz/xH9zREvTEd99H47yS4rKYJmbB8F
	 33jm6gAcSBRqaCAn5ORKLjusj0pDCv25keeGfTjBuo3/eBhYEnQJeQqOWIWTYZInjIlKc
	 7NvKvKXkiGzDGxfnOuSoXDlKLK+D0vvvzH94a7jxXgabwfGAzxMkxn2+VBOokAWjCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
	b=ejtnHvuVgIZCxgR94jSDbb1GpcK9RD8mUgXW7T/L7xElQMnmdt6lmYy7gqKDrBDclwHK
	 iTzF9S1DijpPMszfpwnXeaLib2jszynbtXz134u4qceEL/azPkCRIQ41YRO4BlWO++1Rs
	 gTj0Uys/7bOlSmg/jivh0FQCitqf3cTQUTJEt4YbCyNRgk8XWAtTHJrs2ZtvCOKL8zCiP
	 ui8c1hXjQ+6jx4kYfCiRjbxKgDdeug0DaUhqkhJ1iVjif41iGDCkss7GHhaSXdoW28tO7
	 Zh1EFEg3Ub0haFyEr5YGMbdR8GE/gVtmd+STczbI5BKAyQRq3GfIZOeVB47h4uUCC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AQ2wSGDV;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3D3606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3D3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AQ2wSGDV
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5336a723adso82248866b.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499304; x=1798104104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=AQ2wSGDVCWYN42/KFn0nrIicTgDkmAdltA4uikH5pLbncWT+DRh3Iq+du8bqM3QARd
         Q+wANpXgzJGf4Bs3kyXkFcJVFc8zm9g37xaSAJs8U7FNAZnHbfrkPoX/yr6UXpMdsC46
         UdqCh/kRVS/aoq/Tx81U2AtgsJS+3ydVjSB80EW0j6iiKMCHnLj7hK++FKs0ghpARgY0
         Te4cMY/yPTwNy+cAgpxI+guUwgRAAgr9zZABOCiFC46Bbmbb+FPI1xSB3lalAgGCnlXe
         a1VJRloLYuqaT4cleqHCC2e+8V+BfRYFhWrsG5JpD3VpBzpMkBbnMHSbk46U+y2AZkaw
         H1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499304; x=1798104104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JPWFrF1oSdbrPDulAiX7txv9RC31GTX3wpOxwAuon34=;
        b=rTBwhgmYumQ6iYXTgKxlBliIjhy7Ls5TWA0otvHhtlEkSmXsi9lTyBj1cMh30SjfS6
         v6TohP8UF+o5yVzFSHOu3ckcUtaE3XLJxfIiMZUVWz8iKymCqX//vSKWLreOoivhrpFh
         25w/DZv/o3/4vtWmDgo/A4cqoswFL4LAMOc9YDsKJbk/LJZrCAomH/QSq/jZKwm6hMf4
         IPIzBkVEuUZf+2/IFTWeM63ir0zd/wckOoXG8IEATaCgqbEgjN5NTgblrTXeBOePjAW7
         0a5owxN/hSbNW1fU/Ah5dZqRFfoeWwf6tEseUU8+6TLgAbfTQJ6ARACZmiaahwDPSwQs
         Oq7A==
X-Forwarded-Encrypted: i=1; AL+hErG7WFvLK4eq/TOj8Rcx80CeyhAYKEtjuEyGV9yKQ0ZkhVvQSWXb1b/tlwx9dcCDmmunbbR1C8UzAXVyYP2f@vger.kernel.org
X-Gm-Message-State: AB4q+uFLaeqxpPfyGgEzKqrxDUzO4Zui9SEEnA73fChwvMKMBoknfUkC
	0vEa6sS0imC0TzhU7m21BZdrqUn0DbRzwpc90YcqWswqz87cY+yOwFK39lk5qPJl5qA=
X-Gm-Gg: AZFdTZen90Gd6maEOEFH8SKdmNI6NvMcw+LQUid2rUjmyqLm8CsSXsJeOMn+2e5yzA1
	1PaZ29P8mp9rJVq4KW3LwwHfzxOdgkpovXCHX1YWOu82OXOAzc2gWMjRK3gv7YgiaoAypKCkP46
	4uKkIMESZDYGEzEi8nApz39E8ur4zt9+qTZchr7dvpgNRGgkCVNQEX8qy3gjQWHyea+mecDo/hV
	Cizcs7lAWInvAz8cl144BgsaxvtwDNwIiRZIZ4rzd0mkX+aaodclEDm3MLv8UMYJ0P5q3KfExjr
	+LSj9GeDOhkThLy0XeK7l1IevjNIpR9ITT6lkZKDi8nT1ZP9RCr0gYeqq4zSlc/AHEDiIHVMf2i
	SjWXepfuiIGedQdOXfiqUiaQ0DWt2khFtFT/DwBew8f2LkzslZ+kFr1Hvm09qQWT7WdvBO7xn69
	DT9jm46xfdABWd2wkJgSnzEi2e0GWWlFkrPIx7IQetzAYBs/S/3falWHkG9QJzGwSLk+jMn4XfL
	PrdxNTQ8PvcW021teod7SgIE3NGdRwHSIH9fx6huiU0CHnfxAKrRsLb9qv0fefOw6UfTJFulMP4
	GOruYYaVYlX3YOlhJkKuiFNHNCcDJrbmeQ7dXxAIm4iY+xnIv0ukoHlXBZAStuXYbgdPBZ8=
X-Received: by 2002:a17:906:7956:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c56a35a1a86mr86731366b.8.1797499303984;
        Thu, 17 Dec 2026 01:21:43 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:33 +0100
Subject: [PATCH v2 09/15] ASoC: qcom: lpass-cdc-dma: use the common
 codec_mem clock rate define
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-9-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1908;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=0Ni/Qm1sXbVSd7XVB70Tbc+VJcsw9ePU3jntOfHK4/w=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mbSs0kdpNZ13HuAlDYKiovH7LZApXX9wJ6Cg2c
 8RkqLOWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmwAKCRB33NvayMhJ0fGcD/
 9McMm/kCFIRctBoobdc3V6575ncLSqg0pta31PhuLA8iV3j+cP9iyHiWiCgpmKhyiiD398cIUqQa8X
 k6Ss9fLyu35KijWN3ukVdcz2NV/1X/FjLj943guPlq0eQyCTytAWiOUh8l61SEurbMMh7Hpmwfqsj0
 DrBUM3CIIjRpEGFgmdWKEGLpZmVGw86QoSrOROuc8GtwViszjtiaoazfsnFbjVF17aOf9qMECgGKTp
 95K6sx2LPUbH4WMeigy07rPhU78Qcueb0sjYRxZds/YbYDawDQAf1NzLLSjLvv7ibuZr+V2if5nUCA
 mcuM39mOwwrRHiYCZ/WkYJyDCBbsbyAQh5GYUHvVTL7IqdLXlx2a2ayw93lbq/h85uwTh84fhG0hhJ
 xoxDOM0rdX0DFKhtNp/syHhpQMAM4tsZTbRBHdDOANN7veqgIT/mA4XNfBkBOw3OZZP4hvIQJYipQk
 rZdStLgbuWQaxqZkBnjTMvnPXTRbmlaEkToyWaLJVjNSppkm8oHz9pShXUGBVA3SVfXw9yJ++3c+CD
 Ws/hqnVBcaZ+O821llOq3dCnHwLnLALOovO/78xV6Xoc2FgQ07GPxn6Q6iWe25fcRLz/EV1sA/Rkvi
 wP+DgbDmm29Ah0+1AgmGRAx1zFlhNo8gGmMAx/MQLg3fKWRA+kxmZ1Kf9kNw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

lpass.h now defines LPASS_CODEC_MEM_HZ_NORMAL with the same value as
the local CODEC_MEM_HZ_NORMAL define, use it instead.

Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 291c92936043..7cc7f210a45a 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -15,8 +15,6 @@
 #include "lpass-lpaif-reg.h"
 #include "lpass.h"
 
-#define CODEC_MEM_HZ_NORMAL 153600000
-
 enum codec_dma_interfaces {
 	LPASS_CDC_DMA_INTERFACE1 = 1,
 	LPASS_CDC_DMA_INTERFACE2,
@@ -206,17 +204,17 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_RX0 ... LPASS_CDC_DMA_RX9:
 	case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX8:
 		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->rxtx_lpm_offset);
-		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(mem_clk);
 		break;
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
-		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(drvdata->va_mem0, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
 	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
 	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
 		mem_clk = lpass_cdc_dma_mem_clk(drvdata, drvdata->wsa_lpm_offset);
-		clk_set_rate(mem_clk, CODEC_MEM_HZ_NORMAL);
+		clk_set_rate(mem_clk, LPASS_CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(mem_clk);
 		break;
 	default:

-- 
2.34.1

