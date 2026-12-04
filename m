Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383915;
	b=Pw/ayIvfuu5vuFn1Xwo1zlOdZ80PjrR2d4ZmaQHHzXQ/3tiMlPuhQej5lbbykUf4TcRX
	 eLTDcjVhBM1nE7XSsviWuW4ZdUb5/SEKrzODGSpKqx8aKszk+S/fn4PRP0a8o2FKwb0Uf
	 gD77KrpXCYawWjA76EpbVE+IEcuJuX1ytCb8yseGfwiaw0F8dEuvc5pNUWM2IpLz7Y/SE
	 Si6hnGm6L74X996joEjQBVXy8MXJS7vaLC6DB3BvhwvINnWX+T5MW5VegU/1KBCV8zrB5
	 g8EgZokq++CrhMLEW3INClP3ypSIoJpqBz+B8ZmDOdCIrFLe7XsdBFPHZWtyvjx9zkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
	b=q7ZOjqmMNnEnGUdL/eB4flJcYGzM+ZkDpsWT6O5siX9leBs1UNJx6Or0Vkvn2nXIMv45
	 syFPPbf91iSs0zY5AFDyh5INMHLzmyV3tPZtUKnDWXuXZrfJw7ryaIWpCkhApRZXjK6JH
	 hSzxSRVCHzUB6ELam+yXZyndnNOIHg9/OmMRu0CT9R3SKdy/b1GiSr6a3HUSQf+bresYc
	 hgXpWIpwCaGOZcEdKARA++1MV+POwBEC6zHgeyIGzSYwrcG1NJRjCysMpB5K9J1LiJF8n
	 7byOuOBTbMDTWfTMsNSx6miqdUrp7IokE0SP2hmDz6IWv+s9dL78kkAO2Itx/+WB85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAmLvyVH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC17A606A33C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC17A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAmLvyVH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI2uA3556072
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5Gf011Aith6
	DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=; b=XcyOcroJVpPli6QtrO0HX782v21
	HWP1KF1c30A1F9AH1n6I8rF6pr8Mt6O4bDMg47YNL5lFXG2swxuvWWIRdlcAkYGp
	bCgmNy43LSk+Tv5A++gyXOGQNh6W2SCnB4mrd3EiUygIVI4WlK7AE17XDZHH1bjt
	GXVsYTuPKA0rJ3xIjiTjJkFm8wREyG6VdkWvoalTZpFa7U9xUj+0/zEs8xJl3qgt
	GfpD42kx/6k7NcYM36yTJYhkqmCJND4Xn/x6Ay71LSWaIJGE0nb/IYgUIMF2RJSr
	8dsnL/DPQsp0FDjpcH/KXFv+OeKi7eYTQsN9PG2V5bSNB1gCILUBxRwFDmg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14ed-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so186130241.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383913; x=1796988713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=NAmLvyVH7Pn3tL55W0l8LNt/KlwUDbF8ROLk2RjzF7VYeeSMHHGUzDX+7cRVGn3AfB
         J1zKqprEPWS93jrOQ59CniyEah2tFeF/SmGQHydI51LEjU/zIg6tl7p7XzaPoiSl+l89
         Gx7r2blQFPNCO+7HienWuk6nw6FGhoVp6Z0sDy9Bl4zaog4csmQKcyeGPFXGxV+82f1p
         ZA6Kn4+Xx8QNU4noSoboEflbdLoqK8/Re7JHiNeNbg+jbI81GmUfSDhm1r9C8A0NmjhM
         Bdy6xvQy5xEUTrCtUo5P37UeUnOqvwHg2nVci2jywN9V53sCmo9YZEJcwzgUCYCrrhcu
         VuVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383913; x=1796988713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=ckgX6wE4l+H7Nh6rjUXGfDp2Xn6wS8azGXOvOouTdnMWZg4iZxWL58Mo6TQI6nDUt1
         tr/1Y19WxO65UpkQqFKUIzHp+HAfkchxWUKDaufC5zduYjA45P/Fnsm4pGNwe0u0M75M
         eDmNJW5dcXPD+HceEL2i2SOsKQ1VgxNRPRojG9Qnu9a2OitBV3xbI9jaW4EPVwATLN0/
         rUpTOmvDqJyDdMZ6bnwMluRb/flWh3gqp3lz1P2NbP7X+UdECL897Je6ZzLfmXFde0ok
         leza6ctotZW8kNATtebdga5Km+BwC/tP1CdKIFoQZrQuMgwPKNosNWDyX0yJvT0WGx4M
         xYsw==
X-Forwarded-Encrypted: i=1; AL+hErFaJ9j4nhN0lzIEBgVHQ7KEfBeDpeCgFWsxEyAXV+IoB/IOCmoZWDPOBB7q3vI37pmGfmaQoBxJkX2a+Rub@vger.kernel.org
X-Gm-Message-State: APuU4Z+SiNog0s5mJCPv4CZAqmg1fNfkdrkwoQOw3xZWRw0Qpy/mXIsY
	7wgL7VfQu1dcgCr5aqMOatP1ybYZC7mSNoCBl6D4s9RczwzTutZAyxpQ+uIj8X4/MCeE/FxzdgZ
	SzruUmFECkYKK6vX+T7JOexHFjK3DbQA/F2jdTJHB2vbUaPwwVBcR367lNJaX20F68W+S
X-Gm-Gg: AZFdTZes0JNNew6GkU4OZwIbaC3zS/KnrOxuRZ4r8W4lGwzdxUvYr7C+s2BXXoeE6QB
	Awz5Cw94F2LT9NhU7qvyxLqfKNwoTqf+OYBtFgLe8FwweszuE86bH5sfsTuN8CHDt4Rh+OZtvmP
	ovq/AaXtxWiFI1ksa2CRgJEdtvtb8t5lR4PxObpNLo+tNcDT98L87WrZr2OltJ/0T/QaBMOIpmr
	2zQYicI/92WUZtE7iwn1E10t21xkPLrLshK9sMTckVvItE7yohbXUpbBYK/M7RAtUG8FcUMITU/
	zcRI7X2+WnaRREzgHzqkBwFBdAtZ493/+j56MjvDkN3Cnh0DI+YEI8slvG455x1k76HrSiQ2xxJ
	UcPfdfqjVw2sEiBnhtNuuHNne4DEsC/LllySnAim71XbSkcfudl5CqaXxGZItkfX4
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id ada2fe7eead31-7daec85e844mr1116440137.27.1796383913010;
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id ada2fe7eead31-7daec85e844mr1116408137.27.1796383912448;
        Fri, 04 Dec 2026 03:31:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:51 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Fri,  4 Dec 2026 11:30:56 +0000
Message-ID: <20261204113101.1141644-21-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX/yLKi4dW9izV
 fV+XfiV3FSLg+8AHibejN0PlJAh5jcnW1aVY3zNHcNvEzqTbYzhoC/p9DTDnyr8cUiPCMz44FBF
 jLxzvmURry1iUo30KspGcYHoZ8NgCgKSj/aJ2u2smU6F+0k5ZXQl3c6RKEhoA9YL87wblUBCnvA
 XSZAg6Wd9FRaWGCok7if3AYHGoe1GAO23Tss4cbJrPcKpnJkMQpjcCXekVv8fZCWk7fNaDv3CvX
 2i1/IZPX6MSyzjJ5LA+tzLwUvjVmgEUgXw9uBpLjRYJwcT8GbAXc1OpdS3Y94niusKL10Y5CnLk
 49VK1QejPC7oS85h7tPuGK8k0KahjSrN2GNd0C30fzBBqRJ2DVHlMDVBdbzlsI6Jh1wJTO/Ju7g
 aFN4kXlLw1xgbCdUwMY3Njz28KDLi6ppq9zCCni5enDGuVUqmB5u0gzND9mVcBtjVUJ/zK3HG47
 OjOUh7YgLTisHQwYbZg==
X-Proofpoint-ORIG-GUID: EiFwWcCrKyeoY-bjXziCVHuH6kvdtzvC
X-Proofpoint-GUID: EiFwWcCrKyeoY-bjXziCVHuH6kvdtzvC
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a4a9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6o8qnCQ5VA6d
 RKbG3UCXsFF0Udbu76Pcs4jL4J0RHKRdivbORy3JSgKYB9x8RLC7KCYb8QL862a+NDzNQ+0PznB
 3aTMAFvToPXdYM3DlJ8T9qziNlqMNJ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..745975574658 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -7,6 +7,7 @@
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -223,6 +224,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -374,6 +397,20 @@ static int x1e80100_late_probe(struct snd_soc_card *card)
 	return 0;
 }
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

