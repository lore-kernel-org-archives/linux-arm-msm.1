Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499300;
	b=bFzHf/X8PSuj8dLvOVZTO4YmrdB7yBlP0uemZPa2Kg+Qf0DJfgPXOdKpfsvBxP/8i2+K
	 YYicysvgmZ0Rl1VxaujN1kutLlqGmvYyBcEPGRzvL6mUCsbpfnPhcgL5OtL1pLCV//0c1
	 pmSdAOf9dJv0L9UB5W2q1et9GihzVuylIe2azBwRmU6ywnt83eoh+p8zPmEXURYvvBDZb
	 oMzNbGeR0AqXMLJSS9HoL39iOgdhSXFQ2pt6ByxwJrn+SKGprnTQvd8ZaiDwxZSYOWNmE
	 q9cbeVNkCHwvepKpNK+ggZCloKr5MYHuK8To3aTNOH6mk/kn5bnUU6ChB5WQx4IiFTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
	b=QVw/6AmmaH/nWM3zE2w7EbZIAYKa8nokqPkClJIZrmS+GYs37eQRvkXnx6WLOSGk8oe/
	 mWF0SDcbkjXZKzQxrGHTmh2p+gcV9F1iaaWZuKTnVscqtI1SZcXZl7Uj9xU8pS/pcoWkC
	 0GSrEx+o6qg8pBLZJjvSEkxLA7hqb6zpiGkQ6fueRykVEiplTqWMnI7Yt8lmT1bZOvCAn
	 yYzt1tT6aosYnkSz+UGrj69EQXAcxng79n3YNw2rjELpqE7BoVP+mQbd6G8R5/knqOjHA
	 sARYBwAwQ1Hwbrmk4i9a1WvQ/9I7fVhsxz/W+wV554W9wABNZhMlc0f57R66hLIQ86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wk7XQKVd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92C3606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92C3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wk7XQKVd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec72108a00so151961f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499298; x=1798104098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
        b=Wk7XQKVddypSZuxkEzptKmHAmVXakfhJwAQ9hybGf097m4KlQwXsxcXVYrkeLLT5ZL
         Y98bIHgvqyxDG/QE7th+mSdKt/jYWLqRl/AophokpaY+BoM6D1HKPy3FC/S3IITqdihe
         pzzHT7u+j2JiBlH+rXGwm1gYA/coEWg4XWUyCOsW9v2f+bewrgzhwMvggzty7wmEQT1e
         /pfeodc6AtFcW+hqqtkhSqxms6A/QYqI8WoLmZWY6KpnkwdmbbQ7ilYTKgfRYvnbVcF9
         oFLh1Mn0RYMdaQphB1Mx1la+v2iECbqLymHOXLnAySygFomWtoTW9m6DZoFoucLpNlxy
         9zog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499298; x=1798104098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
        b=Wf+BbjYTX9FLszCH07Km19TnLGkx+XCwChj/hV0htXxmHkrR7kjGGbXfLnCb16fkDe
         kX+GouXLacz9R5Hokb2wTg5sbHE3vEEpIXfN7NUPSWMothsUQA96AVkhQRXco2eU26KK
         Jpb/emytdK2IEn6LEjMv1W71RP7tl7keunxhlt3EVn4aV3lvJotQbFraag6LdBiN4uxy
         0BW0mLLtBLDM4pSsDX7/uKC9r3gvSQhfF3uZIKFrDhsUA51l4QBlBQXs7mAgaWTXuiHH
         0a+jvZFUlvqWkSYaGYYKwY4KFgnIZnq4F/kFJwRdqJ8f8OEJOSYm5re8Ot593fLsNPCV
         6ZaQ==
X-Forwarded-Encrypted: i=1; AL+hErEMEMfVm6XyfHgUnXNmUqrdQZR+IWodGIvyPU6bZq1VkC1t/LxMI9P3/gV2h1usAjWH9ft9Z7VQ6P5S1KOD@vger.kernel.org
X-Gm-Message-State: AB4q+uGMyV6HntSl8lkQlSv82IQvuB3HXzzzoKbrlcTOG7XPQewMxNv/
	If1KZ1HFFvoNUTquGxm5CZAgGTZpkzbEIowC2HF/D5KV9h83XQYjrUnG7Evvxq/iZM0=
X-Gm-Gg: AZFdTZc2I9VwkSwrihjRfL0iHiMhjhj5DtgKHfA8pBjA70jbR5NrUwdIHjmVK8kz5+1
	jTCGxcB65fGK+kDP7Aqt9bwhSeThxaW0TfrQ6hIXq2HzdNP24BTvXiZG6SszK4IX+E9hjtT2Bmc
	x2voEWUX0G+d1ugtNnvEBtVDLvS4I6VRv6OtfwgwtG5EOoq8b9PdHsA70eSTIZB70tKGBTzc3yy
	dGbKX9JCfcHD6wk/eo3T3eAt52ABJPKgDGJAOEOMaqnLoD670woZJ0M3fb5tA+ovfXu8zq80mYO
	ZWgS5u+RBDWMTxJsYWjajJ9O0E7XipGK7aDg9q2Ekz1TlG5qEtihDMiF7M90S25yTlaDjqsTzYK
	kV/6uLBvr/X7++C+LxIOAoTj6Nb6P1e6yRRjn3zlHyDl6k7B1s9d9EFMxkYr3yz7vXWqH/gdnYt
	uWxAr/VSMcZ+EN/8H7WgVluyk9a1ZGKA6Q9aOBHpybeMrYLwzCnPuylsGOOQbLi0xD9Kz+fQ9Yt
	+ZyclA3ft/ymS0j4VJv43izqk3k5DHiLoS5okwz7yK/vM7K6xPN2zxKZjc3MPWvy4uTbvtQlHkh
	RkMi5IUNqnY5vrerl0+sY7EC4gBNuQbuSBpaXZwY+k95hsP6csW3nHPLy1bNfB96tivrwyRengO
	teRfxmG4uNGv1JJg6
X-Received: by 2002:a05:6000:2dc7:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4ec1d0dc838mr2207298f8f.28.1797499297522;
        Thu, 17 Dec 2026 01:21:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:26 +0100
Subject: [PATCH v2 02/15] ASoC: qcom: sc8280xp: cleanup the WCD headset
 jack on exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-2-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=tO5H5IJsWElsUsg5Rf37dp5rm4FlEPS4O03oBySZ8YA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mYhKhsW1p76NJVPTOkjgilnZbUaerQK6F9QnAY
 NuDiKaKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmAAKCRB33NvayMhJ0Tl+EA
 CQDNKaA28pPLPh/r9BeRavjzte0W+BXFR/t8jYagXRwYKE6bJ0DKPa6TulEvWIGOZJjXOVye2KF2Nt
 J46pdlbYYZi7KwDyVlU3Svc9+nDWZVqryNej0WuevOQKBpjaItZlYTJc5knwHJwy3MwnCKLyp/6zsz
 RTGO9XYZidnugx6P6c/b/QLUKJ6uCAjAzcSmsQzXIPIM4Gbf962rgzzaDAJgprS1T5CNVWq+pmI0IK
 FZ45mTLCrZTgBWbPs+fu/owwv/94xq45vlqB8o7H+WQ6hLyw3NZcxUCk2z3OUVxtcygiEgxtO6QYSq
 p/ns09GGOLDmf8HxKxvofQiCb8L8sbvBxYEjSR/c6B8/k3a+uPJguw2Gl3jA7WAtYgfzrOIQ0tZAEg
 lYueFxRDWCyUJRqk2tHzueA8EqQsa19pc/bMRN+nmR/uegozX27e45vEDFQGFFvWANIcJJIbP7qi5i
 EjwBcxolvjtAU3kRZ2riqNeeG/9GTQQi/8Hw/mkIhhKmm2IsemAQkSyerh/Dp3z24AelSS0YaUlh9s
 GMXrmbZh+xSBls/gwnkRbJwgc1tr4euNAX4FXhghkApsvy9jwLAk+gnCG0soo88AytJ+sjVnQOvxf4
 m1pqnfBWsMiZILkB1zmmPFYNwI3xaPb2fEIT5D83rBiTM4+bbwfV/LgU4gTQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The headset jack is freed with the card, but jack_setup is only reset
on exit for the links using the codec jack setup, so on a card rebind
qcom_snd_wcd_jack_setup() skips creating the jack again and attaches the
freed jack to the WCD codec.

Add qcom_snd_wcd_jack_cleanup() to detach the jack from the WCD codec
and reset jack_setup, and call it on exit for the links using the WCD
jack setup.

Fixes: 295aeea6646a ("ASoC: qcom: add machine driver for sc8280xp")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   |  9 +++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 15 ++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 80a115459f42..79f5f34e87e6 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -529,6 +529,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
 
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
+{
+	if (qcom_snd_is_wcd_jack_link(rtd))
+		qcom_snd_headset_jack_cleanup(rtd);
+
+	*jack_setup = false;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
+
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int dp_pcm_id)
 {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index dce66a9e5f70..6ce8aeeb9ab8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -29,6 +29,7 @@ int qcom_snd_headset_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_headset_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_soc_jack *jack, bool *jack_setup);
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 int qcom_snd_chmap_to_q6(unsigned int pos);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..e6c95ff3e829 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -567,9 +567,22 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	const struct sc8280xp_dai_data *dai_data;
 
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
-	if (dai_data && dai_data->jack_setup == SC8280XP_JACK_SETUP_CODEC) {
+	if (!dai_data) {
+		if (data->priv->wcd_jack)
+			qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		return;
+	}
+
+	switch (dai_data->jack_setup) {
+	case SC8280XP_JACK_SETUP_CODEC:
 		qcom_snd_headset_jack_cleanup(rtd);
 		data->jack_setup = false;
+		break;
+	case SC8280XP_JACK_SETUP_WCD:
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		break;
+	default:
+		break;
 	}
 }
 

-- 
2.34.1

