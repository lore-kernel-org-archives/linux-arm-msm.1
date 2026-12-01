Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129316;
	b=toNFi5iG+CJ8n4Ao/pWu03+SmZORF1IbHjwEkPMngvellBnJPGARUZ2pra5rpKFQ2e8e
	 LKqY+muYgrVVx8HlN0mt8l9WHrpFIRdZcyFTHOXThog5s5y/9/+5VnWSR5ijSkiU8uJav
	 N4zFPlA1GyQ8OU4xjx8ghfK81e6V9Q+uZ8y2k4sCjsVhgcXLVG3kWIVYUIMcdmVg+cwfj
	 oVBkfLd8BgUbJieSDLbRoBByi9YsHUPPxAh1Ar+0qmRkMARwM5zYnrU5tQUmAGxoRdSXh
	 TUjOgQFL4ImNUf6dgEeCzvoA/Fe+7z/uMZ0wBPFfY8pkKyHZysvEwOcnC4PcYLSUYqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/sjUyl3AjOqVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=;
	b=HqJlgwdMeyUZn3jVWPnNp69oTfPAkOv+j0t1tJg/Rw9apJ16TjhsSEszCjcbSp4Whwox
	 sXVfq5EnIJJ5auDFVl5swkIngy56tOzMfMgRlsdoLql6Y7h9ec8+F8HjCbBYrl41tArIj
	 kpWkkmSB91VWiSWy8ILer0bq8Zf7jnzyYjicNRRFUViNMejMo9LNDtE6WD5h8GvLt/5C3
	 0Ia5TVM5QdE6q6XspnPgveiaCbHRjuvezuJmpudX/xgkUXsN2I7dkZjImL5mDjRqelVAT
	 zEJfoqZDU78U2AoGf/XXlwwg6ggM/fin/Ldas4QUaeEAC0JF9+JHORDu+M+5k6OVxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oNg+tD27;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IE8XZspl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673F1606BBF2
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 673F1606BBF2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oNg+tD27;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IE8XZspl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQJw8455844
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2/sjUyl3AjO
	qVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=; b=oNg+tD27bWc1oV5swErBYoiZPyf
	GaxfLmQ8xXDUAEgBtFrpAho49sMD6VON/VyDK2BmlXmHYTC1sACQbiCLBOIVxHuk
	CZGnnyAITKtRk6yZjQ4oNnmlhIe/uEci2ROdZH/XJEusNfHiQDnyka5y/6O6l5X7
	1kJJyj2kmUWVQYPCnx4a6BGmqNFp56uI+na5caq/3vlXsmb8oU/tSHa6+cV/c20/
	b162Y8PkyWCKvl1qommWY0iP61XSoPKgvKZ2WkhOMKcNcAoNMY7wl/UsPLu0kw+7
	IP10iSxi9p1o5VcXy2+8Ym3s/MYYAzLq54RPhT8jxk9j+ecIGZi69dPvXjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1ush-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so2208535485a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129314; x=1796734114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/sjUyl3AjOqVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=;
        b=IE8XZsplgFro2+1SxyYIW6iylBhmI2JcKlu6YbwxfIN2VVOyLJD7GsBB2FdzZl/eh8
         XIfHkH1tdWVhTztWeXfLXYHiTNzQLCgb47brop4O+KaHEhxY/JMxyZGRg/wOa7Uyu3ef
         M7vz4vLAG333+ujuwiS1i7JRQJ1SikwK2mVZsto4dObnKgqZokTadjW0DkbOpxFCLEoX
         TNNAue//NuG/qPw6PRVZFGx3hgMypI6qaEsBp8a9Jd9GB4RSMNTC/pOaJpt5gv4HKGMl
         lWVIll53rGLLh/fVP20btqBgoWqtJFUNwcZjPs7ZKkurBkG/VSAApMrCUNu9EIcuBDut
         AAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129314; x=1796734114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/sjUyl3AjOqVtUlPY2RbAu/Wi14boF7Nv6tjUsPmAs=;
        b=HwMY8/6MZW/NkByuAkrFPQ7m7+wZqoeOAFhRuf04aNJ8YytWiTbYIrusXUnRwsx6fE
         yxnFxGMeYr+6HngoaoQYzFjd1mCsfs3xkYWfoWyS/ROvy5OrP7hnxGe+CuicgCOIzG6q
         84BBiimxxluVk7HIlqz6us4qAN2/JDOiBWtd3NrPXTC4PNKcRm9Ie9K+36zEgqjuuV71
         HYqU3isLQgjJkCYtnILvy68hXWSve3eZiVNuXY2bPb7N0YgudbAyeV6mTHI+61L0+285
         hyXNATlcdUJ7ZlfzfADMswhKnXJhRSkhikdg1gvJxk6gYaEuPZlmv5dJBLIFpy20vB5z
         +txA==
X-Forwarded-Encrypted: i=1; AL+hErGpMLUVZsw7YNIxCUMgakJLeCNXVi1BMqlwvZdznUtQdbU0qcQxTh8hyjc2eAgmGHt+vV6t7RPq/g6MNSR3@vger.kernel.org
X-Gm-Message-State: APuU4Z+T7QvOV7vuPyg7FUKWZ37VDyj2QsgNFcrXdhEqXLnm0Lpx/XD3
	lvaBqtDyUSyMaT+NpqLGZtAfdQWeJCx2wDdS9/Ps7A7rks7uwPhJnSusuzy+GbiArcWiuEHnFSW
	rpa7CmS7PZcUaGFSG9mEs+zERKVOZ9Oqm2VFt1EZJg4+qDYFYsJfgMFeXULyIpDvFRUzH
X-Gm-Gg: AZFdTZfC0mW1z2W6tjFHHPKMBi7RbQwvw9Ym4sEVWcACBDr5ufyl9l8aGJR/Z5qbPQF
	5yb3VXz5BUDR59IivTXDBdGE/6qVK0x8pMu3eMAQABfZNyMABHvbPX8JwYUJPGc8Wc1W991G4eS
	pi2tg9Ok7gkM6mFeX1sx06Q8MHferPqJZ7dXLUxxAaa0v+KqHX/HJsp2+BWKr68+wrOHZpNP6HN
	tIxibSpnMxNhqJPWP1UWHcdPEVkD6+oGrigO6IsJthEiYZfRcW8T2W21ad3T4JN0jc4wNDFO2qO
	KUOFKn/LGPdM39jGjgemIh3jbpNE/A9QEatjKocnrE6d7bWxHwUwtsG0PErE97b5NsdP2FT4xpj
	wrToS6jZvzo/66LoNZHdhgg9mBojfkApNfMJLPvda+52E0EVNivHI64Zlx6GaTEc1
X-Received: by 2002:a05:620a:6493:b0:940:e34a:aead with SMTP id af79cd13be357-949ba80fa2fmr6222580985a.5.1796129313379;
        Tue, 01 Dec 2026 04:48:33 -0800 (PST)
X-Received: by 2002:a05:620a:6493:b0:940:e34a:aead with SMTP id af79cd13be357-949ba80fa2fmr6222576885a.5.1796129312843;
        Tue, 01 Dec 2026 04:48:32 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:32 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v4 18/24] ASoC: qcom: audioreach: add live speaker temperature (T0) readback
Date: Tue,  1 Dec 2026 12:47:47 +0000
Message-ID: <20261201124753.196748-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: _nWrteYv8feHwHv7I19xar0NCt6kMVZK
X-Proofpoint-GUID: _nWrteYv8feHwHv7I19xar0NCt6kMVZK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2EI1r1ixRGoT
 xA4gKmD47PHgAllottOY0LvzCLBQ9/YxZLRPQKigmtClTbB1psxDsXq6MS4qNQXoQ/Pzk0GdkVy
 N3MzPmx5K/1gttp/C4XD+W+MAjAldwc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3jQPr6uErEHb
 9GgZrpE3P5EHs5kGh+FX/g93JqIM2ZxteweFEAIZHAC896//C1Gu9tXIvi4QmtlZEwMx5g+yGdA
 MnKchIcjirfUOKCbWOmeEj/1FBpVVj7lYRkarzubfwft2GPwgn9xR+AixpFjhS4X6Qrh8ycdOEK
 /iS+P1YBd4LEc88DEFBgBDjEjjOhzSrCNNM+/d4h2xMdkYlrpjaYmRz92mvD10oxe67n5cwfOjT
 uUo65/5DGitnwBgEjg09SC+o+JhhjcvZ7zx66r/xHg1lzzPis6KR/Nmm4DFK5t5JgzDG0GlAjFO
 LJKKf389u4skiwRb/6nSU6JWyjyoUeJMnsSSaRJR5+gg/c7yF7DTvmhqqmmxhbw7bgktBtXOwEP
 n4FPcTRqXdceikn+A21GsXoLFjvRuoNvYf4qC3XQJN8roZa9jhlw4BNtAvPiVtxx5wbBe3pBb/h
 O5MwnKvLNhGslV0Jh9w==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec222 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

A calibration needs each speaker's die temperature when R0 is measured,
so that the R0/T0 pair given back to the DSP is consistent.

Let the machine driver register the speakers' thermal zones in VI
channel order with audioreach_sp_register_speaker_map(), and expose
their temperatures in Q6 format as a read-only "Speaker Protection T0"
control. Record T0 with R0 when a calibration completes. A slot that
cannot be read reports 0.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611231947.lq10qE2P-lkp@intel.com/
---
 sound/soc/qcom/qdsp6/audioreach.c | 66 ++++++++++++++++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |  7 ++++
 sound/soc/qcom/qdsp6/topology.c   | 41 +++++++++++++++++++
 4 files changed, 117 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 42e542f30591..3974191f9c53 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,9 +2,11 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/thermal.h>
 #include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
@@ -44,6 +46,13 @@ struct sp_vi_r0t0_cfg {
 static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
 static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
 
+/* Speakers' thermal zones in VI channel order, set by the machine driver */
+static struct {
+	struct thermal_zone_device	*tz[MAX_SP_VI_SPEAKERS];
+	unsigned int			 num;
+} sp_speaker_map;
+static DEFINE_MUTEX(sp_speaker_map_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1579,6 +1588,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
 	}
 }
 
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num)
+{
+	unsigned int i;
+
+	if (num > MAX_SP_VI_SPEAKERS)
+		return -EINVAL;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	for (i = 0; i < num; i++)
+		sp_speaker_map.tz[i] = tzs[i];
+	for (; i < MAX_SP_VI_SPEAKERS; i++)
+		sp_speaker_map.tz[i] = NULL;
+	sp_speaker_map.num = num;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
+
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
+{
+	unsigned int i, n;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	n = min(count, sp_speaker_map.num);
+	for (i = 0; i < n; i++) {
+		int mdeg;
+
+		if (sp_speaker_map.tz[i] &&
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
+			vals[i] = div_s64((s64)mdeg * 64, 1000);
+		else
+			vals[i] = 0;
+	}
+	for (; i < count; i++)
+		vals[i] = 0;
+
+	return n;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1644,6 +1697,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	unsigned int i;
@@ -1704,12 +1758,20 @@ void audioreach_vi_calibration_event(struct device *dev,
 			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 	}
 
-	/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+	/*
+	 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+	 * The DSP reports only R0, so pair it with the speakers' last T0
+	 * reading; a zone that cannot be read gives T0 = 0.
+	 */
 	if (success) {
+		audioreach_get_sp_vi_t0(t0_live, num_ch);
+
 		guard(mutex)(&sp_vi_r0t0_cfg_lock);
 		sp_vi_r0t0_cfg.num_ch = num_ch;
-		for (i = 0; i < num_ch; i++)
+		for (i = 0; i < num_ch; i++) {
 			sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+			sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+		}
 	}
 
 	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 1a79d51e4ea0..2136075d0e87 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -9,6 +9,7 @@
 #include "q6dsp-common.h"
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1136,6 +1137,10 @@ u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
 void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num);
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index f7ac0b455b2d..c9edcc8c72ad 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 #include "q6dsp-common.h"
 
@@ -1328,8 +1329,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
 	.copy		= q6apm_compr_copy,
 };
 
+static int q6apm_dai_component_probe(struct snd_soc_component *component)
+{
+	return audioreach_add_sp_telemetry_controls(component);
+}
+
 static const struct snd_soc_component_driver q6apm_fe_dai_component = {
 	.name		= DRV_NAME,
+	.probe		= q6apm_dai_component_probe,
 	.open		= q6apm_dai_open,
 	.close		= q6apm_dai_close,
 	.prepare	= q6apm_dai_prepare,
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index f9a3e9cf4119..a8fdd73cdecd 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1527,6 +1527,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
+static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
+				 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_t0(ucontrol->value.integer.value,
+				MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection T0",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_t0,
+	},
+};
+
+/* Kept apart from the topology SP controls, so FEs have them without it */
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component)
+{
+	return snd_soc_add_component_controls(component,
+					      audioreach_sp_telemetry_controls,
+					      ARRAY_SIZE(audioreach_sp_telemetry_controls));
+}
+EXPORT_SYMBOL_GPL(audioreach_add_sp_telemetry_controls);
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
-- 
2.53.0

