Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499312;
	b=1WqsYqfFwbzCGzJ6fpk6NtUNLI/R8AOXZ3tVAavIQevvIVxSMrSlNavP52+bSh5ZVPNx
	 x/7YmoeMpI1t/kXZT9vvyTmznzZesZ88TFybzJX59LKaUK+djb4FkjfaExSqtfcu3oAgc
	 QHKNjR5LuhiiQPr7OaYuOuZsijr+xY2swWvkxhJn27MG2+r3BhNcMO5sc8sFaPb7Tygvy
	 Q7JZt0vq0JYhY4lfFuTlFdimGJF89UeEgaMlt2J85wLc1EReJfY9HHHjnVkaRsMOR5Drs
	 rC8IOyxS5V4m2AM+apGuAze3QmL0EEJ+sSt3CIfT+oAxFYTig7HnhnfI95qWkwZgO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
	b=jzlQ3QVb8lM4qL9VHD3arZppy1SB0s4at34xfZTVZmGWlXu6KDLGvyRLi5BQ05Wbffni
	 Qm6JgE2iitXoBou50V5CAcN/pzecl8ch2VShxtDwON9fJLdjr3EsiH422fq8ZbKxi+zwd
	 KbJ592mXdO6GCMjKy2+V/GktUj/UpuZ0DcUQPIlGTMBcSEDK+K5Mzjq0HTAcUSkEVRHi3
	 Pn+5k1fKUss+91I7NLNE7pkcIsolsaQzEZ6XjbFj7nyQD/7IzRztncDKTPJ3jyllMQXn2
	 sGDYct2hkTvoJz2vX4PhDRfPlwFYuud8nHP3LSFFzRcckZaxvvZpnby/pxNKrsA/sNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995F5606A681
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995F5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so230933f8f.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499310; x=1798104110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=dg5JSqfgu+mvZrcuBV3q+gw6nhKzbdgnksohkltPJWoC6nOK6hDTkBcZ36zXCqH7tq
         1dtcKgzyTRmM8MojecClcsa4wbZJFN+GXmM2dQShyVKpaaVbbOs99jPkGlMLqms7/E+J
         +glGSQOhDqa/VXiSMbxn38PBBrf/C3sL8nLXFSgIKCrfdz+09Om7JsFZR8xcXy76aNZW
         mJoPSKnS7gaWi1QHFz+9mz9iWsqXhyDxNQufYLtGPyXYMNCDl+wuptmSft2Rd8io4meU
         LC2h30FeM94tTtkAP5rJJytd24RhjcRU/fxN4s+NyNIAg8RhQf7MuMC8iCQKVsNkxu52
         P2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499310; x=1798104110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=EaiALBFhDEu/v30U1u2gWEldC/FZ/ZbljnDv+OMw8i9477igjBBViKCa1DpxT3wpiy
         klCMKjef32Uzhj27mWu4cMJpmP5ZkO9Dz33PXUv/A6jeYBV8F7YfeZMHn0M+BAV4vlJ9
         ekL8VpxFYNyTRS5TZ44R3jMH9itzJe8xfX5x9/Vcplzvi849gDJApQd37qSTofed21zr
         FE25uN/Dl2NRgumLUowBnfh9q0yALz0bfQBWGqNWbXjmUq0aswSL0kk7k6rDw7k7KqQF
         SqKxKr7jw5mvD7AMBeFSjzkct9nQ+vI7pezWYBSsc06aO+p9qrhPP6cqGjPvrW3KRBZT
         91Eg==
X-Forwarded-Encrypted: i=1; AL+hErFjA5t9oUKuHV4We/CDo6zkMxc2SfD5ql7ykWLPWTxhmp1LS8YUFAEEV7LHMPowNuXUjQxm0R17DylnAAjk@vger.kernel.org
X-Gm-Message-State: AB4q+uF5r83WqOyXrOaHRvV6o2e9IM/+KWl5ggFb/gP0Kmz64vqiiIvL
	KRfGpf+qXSb0ceAAQYZVQLL/YSWAuyVSNvHGBnMs7jSJrtaFWKaL+inWFObmSe37yx4=
X-Gm-Gg: AZFdTZeY7dldjUQB9H/iEfSA7vSzUuPLXk2/iAxoXEyoo0mH/XAIQumhykbaars2jsw
	PKnTtlOdZzHR10YVr/juXLhv+9zWhvEyRnZK4e3fbHXsc1yd03m6rkldI05CG2HTs4f3WcXuQB3
	KFWmnEmJdfvhJY97iE/FzLdcTywCVx8KK2B05EIPa22LwbJ5VAErhrhYmomoz24pjNcn+4hMsLR
	soKryM5WW847HScXYryNm+mNDSFJtXhP+WfU38EJUmKxyiyw25tuRf3V3Jc10hA9idrsV9+PCPL
	h593HcwwmFZOz2keL6qsfJsYrEFGOs2LXwy4IXTtMtHsOkmNl9O47H91Y/PO0K/rl9j79DrjDEI
	Ed5ZQuk7GZ2TE/kO+4e7m+jTl74sVyks2snFHizdnGQbobF5mDA1ZcjyQT6Ry4+gf73L+Y6TZyj
	7Lj9wPvZ+x3/dkYe56BlM3+Hh6/NvlBz2Kb2+q/foIPzrD60qLL6wKldPxUiiFAensfYP01q0zk
	6fPO1+ynEtmlkWiBn9HwfdWzVYn69QBh6ZGgjwHeWDym+Z4cQqSnOvBX7yePt71kpx0+zFg2m8j
	TkHmK3JTZvie+m0Cgi6hlUH0Ok0F2ABxuqFkHa9vxRsrQR/cw/9DFDOHZU2cwunwtR8y/22mYut
	Dr88T7bYvKsl5H4xD
X-Received: by 2002:a05:6000:420d:b0:4a9:dcdb:2e23 with SMTP id ffacd0b85a97d-4ec1edd0482mr2389859f8f.56.1797499309640;
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:39 +0100
Subject: [PATCH v2 15/15] ASoC: qcom: lpass-cpu: register the platform
 before the cpu dais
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-15-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=XMi3cDgeT65dkZRUAP9ao8ctC+WiCpfm1bKEBEKcjLQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6meyrBXdJSzJ/2YIRwJFdqUFXk5FYqkYWOPMSzY
 n6aPFR+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpngAKCRB33NvayMhJ0aFCD/
 0ZCImbwb5B9RltyMyxD5S9nAIbjqq5d1Jg1W7qYpMOeUJYvwlvXyizeB1p9d6HtE518fP5MUyODwtF
 VMt2fISDAO/z5/UrnsVbaRQNeDB9Vzc4GrZAemml0VVoQt3WYdqM/PS1M4hpoe7LFumSPk4nedlTax
 WcFDC6dWUI0KoNBOwkA/ohjS6twcIgFP2BD84hBcjbnx/6/g7Qo7FhGv4UaHxFHb30OqamWkNx/Rag
 MtH+oJ+lXeFilPn0Lev6yQ4sv4mZ4K3shwt9IJKSbbWzrirAfdlyHwoa3LQvOBNKu25YBeIt1AWKnj
 1Jd9lEglGJMhwcY8sBZeEHPsaRSCWDspsL1Oe8ffTOqQX5AAC3Qm4DDTv+FNlcOQ2mGLwfBMHWzhwY
 yUSEXfw593+V7Hl//WSpBS/7lHafRrenW627aHmcWs8lZNhTXYUJ9Xz5tEG49UIXdFiRBvAW57uFPp
 4Onr3XZtE2HSgyUeFYEG5iu2AMyvwsk1+74p1vBLIjG9XaofMY40U9NciVjJxAucgUYHZqwJmpqIwM
 edU6WNlXlYeg3B+LBp1kJM+t1o+FlCRrT/92OCp5EoVQfboQzDa9xivneGtEqADDLed5hzcFcSwVIP
 cS/0mIpnbcHLiUAx43R9dfmELMoYd9ZXxifzua0Knp8DL5tCo361oFR5tjTg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPM buffers offsets used by the cpu dais ops to select the codec_mem
clock are allocated in asoc_qcom_lpass_platform_register(), but the cpu
dais component is registered before, so a card can bind and call the cpu
dais ops before the offsets are allocated.

Register the platform component first so the offsets are always valid
when the cpu dais become available.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 6d3e26b09dd4..0284f22f62f9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1529,6 +1529,13 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			return ret;
 		}
 	}
+
+	ret = asoc_qcom_lpass_platform_register(pdev);
+	if (ret) {
+		dev_err(dev, "error registering platform driver: %d\n", ret);
+		goto err;
+	}
+
 	ret = devm_snd_soc_register_component(dev,
 					      &lpass_cpu_comp_driver,
 					      variant->dai_driver,
@@ -1538,12 +1545,6 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	ret = asoc_qcom_lpass_platform_register(pdev);
-	if (ret) {
-		dev_err(dev, "error registering platform driver: %d\n", ret);
-		goto err;
-	}
-
 err:
 	return ret;
 }

-- 
2.34.1

