Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936975;
	b=VmLYwoQG2e953IWfhWodT95YBgOkPcSPfAPy1LUq0zDyrN6qVIaV2bQcgTy6vnLnoHxy
	 Oo9ypSsGPQFrscdxfdRAmF6BsM5poGqElvBMuZ+MPJApeCZ9nx7dUe3JtlH/qEMHOUuqW
	 7ctu4mjBwtrHrG0NH51YrwPoOvSatJKQyLuGbdzaD++UdAStrr4644FmLyoo06K2uPomP
	 OcK8VcWMxcxuULNx0/LrgAH8FCZzo2ovf5In2ohBpkpgOnzQfB1Ruzp2pif+5C0bq5hAO
	 OuvnarjtoE23pG35/9bh+coybt/qytCC0XYvz73SaVjvmN5I1lZr4DyRzF1Mv9JRKlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
	b=vMFb/SxRh1PskmIGGxCUiYgbG3dLubXVs00rryGgVhwy868fUsR7851YalC6mS96Mi+x
	 ZKCHSRviyLCPuoE5dyquB67aFXB0hf6sY3yjIiEeIrHRESJQ9U06bLpRcL1Q6riFpX7IP
	 7QMhpxScUQWufPjUhLwj1svQeRkw18BpfRlgwFkF/YpU1fG6StQhLh58AGZCyAz9owRIU
	 tyEXPv6OAThN+VPG2iKYD9DORMXNjfZdGfLX2KdwyuTlhsAlF/UNVjcf43Gb0FDRsYU1/
	 JDgXiRok1QLC/HKf6KsS66xYilSWD3/hKXIbSINPMnqjwM+IsOVQYLfj2b5sdzZksXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k75BJqOd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E10606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E10606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k75BJqOd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so4791795e9.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 02:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797936973; x=1798541773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
        b=k75BJqOdiixiA2RfXQ5S/RBVokKLtTYbKOigO5Aue3/x/kZAqvxgHRce0KN7dYcTN/
         ROALBz5uvwljJTF/YcGSyj6U/fww1FBZd4l+lYapd5jz51KxzQSy1GgCkZ3TkrGnN7A2
         86wDLrKP550Q8DpTR1I3wfx5EBDAV5Un8yEL3F3cX/6PyXaKfzREqj/aW5GSDNVC/IPB
         U0BQm6ftBtEVdMwpnIDkutS1jmujzBFSIBG0+rLt/ZTkSAVCyCsiAyTo9WwA7Abyxjq3
         hm5bqRR6uNZkoir+sePckAAtd8uzjDbHrQbfVRRLVfKJYuHclxPavGM9hPUhmyN2Z4Qc
         brTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936973; x=1798541773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uaetFsAeX0McyQSsSI65VbnNjbQxKAH8HPYm5y9//Ho=;
        b=jifiisoA+7AB+P+4IfK3luGQ/eD279NZjydVOomSoCRAWzlc/CeTArkH+LAuUApDlD
         bbTRpbuNyOo5aLgbjUxVPPRLPdXM958UY5LSMxrVTtv/ho9C8VQK67J+MQe6smYctlUE
         pdejn6FcHyQByxqjF6IPf1RACbNUsWnS66Nn880ktzTF5hXrMO1p7/8Q1sDrhSXa6h5A
         A/GZXQJISImbb9hMwH1+reXZjQDu/iee6CF25sYWIsYxOl+uc36FPs888Ro8v17ljpcz
         H/Kwwi2h+5XfcjVSgoWDuEDdUMN22/JFVIrlbLTQNqREg7XWEk0eU8ldR5rNM+UV2Yl/
         6Bjg==
X-Forwarded-Encrypted: i=1; AL+hErFm5oHgg/s4Dr1dlLXfinhPEg5w/HnZ704ejzjWvhMStjdqO8ebmE7vrMfJtpgn+meTeAsA26iJ5U2aKbxk@vger.kernel.org
X-Gm-Message-State: AB4q+uEccs8TRcFoAdc7BDfuvU/e5/+ugcEsDqzhEN4c890Lo468OgIK
	B94OKf1f7+/cyqnHuqq7nDFr6Dk5krYqILErM/4EK/C4tiKQA+i/KitOiVHA3fxS5xM=
X-Gm-Gg: AZFdTZd6lxO4wpicvPte/p8uqyzIL8fdvrQNQSpv+faxPAnWwhrOW624kyQQZIAgjjI
	U993bz5CppcWg72rKXBOntbRFy/LbDHKSkcpvd4Ap99cfa2UbcpaS4K2tboWsN53hoZ0rJtCORB
	iIEbZ++4dp7zf7ve8nfTrwNRvo+TVMMqg9fuvlQAm90JX1GWVoOgiRUAZaM0zYw/1N8eLAHmf0x
	m72FGkCXnH1mcoEiFYnH/2/YmXtKk/cqlap1wAkf6nZXKBedS2PjIChIfNZn/plXD9/MN4nL9mD
	jnpaopNvoSOwzAPuu2nEMQtn8QljpTHb2Kg9wGeu49x4CZkW74jm7Fod0BuHbd4Yzhs6bLiqmPM
	l0Y8BPoLa//tjmqBNHw67osPeuQz9WaQuqOr2BitnLmnjn9u7gQKkUedtU0Tl+4FLPmCuuI4yhN
	7w1Vl7xrWjtPRD05vxzrX7X17f/4WZ63LoM8N9hzy69ll8M22xqPrVany58KFhwYY7rtq0p7Lhn
	oTeX67pcwkkD4MTDCJ+g2KgjXAHtEcf5lmYdTamsMBatB8MFhtLZVbl/QoBuTkDta/amaE/lLeX
	Qn3j/FQFN5eGQN+hB843gGLNf5aLYFjsdzluyQMMIG/KGLqmuJcP3wsdAkuA5+8=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr22871835e9.22.1797936972638;
        Tue, 22 Dec 2026 02:56:12 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:7bb2:6938:7027:52f1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm41335235e9.2.2026.12.22.02.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:56:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Tue, 22 Dec 2026 11:55:59 +0100
Subject: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync
 and data-delay to DSP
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
Message-Id: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxA0atUnrFEDPLAVRCD0zhgBKXEAVFVv
 XsDjG/4fwbXYupw6GYo+ja3x9AQNh30FxnOipaagbbEgYjwmXxkrOmOSapg0ptMKDnHsIvKzHt
 o6Vg02+e3PZ7+9le8al+/L1iWFUV54+l4AAAA
X-Change-ID: 20261222-qdsp6-tdm-data-delay-affb13be6664
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Richard Acayan <mailingradian@gmail.com>
X-Mailer: b4 0.15.2

The q6afe-dai driver parses the "qcom,tdm-data-out", "qcom,tdm-invert-sync"
and "qcom,tdm-data-delay" DT properties for TDM DAIs, but the values are
never passed to the DSP. The AFE struct (q6afe_tdm_cfg) has no fields for
them and q6afe_tdm_port_prepare() never sets the fields in the DSP struct
(afe_param_id_tdm_cfg). The port structure is zero-allocated, so the DSP
always gets 0 for all three.

For example, "qcom,tdm-data-delay = <1>" is needed for the DSP_A format.
The data starts one bit clock after the frame sync. Without this change,
the DSP starts the data together with the frame sync instead. On MDM9607
with a NAU8810 codec configured for DSP_A, playback is noticeably louder
and sounds like it is clipping, with crackling on louder passages. This
matches the codec reading every sample shifted left by one bit, which
doubles the sample value (+6 dB) and overflows into the sign bit on louder
samples.

Pass the parsed values through struct q6afe_tdm_cfg into the TDM port
configuration, so the DT properties take effect as documented. There are no
in-tree users of the q6afe TDM DAIs yet, so behavior for existing boards
supported upstream is unchanged.

Fixes: 0e66cf5c77e2 ("ASoC: qdsp6: q6afe-dai: add support to tdm dais")
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
This was already noticed in a discussion about the DSP_A/DSP_B format used
for the CS35L36 amplifiers on the Pixel 3 ("qcom,tdm-data-delay" was
reported to have no effect [1]). The proposed Pixel 3 DT also sets
"qcom,tdm-data-delay = <1>", so with this change the DSP should send DSP_A
framing there as well. I only tested on MDM9607.

[1]: https://lore.kernel.org/r/ajlSW1NYc5qh1bL1@rdacayan/
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 3 +++
 sound/soc/qcom/qdsp6/q6afe.c     | 3 +++
 sound/soc/qcom/qdsp6/q6afe.h     | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..0d13ec41b3aa 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -278,6 +278,9 @@ static int q6tdm_hw_params(struct snd_pcm_substream *substream,
 	tdm->data_align_type = dai_data->priv[dai->id].data_align;
 	tdm->sync_src = dai_data->priv[dai->id].sync_src;
 	tdm->sync_mode = dai_data->priv[dai->id].sync_mode;
+	tdm->data_out_enable = dai_data->priv[dai->id].data_out_enable;
+	tdm->invert_sync = dai_data->priv[dai->id].invert_sync;
+	tdm->data_delay = dai_data->priv[dai->id].data_delay;
 
 	return 0;
 }
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4b2620cb9c4a..38baaace0591 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -1411,6 +1411,9 @@ void q6afe_tdm_port_prepare(struct q6afe_port *port,
 	pcfg->tdm_cfg.sync_mode = cfg->sync_mode;
 	pcfg->tdm_cfg.sync_src = cfg->sync_src;
 	pcfg->tdm_cfg.nslots_per_frame = cfg->nslots_per_frame;
+	pcfg->tdm_cfg.ctrl_data_out_enable = cfg->data_out_enable;
+	pcfg->tdm_cfg.ctrl_invert_sync_pulse = cfg->invert_sync;
+	pcfg->tdm_cfg.ctrl_sync_data_delay = cfg->data_delay;
 
 	pcfg->tdm_cfg.slot_width = cfg->slot_width;
 	pcfg->tdm_cfg.slot_mask = cfg->slot_mask;
diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 1ac70eb62857..079fe28d10f3 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
 	u16	sync_mode;
 	u16	sync_src;
 	u16	nslots_per_frame;
+	u16	data_out_enable;
+	u16	invert_sync;
+	u16	data_delay;
 	u16	slot_width;
 	u16	slot_mask;
 	u32	data_align_type;

---
base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
change-id: 20261222-qdsp6-tdm-data-delay-affb13be6664

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

