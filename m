Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469536;
	b=hHx358ROrFOY5tvSleCaor6KJvj7YqOZRRPcPpC0D57ge6SDqDepb/+4Ysqu7qO4urew
	 3HRpmTpKYoTYF5XdjvlCaUEB9aEon1V21AbnY3TQm5bB3z4oBYZzo0KVxhehzgdIEktWM
	 UAQpeoxARdFx0qFZaRrq75VgHG+/mKzwMOiAnIkCncA+JlrJ4u/jL/j/0nsF24c3qb6h8
	 I8Az2zw3Qj5lK6v6CnqtqwglNXihbonO0fiIf19dMcz80ru5sDa252t7N9JUyWyVVedXq
	 EvJJkg1h0hq6Gzm+/66OEG2D7Wd1VlTHzbo3G0RAxsPxT4AlnM9RZ7bfoyPcpQIBxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
	b=qOpPgMFPyI9c+ylCI+gycT5ZBz1DOoe5KlyNKTHYhSxAm4cWKLHj8HOZJ7owsN0fiyFb
	 TJaHESTwi2nY7UPTXiSxP7nIK2++t98E7XnqLvhvtPymwcjWzPSMFB78N3cF14ciPcr2T
	 hz5ESU39+DdoObBlAzv85hJVZuLJ1ZGoI0vblcIS9fCV8VU4TMeI70cMgnvfn5pAiboun
	 kaSnald3L7l3cGhUv93Q/BlnUs1kSK1KjWqs8mD9IWie70+BnozE5P0mSmzdsiblmuU4M
	 obEdNUHfkIzEdJykjDiIjRGH6sLGCyRVFoH6liVdNUCW3soA6VutIJgTsyCAWMfZqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B8D606A698
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B8D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVzjdZ8H
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42239305e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469534; x=1799074334; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=cVzjdZ8HDM+aOJJOoWhNVYb1e6noSHKBJtjMSfOLbcykRrYrj6bMqv0/DeBmLFOrK1
         grWOBoLLUtO2meNFMBQIplSJBp/xfsxUs8c7ZfGbtBl1w3wWhEq9Y6IH6REHjRrbIguV
         dLR/AU60wStGOvyJ/uld+yTZINjSL4cQ5tbYncpU/3Pfs81J+BFOMdfC6iFD1PsVTqFG
         t/suxbgDD8dTgIOs/bTji8QhDcKXY0rc7Omt49dBWbbo54A56yJvB7ulbR4YJDsPkear
         bF7qzLBIVejxqnPde8Rn5pCy/eOTHERufggSNt5FGuc//RVFhZ407FhLYh9ATJ0P0dl8
         soyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469534; x=1799074334;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gK9M0N+M5T8eWiKC6s3WOH8d/y8v8tpBugHPEDGF1mk=;
        b=ETzMSRiSSYgkv3aqTcwiJSX09iwPAG6kRQVPMz2wbQtzHQaA1ElC6vGf/aQrxnnzhA
         /Q4rR0q2tBqLxSCpT1b8H15dUN5kIJ68m8hhPP2trr8ybEM1iCTQkK8CQxzAJorvBPG/
         svnQGML+UKZIvYaDpyeD+Dxp70BZdcNJJFzhFg5F9DkNOvICGvSLcCQnwvNQDhyhCGuU
         cOwf8dttHvhvnclO1Y13RcKNBe8KFtmwSd7Lg4bhF1Qs4dikFvgQb8V3gYs7ACFm+FHQ
         1xDz/DdJ4DQ9RPDfGjAaVSFe6212SNjlVrWcFwqTdlUCoyCwAa6hA1dX4+ysfE52qwwn
         q08Q==
X-Forwarded-Encrypted: i=1; AL+hErGwVUarSy8razYP8vG73dOeIQMY7rHSE97grRL4cwbFKTVBWxBpZ4wWad++kDk76FjnYT4rSKwVjp3e/deZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGoGoE99dmi59w0ojVAHqWDGfSCjsUwz4ktmOaVtBZj9Ry7xVb2
	kAMzSMCkbdm6LqfeFWmVyWRHoDN8t9j1bkPN4DeoftJDLrx4ual1ZKubKHW2nbZvkuA=
X-Gm-Gg: AZFdTZejToT2Oq4R4rlzvAFIVZhNB8W3Pf8nyMU4V4kPS+sm45M11q5pHP8+pOYGuLo
	mAxq6t3FghmLMMgFON9SPkGuIRgtXY3d8tJA2d7oL9fHZbslyw8YKPTvtFNzSG5CyCBaqII+fgk
	PzFIkCtHgO4TiyPE2ghjbQpkufe/lopWASTBqOgMGYVrps1LVl7y/J+mwDqROL9L3ro1VeVt/OD
	FcRE++r7Y9Rw5kMEFjomrCtzT282vj60nvNubmkvdxua1zOa+ualNNH31FeICI4zx/qOSLZKQLX
	yTbEDzssaSX8fG894ArMLLgaMl9GcsvtcSdALD3+EXonr8T2DmaRMg8m7a7n77NIzkc+5Argdr5
	CMY3qCzdC4V6EXPRa/3MWk4Z3ZrJXtu2WoYTrKQJE7ngaFqxytlZSpAu/HcGBnDw9yd2GqOPPWR
	qh2OCxX4RaenrvhZl7X0Vl1vjEmFfIVLl2iHQk94IMbeqR6VNWBo8igfGU1LCoUn4JCzowBngDL
	9zMkGmkHGumswN9oxM9CyVBpPfhZErLMT7gyfiKRrTvrWk7IklD2QIhK/IUryFtC79UPXn1GDvE
	16rSw6Y7Zas5J9eeo3xOOlUrl92JKTSV4cfCxpk1DMvo3V6hXIBDbl6oMsjgSeiEsTACZ6eV5xF
	UqWnEsQ==
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr337534605e9.23.1798469533830;
        Mon, 28 Dec 2026 06:52:13 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:12 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:53 +0100
Subject: [PATCH 5/7] ASoC: qcom: qdsp6: q6routing: Add PCM port mixers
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
Message-Id: <20261228-qdsp6-pcm-v1-5-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add mixer controls and DAPM routes to allow playback and capture
through the PCM ports.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6routing.c | 66 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6routing.c b/sound/soc/qcom/qdsp6/q6routing.c
index 5e532b8336df..b776c9ac5b56 100644
--- a/sound/soc/qcom/qdsp6/q6routing.c
+++ b/sound/soc/qcom/qdsp6/q6routing.c
@@ -70,6 +70,12 @@
 	{ mix_name, "QUIN_MI2S_TX", "QUIN_MI2S_TX" },	\
 	{ mix_name, "SEN_MI2S_TX", "SEN_MI2S_TX" },	\
 	{ mix_name, "TERT_MI2S_TX", "TERT_MI2S_TX" },		\
+	{ mix_name, "PRI_PCM_TX", "PRI_PCM_TX" },	\
+	{ mix_name, "SEC_PCM_TX", "SEC_PCM_TX" },	\
+	{ mix_name, "TERT_PCM_TX", "TERT_PCM_TX" },	\
+	{ mix_name, "QUAT_PCM_TX", "QUAT_PCM_TX" },	\
+	{ mix_name, "QUIN_PCM_TX", "QUIN_PCM_TX" },	\
+	{ mix_name, "SEN_PCM_TX", "SEN_PCM_TX" },	\
 	{ mix_name, "SLIMBUS_0_TX", "SLIMBUS_0_TX" },		\
 	{ mix_name, "SLIMBUS_1_TX", "SLIMBUS_1_TX" },		\
 	{ mix_name, "SLIMBUS_2_TX", "SLIMBUS_2_TX" },		\
@@ -156,6 +162,24 @@
 	SOC_SINGLE_EXT("SEN_MI2S_TX", SENARY_MI2S_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("PRI_PCM_TX", PRIMARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEC_PCM_TX", SECONDARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("TERT_PCM_TX", TERTIARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUAT_PCM_TX", QUATERNARY_PCM_TX,		\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("QUIN_PCM_TX", QUINARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
+	SOC_SINGLE_EXT("SEN_PCM_TX", SENARY_PCM_TX,			\
+		id, 1, 0, msm_routing_get_audio_mixer,			\
+		msm_routing_put_audio_mixer),				\
 	SOC_SINGLE_EXT("SLIMBUS_0_TX", SLIMBUS_0_TX,			\
 		id, 1, 0, msm_routing_get_audio_mixer,			\
 		msm_routing_put_audio_mixer),				\
@@ -573,6 +597,24 @@ static const struct snd_kcontrol_new senary_mi2s_rx_mixer_controls[] = {
 static const struct snd_kcontrol_new tertiary_mi2s_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(TERTIARY_MI2S_RX) };
 
+static const struct snd_kcontrol_new primary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(PRIMARY_PCM_RX) };
+
+static const struct snd_kcontrol_new secondary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SECONDARY_PCM_RX) };
+
+static const struct snd_kcontrol_new tertiary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(TERTIARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quaternary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUATERNARY_PCM_RX) };
+
+static const struct snd_kcontrol_new quinary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(QUINARY_PCM_RX) };
+
+static const struct snd_kcontrol_new senary_pcm_rx_mixer_controls[] = {
+	Q6ROUTING_RX_MIXERS(SENARY_PCM_RX) };
+
 static const struct snd_kcontrol_new slimbus_rx_mixer_controls[] = {
 	Q6ROUTING_RX_MIXERS(SLIMBUS_0_RX) };
 
@@ -838,6 +880,24 @@ static const struct snd_soc_dapm_widget msm_qdsp6_widgets[] = {
 	SND_SOC_DAPM_MIXER("TERT_MI2S_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
 			   tertiary_mi2s_rx_mixer_controls,
 			   ARRAY_SIZE(tertiary_mi2s_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("PRI_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   primary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(primary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEC_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   secondary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(secondary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("TERT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   tertiary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(tertiary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUAT_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quaternary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quaternary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("QUIN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   quinary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(quinary_pcm_rx_mixer_controls)),
+	SND_SOC_DAPM_MIXER("SEN_PCM_RX Audio Mixer", SND_SOC_NOPM, 0, 0,
+			   senary_pcm_rx_mixer_controls,
+			   ARRAY_SIZE(senary_pcm_rx_mixer_controls)),
 	SND_SOC_DAPM_MIXER("PRIMARY_TDM_RX_0 Audio Mixer", SND_SOC_NOPM, 0, 0,
 				pri_tdm_rx_0_mixer_controls,
 				ARRAY_SIZE(pri_tdm_rx_0_mixer_controls)),
@@ -1052,6 +1112,12 @@ static const struct snd_soc_dapm_route intercon[] = {
 	Q6ROUTING_RX_DAPM_ROUTE("TERT_MI2S_RX Audio Mixer", "TERT_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("SEC_MI2S_RX Audio Mixer", "SEC_MI2S_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRI_MI2S_RX Audio Mixer", "PRI_MI2S_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("PRI_PCM_RX Audio Mixer", "PRI_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEC_PCM_RX Audio Mixer", "SEC_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("TERT_PCM_RX Audio Mixer", "TERT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUAT_PCM_RX Audio Mixer", "QUAT_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("QUIN_PCM_RX Audio Mixer", "QUIN_PCM_RX"),
+	Q6ROUTING_RX_DAPM_ROUTE("SEN_PCM_RX Audio Mixer", "SEN_PCM_RX"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_0 Audio Mixer",
 				"PRIMARY_TDM_RX_0"),
 	Q6ROUTING_RX_DAPM_ROUTE("PRIMARY_TDM_RX_1 Audio Mixer",

-- 
2.56.1

