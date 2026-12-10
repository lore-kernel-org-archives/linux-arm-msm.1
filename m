Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913580;
	b=NZi8WQBTGHudMqQDkGF4jWoN+K/aXijGjHFqwdi23wlXZdEzLMGR3gNWL50uUGv8t43s
	 rAdw7zAQp8J5da+aiK1KCEJOFtrpfcKVzKMf511ZPBZuukAWt8BrN5PDWq1yRenQou0Kp
	 nfLEbt37P2B7XAm5UjReiF8svAhXxEnGtq6waD0piT2Z1dKaIGqlldLbMq8vAQyd7b2RD
	 lc+Efs4BhbGu8kNOP2Jn2ZjzQTfa2GR5nmKVUjq2VT4va5KTEmzVHoptp+E5ClXQQxA5E
	 P+1tI69bl2Dx86nLvipP8WWk3V7Cu0ovQlL7nlLyeKiiF20kEL1eUXVpYRVgljFagjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
	b=P0iQWZmtUlAS6bZlq3Fo0wDAu/LnznRS9w7g4hFtVIA0YBi5c8XsRBloLSbVDTUcAc4+
	 3bAOT4WEIejaHXyAh1tXR4vn7ubiBezGEQWTxD7YrocmsuTA2nzEUM3FmV/HZr6mixctb
	 4xIR8aEWQypZEIPxR34kI9p5A0zxDTEllhLwjP10XD1OBPaG2eTn9KiiWjM3EoUpNi+I/
	 q9SqZHj9Uj2Qqsc21URE2CkyxF0GmOUIf4HADyt1nT3p/eUeqd2gbd0z+c2HTGQNjaAP7
	 /E5vTAEf/KV3TWXz37F2iyUZZHH5/lgsJkT8CBG0T7fp/Vwv3+piDnL+ShmOJ41V/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03645606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03645606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so534811f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913578; x=1797518378; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=JZUH4fevxqmtlDwa8KsdxBgYcfF0X6ggd70u9db29MOLOjj7yyXZ4iJqeNVbLBmGRH
         aSKagBhoegDH4f2/Xomjxoi0GTydR1AB6+Y8nhAJefl/NdmF2TwAMCvnPZ5o8ZUlcm8M
         XYmIrxWP8/vyhj0Spmms4JdyOHnX7hSDFUsDv7zvchhd3SsaJ0i3XjjMK5v0lzNXdfiR
         KEhQRAucN2qYCNmYS9q04Uy7KAaGQcp1tTiAvEeoiFlEGCO/05rapIrYH+/+0YunjVIm
         RogjYjbWlihjKL1ylqBUnRt9dp70G0pgoI5Rg0Cj9X/rhqFAhTBHqm2C8nPc4k+qVppT
         jNVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913578; x=1797518378;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=HVCbMmI7bHwITz8GaZM1zNRf3+HCAuP+He3kWrSKBc+uEPqL7P3L9YlE+CQvsU0kND
         a9fGb5kjmlEluo6rxFP2Z/6w7+1857bM0ttgc7Te1PMXtWWpzHOfZ0VfdaCLz2GMBaf+
         ewPh360E1dTceLzi/zICe5NfSRLsCo7TfB/1ZsaJvLtT+XqVqq0dCxk37ZGcr9au6/5+
         io0m2qA1bVmWYbdkdg1A7pUbmcg2QDLS0cZQscLUdOhr63HQGqizJf1/hVZHABtCpK7q
         wZY2ZUlGdtASOp2VsIdNqi8kGJb2fe/imk27oeP6KZ/Z+7rdkbheodm6zdOAPOMFxpis
         p7Mw==
X-Forwarded-Encrypted: i=1; AL+hErHZtpxp4PQ31aKy8XkgPx7f19F34PFCkG8K6uJ+i5664JrqDl8oTbRuT/g2d6ShUvk+9px+0nz944mEnVsJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE1RhKhPlDL7lWgqLQP6Phef+H3OtzgemasmuCipsW7e94RsOK3
	/sp7sedvNyt0U21ZLfe1Abs3EIg37ue4pqeduZSLQv2ZscoqN2IRcXdYgU50Q5M2c5A=
X-Gm-Gg: AZFdTZdLRxX8Xci23afTGIGof0Z8ZuYzYqRXGsyR9t+wm5BoU8XZJue32qjzZALV7SE
	BUK8cA+uWaW3yOaKH7uyrrWaTY2V91aIs3uaOcHoX6wiR0RsGGOM4bjl5psqEiCo8xA8ux957gh
	HJAl9sxSnNSsd7P++AHQx3iaGVJiTmE3iQuo/lVAwCK2ngjlER+u6ewtnHuhyGLzHErW8r2rVth
	H0WU0/A8t6AW19DswDpViEU/YWLiyAjIGmh1HPx/qC+i31mMlfoVmCVnGSEEhRuTdU7RvJul+SZ
	/2T6sLBmhU9Yqi4nJA42CGxaUr2x4izJ/bcY/ZOVJ5xr9R1elWPhzUVEP9vtAINDgtYf6jdFAhv
	3d1wzHtnRmcMUoZZDX+5UWsf4tZQfD03GR2EXondYWZmOEhsn12MNqHzCGrqcBf7fuuuHPTXwIB
	dCVVk3SBPn0CtcOlPYjIJx1DeMuLP++/K7Nwr9DYbCAtHdFg6tOOtfZmDca5T+E4BoXXCzJPFIA
	F9qQ5Zm35rG2hOxIpua/eqdVu5DuL5lSnCjq5vhXO5kxAUCAddhcGCuQ/aE5sEsg8UR4W3/qMwq
	wK3SD0TEEr4WQuk+chnLtIxI8NUyPXDzGoHOz5l0HG3WpZVURQ==
X-Received: by 2002:a05:6000:183:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4e04879771amr8828798f8f.52.1796913578120;
        Thu, 10 Dec 2026 06:39:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:26 +0100
Subject: [PATCH 03/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on lpass-cpu links exit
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-3-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1646;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=FSbpKplVdwYHCvkSmt7P3VJJGnR+YiA/UHoL5WKcOLs=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmhOVqw1p/kM/zpT9fJgJ0mmsFriAug1oDO0gzW
 /pKlTe+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oQAKCRB33NvayMhJ0VRWEA
 CfEqFXjju7FvsH8PTU74oBGGiuCIp+lamBOh9GuCVxJmAy3rll2OglTEOuF+O8zGHay4RJOLhbCt8w
 jWUiYMTpfkquFiJpiX9dYwBWa9uWbECsCwwyzMQMa6EMW8uCOapOBitiZM7qRLpiBxANQLihiSCB5n
 0Wth7PTv28LFEFxbI526XMPIIGqsw6fJ3yQ7KXU9xDJpuNCKxTLCzMT3kjiTHgAAMkWO4be7ytb/B/
 qfeSxXLBbtB5RRHOdK1NA+eKqH8kGb4hvGGaD+L8xTHwelwPEpsx9Lrr9AXUslLQ4Sv8KJbqrbSh6X
 VbL+g8/zVHqBVgEFSOw13YTSWAO2MhWFTTLAtoK0K3rv+Mule1a5jRkn5yYUn6tDjaw5YKJ15X+cvP
 iYBrel/yIxwIUD8srD4sExlVas2Rc+LCjmOOJ1bjKWV6wEzA25+mSmp63qDCAYRfSX4xHAGAxLyvio
 SJ3zd2UqL2S28CAvqEyiCrkP/kMiQ1jLAzWPQ/ZVn24JIyG7V6liI1rr2YEd+5hHXqWC1D7NiD2a+x
 AA9KgzMnr1CTPB36SDEkxWROkc/hNFmMlbvJN4XA1bNQW7o2179FbUii3z3ryuYzlJL8RMPfVFBSn3
 wlVaQs0AJIKJBl4zBYy1aAldfJBxc6SprzLVLYT7femF95KGYPlV+BlxTFhA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu links setup the WCD headset jack on init but have no exit
callback, so jack_setup is never reset and on a card rebind the freed
jack is attached again to the WCD codec.

Add an exit callback to the lpass-cpu links to detach the jack and reset
jack_setup, like for the DSP links.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/sc8280xp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..ac3a807562c7 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -638,6 +638,14 @@ static int sc8280xp_lpass_snd_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static void sc8280xp_lpass_snd_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+
+	if (data->priv->wcd_jack)
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+}
+
 static const struct snd_soc_ops sc8280xp_lpass_ops = {
 	.startup = qcom_snd_sdw_startup,
 	.shutdown = qcom_snd_sdw_shutdown,
@@ -670,6 +678,7 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 		} else if (!link->dynamic) {
 			/* DSP Bypass link, neither a DPCM frontend nor a backend */
 			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
 			link->ops = &sc8280xp_lpass_ops;
 		}
 	}

-- 
2.34.1

