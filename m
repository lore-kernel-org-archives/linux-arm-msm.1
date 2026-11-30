Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001627;
	b=ZvJwizosOmeXmaY7LUHF2TXIGJ6nLrJ9eKQpJYy/2lB4SGDV9h5Y/uMtdUF1S3MTs7M2
	 Vxz+O/+hBBvImMY4nU5A9aDONW5gkKhLo+4HDhi9FNuUy1n1M92p+ANmJZEH/m+Gr2w6E
	 vIRZPBtAAlUPhjxobbpJaysmiNGgwdq7mWgRUL5/b5XhMQzi+K3QB5wDc+3HhQ1pz9Cnd
	 TfDocWNHDoTwCtBUbwEtIdAdyT+YgDDuQnoLDJYHkok3Hf9mVxwcY93uaMT+btow/mh8t
	 W8NDcLbEnxe6wmmVrfQ4eAl/UBXFJj2l+1fE/YJ5AZLP7EVxS03eVqHOPxLYHUzEnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
	b=Nx/YFjgi6+OJdPnqg3m9ecXbnAXCmFXi3D3biB3sp8eHKd6VqnXU0UnmtKyr8gGljRBr
	 nzA6BJgjWIBzL32dYr3FQCXKdlSglJE7zwH9NLFF546mGdQFIkBj3Ba0bdCi9LKhTZ2qh
	 Z23iRw2UxgAKnamKCLBUq/2wHbSVjU99JezdKECuli2I08b++pXOaDs8HlrvX9X/KN36T
	 Bbyoz4/Tc7WACaehgcjpoQ59jBbS7P1Cfg+Ef7I2rMDY0BntDEZCtgQropmBqfNZdVdEI
	 KRkGeV5bESQqJag+6oOTsSnTnXhtxA2/gI2l1t7u353IiU0qjXiPxzTpvsiWupP8UdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpX8tgQg;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B9C606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B9C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qpX8tgQg
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso93913825e9.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001625; x=1796606425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
        b=qpX8tgQg9KhieRN9LSzy8yZCWfa3pEN82B4HPftKVezeXKOWJo59zlhyj+owSVgG4t
         UVRlhqGOuW2wD12cUMdri2RCRkauIYOkKOdj0Jl8orPS9NEwxrFtfCLoFyRLM5omj+vn
         mylMUAd5/PnHg4shy6fBfPThPMexUlfgYnTXcz2t/O/cVb3rPx5uCwGZGhnSLcmNvaZG
         fJyxaQZUaph+8Mn37bNBoKKayNx4wsz5nojeYW3+dXMkbT3vL2+v7EWHlOSAbh6Lzraf
         pXFUghptluFC1dP5YSB2wUIMF1fJUqrl7TP5Dc7sz7omfniEKTDvQjNuvMVphWOq0C3R
         B9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001625; x=1796606425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goUvRNJwN30nMP9rQBb2RPXxzw2IrvAhhcwEe5PPn7s=;
        b=dqOnsRSTdQ6fnzkfefAHmxbMoXPvTjl4rvetXZZ4bAtNtcNc0XReeBJhGNYRV07dFs
         aCAAcrzXQrt6Uf48SsB8XWZZ0spcldnCfgB1GK6krYR+MOct1R8ogtRF7oS0+61KOohW
         oKnVSeh2lcJpSlX+B3dN1jwpE0SJYXfr0oU6MmVQN6hnbBLzhJmof7w0sGtn7zy9EsoZ
         ZBxfrwXcv919G2IWcF9ZSV343nzZROc9exnJMIUnJHxtbQIq3KoLfaFCxsYXaVdXsvLh
         HCHQw3TWJEA0aSa9FvgtcGqlircRhLK/y5SHTsLsdLDS9vObOzk4LF6cuTf04FCIy8KY
         gH5Q==
X-Forwarded-Encrypted: i=1; AL+hErHyVkAOWXXHPWhfqWjpkiLHF91rFj85xKDnHEmgWVpoA9iacr22/Fj7X0lyQ+SOcAtZEeDyIOkNFqTb9w24@vger.kernel.org
X-Gm-Message-State: APuU4Z9mckyWQZHNqkClFQSGQRp8R4Y9t98WSDXfAOeiN/xXv5ihFxXi
	ZdUHEiL2fHwv04TVH08nbkLWzrxzfj3/3eqvED9b62qeINn3F/1nqv8=
X-Gm-Gg: AZFdTZdxaLHwbfmyo75BobFXuZGXmhY9HC9oxp26Zho9mZcCHylVigRG4SxSzhmF/Pi
	vTICSYmc3q/hvL3vBZBYLEcRAOa37o9n949vLGiQ6aI1XdVkb6bsA+8756RrRt0xHNhl5IeM21H
	noHG624ZUxCWdtqu3XC9R1UNZrmPF+6kz92L7gf7CRoovz91AcArm519+cWeCyV6BwmqgtbCPhL
	TfSEiLHA/PxAcTX1J/xOT087nOP8aDPlqYZJuh/76jebaPtUHTBptmJTKjhtByb3o8bTMT4tGr6
	+ap5fzITGCHW7UpkVeye+yUoBWtBI6yIN/0LZ2GWq+2ifnURhyi/wLRC8RFpNeOJseFuergOMp4
	vBcwyBJafu0F9JUsW6NJFYSP+737GkMGO7091v9Up67V1bJqJqHQPvGfvt32JatUl0ial9lVP7f
	dZU6cPCavG/YrFyZg6xc1VtdDWzCxuioklW4CtIGSNwoOM5ahUNLcKrLWpYj37wzpLHmT6TkfBs
	ysMqmQ0thq3IUwG8sv+h27M8J1yOKqaY/MjRZJXVdguBZ3eWhm5IN+LswgLj22/3qXE0Nd6MK2n
	Zh1IGw1IB1pTnMxmWOoEYdzf99dQE/2FzM80Qix8/C5UIPLTOUOcod+CcEAwPzBuS3TNYKxiNEq
	z
X-Received: by 2002:a05:600c:828e:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bb88785898mr653993045e9.0.1796001625167;
        Sun, 29 Nov 2026 17:20:25 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:24 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 2/3] ASoC: qcom: sc8280xp: move Arduino Monza config out of qcs8275_priv_data
Date: Mon, 30 Nov 2026 02:20:13 +0100
Message-Id: <20261130012014.181326-3-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls
for qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already used by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Move the MAX98090 configuration to a dedicated monza_priv_data entry
bound to "arduino,monza-sndcard" and restore qcs8275_priv_data to the
generic QCS8275 defaults while keeping LPI_MI2S DAI ID handling in
sc8280xp_snd_hw_params(). Fall back to monza_priv_data when matching
"qcom,qcs8275-sndcard" on an "arduino,monza" machine so existing DTBs
continue to work.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 sound/soc/qcom/sc8280xp.c | 34 ++++++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e136407c56bf..874b4a19c78a 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -3,6 +3,7 @@
 
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -522,6 +523,9 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	}
 }
 
+static const struct qcom_snd_soc_common monza_priv_data;
+static const struct qcom_snd_soc_common qcs8275_priv_data;
+
 static int sc8280xp_platform_probe(struct platform_device *pdev)
 {
 	struct snd_soc_card *card;
@@ -542,6 +546,15 @@ static int sc8280xp_platform_probe(struct platform_device *pdev)
 	if (!data->priv)
 		return -ENODEV;
 
+	/*
+	 * Legacy monaco-arduino-monza DTBs used the generic
+	 * "qcom,qcs8275-sndcard" compatible before "arduino,monza-sndcard"
+	 * was introduced.
+	 */
+	if (data->priv == &qcs8275_priv_data &&
+	    of_machine_is_compatible("arduino,monza"))
+		data->priv = &monza_priv_data;
+
 	card->owner = THIS_MODULE;
 	card->dev = dev;
 	dev_set_drvdata(dev, card);
@@ -602,6 +615,18 @@ static const struct qcom_snd_soc_common maili_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common monza_priv_data = {
+	.driver_name = "qcs8300",
+	.dapm_widgets = max98090_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
+	.controls = max98090_controls,
+	.num_controls = ARRAY_SIZE(max98090_controls),
+	.codec_sysclk_set = true,
+	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF |
+			 SND_SOC_DAIFMT_I2S |
+			 SND_SOC_DAIFMT_BC_FC,
+};
+
 static const struct qcom_snd_soc_common nord_priv_data = {
 	.driver_name = "nord",
 	.mi2s_bclk_enable = true,
@@ -662,12 +687,8 @@ static const struct qcom_snd_soc_common rubikpi3_priv_data = {
 
 static const struct qcom_snd_soc_common qcs8275_priv_data = {
 	.driver_name = "qcs8300",
-	.dapm_widgets = max98090_dapm_widgets,
-	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
-	.controls = max98090_controls,
-	.num_controls = ARRAY_SIZE(max98090_controls),
-	.codec_sysclk_set = true,
-	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_BC_FC,
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
 };
 
 static const struct qcom_snd_soc_common sc8280xp_priv_data = {
@@ -731,6 +752,7 @@ static const struct qcom_snd_soc_common sm8750_priv_data = {
 };
 
 static const struct of_device_id snd_sc8280xp_dt_match[] = {
+	{ .compatible = "arduino,monza-sndcard", .data = &monza_priv_data },
 	{ .compatible = "ayaneo,pocket-s2-sndcard", .data = &ayaneo_ps2_priv_data },
 	{ .compatible = "qcom,eliza-sndcard", .data = &eliza_priv_data },
 	{ .compatible = "qcom,hawi-sndcard", .data = &hawi_priv_data },
-- 
2.34.1

