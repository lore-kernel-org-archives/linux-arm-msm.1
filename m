Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383916;
	b=swGxBK6RaNbpbC46ElNVVISX9cIyztItDZB4Pqksv4a05oTyDzce0vnnDJ9rX86we4QC
	 SJA98skdPo/dVJ+Djp3gW9vATO1Q+/Bu2lC82s6sCbbmLWZE7tkz63XmxzDzC54Vm0KY5
	 kWXRjNdOM+yEu7cDVIYiz1KlQjln4yGItFH2inYpzlAfYdBEQG+RtHrSOpEAvDkem2Hns
	 Qg3RGWUbyQZjKS0nIKaDFYUeYdch3PFctAZAfhtWLT4bme+p3pccoW/IiwpiwRDRXU/VM
	 5/Y2jxIKRWA67ooEEF0lOKeagAatJydlFo//UsGTLn/ycDboYaImXaWNx2baXtuQJ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
	b=WRUVM0poK37vDTKwa3XLtX9StwYIONUi30cvxo7LxL9KnSDNgYMLaLe5sQIjkPWAdiPw
	 67WO3QPJHR79gz1jO86iPQaCLh1Z5D/vSl6brB5Oe/Q4J9hkzZ4C6tRSSFpfmXvjR2n6r
	 LnL7iprDl/mlb6AsKkA+ub3fro84QB3Quw1xF3QDv11HpM6NuVE6teP7d69T0MhQSksbA
	 778EYzVNzk5ucX/Le+E1haPkR9uRbe2EJyaEicDOlAA9R1TwhabCyT1v242JPMTMGk2V5
	 7aCckWDqb6Nr4of5+DQiatQ6A7V/a6Ret/cQb6MgKgLGRVQpWl/qL1CSZHtO9vH659A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hIVv/0XP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44866606C5BA
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44866606C5BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BI2WV1841538
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=itZTiAPfNQT
	kSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=; b=hIVv/0XP+cCculzcSqdCrtKvRrN
	DYVyPXDQZd63TG38RYVkglAupa9RLgkUxry71bg4IqiBEiX+dH+NIMnud0ONY04p
	l4mABoAKUCDUPmA+iGq5N888KRoBrrHOpPso8+9exVpqFHLY9rzwx9d9OTgI2liY
	aBZKTedQDFzHJGgN3Bb669Vm16mcFccZCUAf9Q4eMrVtp8SA2vwjC+94AgCOuLu8
	CyhXoOvl4lNdLl9TqVV0o7OZOOVeX7+jPfquJrfbdMLvLxeuJnF3RiEqlLOCg4nG
	zN7BO4fAB93WFVSwFX4vqDQox6sZ0NC6vaCs9xVeuFcUZvLohoAxf7OeBzA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q138v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:55 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc01d48a1bso1485961137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383915; x=1796988715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=Oz7uc2wHqV2R+FSryINnxON6UZZh54Kln0uWA8epjZ17hMC51Jjg5HjH91QhdXLL2W
         6wv57HE663WFXrwx4doh7tDleggtMgCzObEryjhff4jiTX7wG68pvET0tg4beG4ezsCo
         hq8vEN0v0nYnoIydpjxAiOFkP/TJt65DvFKH7YBurSIfVE6EXMSYkHAsABl6QcRL20wp
         nkaORU8syAwALS8AgMLPTzRrKmeN5aSt6v08KWbZNx88+2RJFtw6UmDdQlYBG6pzn4B8
         KCH8ycr/ncytDCKefBY1BHatwSAsTvnIVuqqcITfpO9ShnbG+SlOjOK2C00lHrO50ms2
         KjNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383915; x=1796988715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=uyXpZsK0mpemw3EA84/GONj15OfZo7HvCXvmY9JRsgYf98kRbfk9cikliuR5Bd4ylV
         ra2TvryKYiY4YLGFzVreA0DfbM6XettmKBRMxLeA53YcCiOhka26p81bD0e2sKtG8bG8
         uza+ZdyeXaD7C2mVQb4UslUFCJsK61BPOp2U1R7Wb+ABHTUXfopxewlrqNtXEw0QpIf7
         r4okKqQdp/WS5B9oxKAbh8oDkd9EpzSZBJXgU3f3eJti8Gx4URzBF4Ez9VRcfsLounEr
         H34uNrAT2BJNT8JC5hmJjDPisB4TcpsTAWfaWMt0izAEkkCJzsgLzzNWwY6hF9OBUR33
         JiPg==
X-Forwarded-Encrypted: i=1; AL+hErFUtxFbWim3gz/iNKpI+G10TV26l5EVDQuj/sBkJ7FbgujniyNYESC6Sy0ZVSr3n7KKx531qA7VznzVE0ZD@vger.kernel.org
X-Gm-Message-State: APuU4Z831atQAjLLhFjtVyGn3C1tgBL2adxzbOuYtCVUuk9+lcA6CUO4
	ybhabTvBscPfMaIYG9+AUiZ9KKQhbvZWDwSE9C+9h0wWSg2+pSb9S+lQlN4czL6mD6/FXmrMJ40
	NUBQS23i60NtJLxV7iuO9SrAvWCSJS2JquBl/pfgb9CrlUqBwcZ1KpnQrlSKF76xHq+jG
X-Gm-Gg: AZFdTZcUgTOfYShciwUrclX2YpfqM7FQY1ggANCtsY3KypHWbpFvUf/muNUzynCfwt+
	9YVI6vJqP2+gd12QfCgx40tVJYoBZoJmtLRiFjyH9pzcf58rwNE+Ql5mL0TxePkIva1jlhUdWwI
	Rs6ZE3+Kl/EnOzg9VfqNzssu5e7HK9mMl8VWD9/FYH9Z/1RICC65Q2X2eShxlQm4qpVMqapv3X3
	h6a+Tp+S26YIy/pXgZQcL23TQkobkcpTz1jT4DisFO5pIk1sfBxWW3MIDkzQoreg/ZoU3xnVia/
	QapvZ1RX2abvOXIbAs3klkagU9DlGNKfcQfqxEijbbMEHEkQOnF4ZJqABVwOg4Wk7h/tHe9Tk/A
	7nAs0rAT2g0tLuz8aFbqFYXh3zowhv+j9fz/TDdRqP9lgbaiWZtq97CPG0ZHPNUAr
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467735137.7.1796383914590;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467688137.7.1796383914050;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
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
Subject: [PATCH v5 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Fri,  4 Dec 2026 11:30:57 +0000
Message-ID: <20261204113101.1141644-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9jToKpsSdY/U
 1QtHXr3hxnvBjklX3UYRPKQ9rU0eYufSIGCjlSpwSzIlXelkHW5/lQUpkpyYqx89xYnlTOiajZ2
 YjiJl3IGlh0u4JUkH5ozXxh78a7IP+t8CRWOCrzHR2mitQq30XdBYzCSyx7d3hGabSsO6LwEwmd
 DzZTinFYSuSbgLQki0ZeV3xSV8HOl947Vjj9/xB5f6ihcYnFWxgMAMh8Zo7v1vD4XS+O7Cf/vs+
 sMqbsbbFv4zYU88qEnvAQ5JNldZJBXZLqPAshjLX1uqahpHgGtA2KXiwcS8eJPKtIHjG7UnrPv2
 4GJZp8Sg01qRzf6OSju6NAabMkiaGfFbUqBrZKi0g+sQTxX6bOwNwzLk79PkwQoewyBBMuq5Pd4
 kzO0otUHD+D+zu6CEiYB9CNX6RucbEZFeToTa3YxUeyaS9PBS0604H2tBaqwmkJpSWXMAB+63vu
 A6BKiMFx27o0XiurUYQ==
X-Proofpoint-ORIG-GUID: Tn1kjWklQJLBqChsXZdW07GVeNJk1ylY
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12a4ab cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=BeOsmZ0ll0ga6f6xTaIA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8CgiHseW2U1H
 mxQ9r7tSqQpH20bZBFgpnPReVoE0VONfD8eOi1vLgYvAqtQNKBaQv1LZ6T24PeESJVNxLhUGN21
 6iLOSIXkTwyG476Hld1lqM3yL4KhIBM=
X-Proofpoint-GUID: Tn1kjWklQJLBqChsXZdW07GVeNJk1ylY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 13 +++----
 sound/soc/qcom/x1e80100.c         | 62 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 166ce59347f8..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1731,7 +1731,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
@@ -1806,9 +1805,6 @@ void audioreach_vi_calibration_abort(struct device *dev)
 {
 	unsigned int i;
 
-	/* Back to Normal before anything else, so a racing trigger is clean */
-	audioreach_sp_finish_calibration();
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1838,14 +1834,17 @@ void audioreach_vi_calibration_abort(struct device *dev)
 	}
 
 	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
 }
 EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 u32 mode)
+					 const struct audioreach_module *module)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 745975574658..938d444f0e4b 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,16 +164,63 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_jack *dp_jack = NULL;
+	bool register_sp = false;
 	int dp_pcm_id = 0;
+	int ret;
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		register_sp = true;
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -204,7 +253,15 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	if (dp_jack)
 		return qcom_snd_dp_jack_setup(rtd, dp_jack, dp_pcm_id);
 
-	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	ret = qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	if (ret)
+		return ret;
+
+	/* Only register once init cannot fail further, so snd_exit runs */
+	if (register_sp)
+		x1e80100_register_sp_speakers(rtd);
+
+	return 0;
 }
 
 static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
@@ -220,6 +277,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

