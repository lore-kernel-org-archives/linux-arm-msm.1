Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499301;
	b=jhxkWLHx8aH4IWq6woqqk1QsS1At7FWG1rY8LkDV+bdtRU00r4pw/u2KBoHnwu4eim6d
	 CpRrG4EtiiRQ7hhrjufld73qoIGGmPt+7RLERmUAUb7u5Zsxi+guDjQ+F7U0Ncvem1MiN
	 /hM2oJciwt65+kfrpfrRLduy/v+Shw/FmDwLeaClkharxQhUpr6Bz0tJkoMJpbua3cfhA
	 cQG0LtEFUOz4HizCG5pS1YMnlIVIZCrfe+XBu0gdeU6XZzm+nycDnkCqxzJwTFWSu6Vcv
	 4dc55uNd6TLVJnDq4+cESKu2pZuTqCVyybOXF1Ap0fdU8OlRlUCzAfF0jjWDPn0RD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2NK61uiwAHnDI6s4ioIvhd+gHf6TyMk91WjejYNSPGs=;
	b=IcShWz36m474HwoCCN4R1vlxuefhAQGJqkM4aOIurxUj0Mq24gWpKUM5K5Ks85QU3fQy
	 H8vuQ+aRnr1s+QCGeWWVPjJj1KUKBHU+N1kZSvTnZqSpZyWJ5LDvhV0udTCT+Hc0iAJsv
	 NsGxb/VrrgNSSjlvsJqgSaLS5xFJTOruyPh9VOx9zTPiS4DX+21X5qTKqvl890icAQ9za
	 PmPCpuGeQpA3qB0tYnZxkHOBawPqFfjD6crdRrlpIxoRSwfl6R5AlruwAbOnumpNmEt2U
	 w92AGoPrOpb4TDwVDfYHRIbv2LenEfLu60iNGoIiM+LlI5OPPyJS5HmXC4h/I0hLzRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YeLUgIaa;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511B2606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YeLUgIaa
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so367514f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499300; x=1798104100; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NK61uiwAHnDI6s4ioIvhd+gHf6TyMk91WjejYNSPGs=;
        b=YeLUgIaaa51thXhL697SqJWOk7OBTN07VuuVj7qW/tVfTYS4vPaplbgROE6F3Hfccf
         6pS/Mwr45Yh5BSGDtR0PFVKTXmLfB1Gzdl/ydyCZvmq6VTLHkWkIp0ZhuUs7Dldn2eGl
         e7if01wksQaOMHJj17RwZsHQM6I7Annk/rTwu8EAgLbT2p7tbtL1cnXBl7Q3g2sFtMK9
         EShPqrEl1P4U+moVbM6Ci8Q3vig9MDAcqapQ6zrK8HV34YPFyR4ptpuplZwkeRSlEUC4
         lil8BlsIozluhMh4Sg59eKEQzOrD8YLNRqgjAGyPrmZjbJmi/W/uCAtsvGvM1+W3PwqW
         GX6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499300; x=1798104100;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NK61uiwAHnDI6s4ioIvhd+gHf6TyMk91WjejYNSPGs=;
        b=DwgTqPclcF/zSVBtL7l0k98blQqAtsjSNn7q3kEt9+5XYB76NjUvTktlKaGak3AeEL
         +qQI7lSED9l34d/A5sAPNWR9RxRr9SfNKtvW0ih9lTlyMpsMXW1DxHqKS+Il7BZVsMnc
         ZreArcWbveOjqLTTVu8fLBfp5zkhdLWwiMJQ+SvfbWBsNrwXHlCxXfB+PM0bJMStqy5y
         l5nStKEmhJhqhkwke7U/NdHvj719PvpkAU3m0mcT9z661H9l7yrMFWSzO0oQGh3hCBOI
         fr4I9USLEXFqSq4titNZQCdbXzJ3hZRjJJq6A0ulDv9/TX1KkbIgdMJg6SKjIbqhmNAf
         MNCw==
X-Forwarded-Encrypted: i=1; AL+hErFgSVYud81/koQ2rlhYzSpz07AVDFhx3wQKrDBCOq/zjN+PxLP3PmkL0OeuwGgFkP0CaWgL1TENT3C7wzXV@vger.kernel.org
X-Gm-Message-State: AB4q+uEGYARf/K62hrgHGs7yxIIRfgDDGAbGkWH5zsTmCkGT3ojh/Mjd
	LyV8d+4J9KnzJ6tS21xMsle6dBQKJujxM8iw6wgIkgDJ3rKKP/O0wDYc27aFWZ5XNYg=
X-Gm-Gg: AZFdTZe+2ejeFsexkU0w98PmDu3W0nknS1zn4hTuBM7IBRypANYpwe77KBbZUAk3+SQ
	lwsb1sf9TmX6Rqh9p4/DSl3hEhxhw7mOCRLU3+guOKODDBC24ufm0Rj/h3aunRsROXIh4nXiMs/
	TlN87xO012AC7NJFqW2/g+DiH/pGmCBwB4Mo7kPt30MHycbiy5kx88UihlRlQTqzid6+NTzTHFa
	2ai5pgXw5h0hvKvCDr1XufxG7hodq0SxUCz5yoB/Igyvf5kfspTHtCLj5Ssq0gvOGOGdjwHCIHT
	Rs9CIEenFW48LGVP/8sj0VnU6Ovh0BVoBdl9IH4axZ6SRa+wXlcntjKpNStX+O0BeDxmpXc0LUj
	qrGxotQlyqTdieLRvamUA7aotaHmTV3YMQuewrWpssoTaG8iFFtbJRhn492+0hIaaIZwOOhJhDC
	Rp+EGkUTgId6xUZWbfgkIJ6OvLw9Lu87N6DiJeEF5+F4sG75xsyf8GvFsdbM43bIOmmXHxD3o3j
	ACjAUkMk7mlKbe7hA89tcH0k6ofdk5KUFTYs+INWWAXuco0Ug83XUTTdt9qZ8F/xVfuSXLRsyiZ
	p9V49D1jtXjRc36l7QkXOYZDSVIC0qZ6rKsIrF4uUv6P0QmB3fJv1JFDSN6hzJ9Envz3D1Q=
X-Received: by 2002:a05:6000:2f8a:b0:4ea:2b86:78a with SMTP id ffacd0b85a97d-4ec209bcde1mr2774310f8f.56.1797499299499;
        Thu, 17 Dec 2026 01:21:39 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:39 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:28 +0100
Subject: [PATCH v2 04/15] ASoC: qcom: sc8280xp: cleanup the jacks on
 lpass-cpu links exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-4-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1961;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=6ecd+i/MlF2t884NbHmebqEmjqLFaomjpPd62VdIqc4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mZzbsJQbP8c8iirXhs/aGkUYX3Sjsdzu/U5Zq2
 KWF9KUSJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmQAKCRB33NvayMhJ0d9fEA
 CygMLycaDFNMowF0dJ3FhhIHSTuaT8EKD/nXinOXJvoZGg4yWv6xnM2rzIwgF562WP3Wbytt8Vbh4m
 c5zw7mzfV6UY6TQFT2eEz9w7LCgFEsxMOp3eAz6o4vOeMaybZUeYGCC0Z4iJqBnDlvnT2VzdkNv/Wd
 i6iJZFuFvifXxqEkFvjLuXnLri0VuM0SWdfHukWL1bMLWwSNwV3fK5CHUzwVcAb6nifNriTEdd4QT8
 0LfD2ro8E3Nxjlm8BEY4zehZbx+Fe28KCCGu7Ui3ihs5O5A0bZbwgknNSGLYVE9H+0mhmCzEsHb0T7
 G3/+WWeXpo5Q08Qi7ISlpwoS2fhtv3UTPKnE+vJZrOKyWBF7PaT0H9d2pAAEuUjCkTUmM8etWqeus9
 ONuG2gR5iQv85rDigGx9TFueqNJjbM1zm5eX5xZJKkjWR9oYBu+wdaiE7ZIGhRqXIA6eXMdeqSIuIF
 Qe7PfjTJm3cU0wlEyJBYWaBw0Yn+qrDjkIm99q1MN1B/dovuPCaz0n/c3NzMqH8kWavq1F30Je/UMn
 iugcqmZzfdi+5dIxd8BAS3WhkdPUrTyN/yDd78+pxs6JSL4FFEeVTxn4UP2Y9DuaeSnjS0Rb8992UE
 GVYVn0J+RjV3XPzoO3Qc2r0exxM5CM3vmKRIbvX+yU3Utv875Zjpo55Y3n1A==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu links setup the WCD headset jack or the DP jack on init
but have no exit callback, so jack_setup is never reset and on a card
rebind the freed jack is attached again to the WCD codec, and
hdmi-codec keeps a pointer to the freed DP jack which is used when it
reports a plug state change before the links init runs again.

Add an exit callback to the lpass-cpu links to detach the jacks and
reset jack_setup, like for the DSP links.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/sc8280xp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 1095312509f3..2fdde4d2da37 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -648,6 +648,20 @@ static int sc8280xp_lpass_snd_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static void sc8280xp_lpass_snd_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	if (cpu_dai->id == LPASS_DP_RX) {
+		qcom_snd_dp_jack_cleanup(rtd);
+		return;
+	}
+
+	if (data->priv->wcd_jack)
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+}
+
 static const struct snd_soc_ops sc8280xp_lpass_ops = {
 	.startup = qcom_snd_sdw_startup,
 	.shutdown = qcom_snd_sdw_shutdown,
@@ -680,6 +694,7 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 		} else if (!link->dynamic) {
 			/* DSP Bypass link, neither a DPCM frontend nor a backend */
 			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
 			link->ops = &sc8280xp_lpass_ops;
 		}
 	}

-- 
2.34.1

