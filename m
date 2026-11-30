Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073826;
	b=yHlPHgtl1C7zYCpNJljJGFVyH9WAlIm8d5OCnAaUfZYOXUW/bsnEvMf9xs6b4d/zhjx1
	 sWoMPcyh0HDlo01i6aroMVVSNMPa8mBIjJATNIe3jBdYThHngh/kmdJ3dahNVGdgbTR0m
	 FOMU0obZrf0NZ7Swj4CQyQ9yOUo19WhUFBOpxa+qjU4QRAoNUtcXlXuXKv7+ehlxrlyLa
	 CVYSkKzoBsgEEooUO4N7kdDlR1WNGYjv8Ytv/MeIVGfPhopjCxRaY/OBBVpZNgeXp8gB2
	 t/Mg6cuNvGydgk3/f+v1o8VgGPiMIqbrYzBbhmSsnO9lF8P0nZxLxx7PO4Hy+QRHKsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FP8EUaJ239uyuZKmC3kddc3HANbFrANSKmUxGoQRDZI=;
	b=SRqk5IvC4tLfnJRcAsJY00rojX0musfF1IrMOBrEGRuWDdWmdLS3YQk9nLReQMLcgxoq
	 ZCUj1GrWyHyVtsC7AQ9CMH4ay9JpMkRCL5ry0gh2qszfdlColR12nYYflteYdH+pMITZn
	 1qLEOeilmMZa8Z0Ght8W/0LQzx5Jbk+nz6qn7ElkhLKWCsa2nY6th0vQOgALWk2P52ESs
	 yxAMAKGXiK3qJPXqlcceMx7nrl0k8b/uXxXUbJisG2C7PcR4e/Ll0Od9ZG08A1LEwj9w5
	 elvFP9MkyATav3AP+9cG+Rj1WGB1F88eWUotiV/dhXF2mG9xPC1F84kOcFw4N674fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQwc7ujO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbhw+4xh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E44606A68C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E44606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kQwc7ujO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbhw+4xh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDQa2032724
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FP8EUaJ239u
	yuZKmC3kddc3HANbFrANSKmUxGoQRDZI=; b=kQwc7ujOwdGpBW4k6rLoGd5aSM+
	G6OvyouPgFgNzaS6L6t5pET/RYfYfncMqe0BL3H5upVDS0+HB/iXA3CmByVxEexU
	ulRO4YpGs99VNLd8GgjL4QBlpG9bDfMKxQCeurCasM59ES+sN4KixcSWlVM57CfS
	1+k9i2TzwtgJdsWErryS9KJv6K4fIFss23FGvmz6vYa9GxxuVNdD+Nb4IOTKVR51
	B9CQcPhNRgDLbtZo9coT5lShF+san8XDihyc+n2nI3qAzkDxB4MpwNPjWYfQyJW3
	6557nC8eGSWoMr0V9rKyTodUADNBNjXc52j6wuWamKO2pr2VENu1uz4EXeA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949dc497896so1047750385a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073824; x=1796678624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FP8EUaJ239uyuZKmC3kddc3HANbFrANSKmUxGoQRDZI=;
        b=hbhw+4xhVHTgfax32UfMhXsqq9ZunIImLgi8RrNvy+biv5OTEa6FnD7ueNl/DqodSt
         UXXNs+FeBA7bXv/RmDZ7m6E+5ijOtBMfEANK9BXsS/yIWzBXbGinm+aB1R9vUrTdfPmd
         BaUM4UN2Ch736LxJLWUn2FkkxbSxJ3jGJUXPeKMtvB1DZMt6jlVNqHI6LJRaptBCB9Kt
         Jx1nwloBugCdfu1E0UIX2UHHUCp0jktHONzU6B54gUYH1xyemIGmfH7A3eg30adLg7wK
         Fy6XOpet5HQEsO7N3hNzuZIt5OBdjdOfHK/NMdh0yfMo3DwARjT5KekHZw5NS//TnisC
         n21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073824; x=1796678624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FP8EUaJ239uyuZKmC3kddc3HANbFrANSKmUxGoQRDZI=;
        b=cPmk2GTPZjAv5aI/L2F+8ARkQ+v3AqjB35VcCts39Uepr22hJefCCQXUFsboJ+rgpO
         4IAJV/uV385HlAz44v9Dmf/efh2p9EeuJfff4nK1GzrfzCq+UPBgL3gSD1f5g6No3bR/
         fzsQ8VV84vS21x41iTArxxTLYfbfzF40QqOmtc8kUG2COqWv4467nZOTpQ1b+hW29N3s
         N6pEfxeX93OTIQnT4FviUZ6Xr90GEJ+YPIEks4RiI0w/yMFsMgnZAJ+ftswQymCr0fXn
         8zAE8RdJ23hX7MlGBO21YiB/ZKaUbHmu6J1ozWQ8BpFGig33opFyv2+cKl5YNjWw4dk8
         im3A==
X-Forwarded-Encrypted: i=1; AL+hErGOY286PRXCXkANuNIYUygrjxbLPKPD0gPurxdF8je0DHmBKq43RJWsy4mUZxzzkmUEOol7FpVnIsbyOlxO@vger.kernel.org
X-Gm-Message-State: APuU4Z+UdlbwPei2j1BLJI7cQLK3VfG+g/fUkNxCpO19FQs/2npY9I6J
	lhOX/01tBivevIPkv/IeFlPu17wwBLlD/dMiTrGHE9ASo33hBfX4/avIhMW8iDVcdQkuhHINBkh
	QYOs2CVnTZW0N2/80tAW6zErj7Iw3M/oQveUGKhA5PODZYw5rm44dcglokd1j8QoCNoAp
X-Gm-Gg: AZFdTZfMMHiQJUbvbVME8KqqdWKMjJUKswb3pFezGi5l8RJUlc2zLTv5UTjdgrLFhph
	RkVDz030vi2E19fzvDID2n1QkcuLt3pXD6nl00qSOz9seqBfoCLJYX3lYkDQc/VyACBFwNwzFfb
	GxedxjUKIcQjGXKVvIKZ4cg5YXwlkiGld9kcLtzIlQELo4YGS4ZJb2TWO4IwDKvSgM1WocAK+F4
	imxbPIqCEr+c5h0TN/sy8/fkEiG/dt+c61Gu6O9XtNZw6/k6Rvc4QgVZnU7FHbrVbmXowUfonQc
	+geYzeGAugG+wLdbXQos6ZeZ2PJP8Xk7jwk6AfryM3a9/02clwTI9MJUiaZhe1H/C3Bpfc2nbWF
	GMylTaFSejjk/UnQTEWfcP8K7Ge9ryD/yoKDlGTo1atUG05K0qxQ6QBdL/GJslG0f
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id af79cd13be357-949bac7665amr5789570385a.73.1796073823612;
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
X-Received: by 2002:a05:620a:454c:b0:93e:c12c:fbcd with SMTP id af79cd13be357-949bac7665amr5789564085a.73.1796073823064;
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v3 18/24] ASoC: qcom: audioreach: add live speaker temperature (T0) readback
Date: Mon, 30 Nov 2026 21:22:52 +0000
Message-ID: <20261130212258.7376-19-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de960 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: RTRpsbodwTf2_ivmb6kslUZzeZ27Rbb2
X-Proofpoint-GUID: RTRpsbodwTf2_ivmb6kslUZzeZ27Rbb2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/sMsQ+UHBbE3
 PvnVt30iQSF71LzHkPmjOtCrZiNm05fZrE59HljlAwQhErKoNiootDiirqfcR2qlX91ymSAxhc6
 mEeYQK80pGH1pZP2hXizbxveg0qkyrk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9cUp1xRBYNel
 ZF3nVYgFL9tYJqT+NgfZEOsD0b7SN62vu8SylndP1GFrqw2GOtm1ORO63U5U6EEstMpc/gDBygi
 lbdcr0U6Xvt1zP+isk9ETHp2s8O0ktRxHITtGdY0KTI+8GPXJbJeJr5t50FC0iaQeo6R+LwiDZa
 EwURcr/+7BzWlJUCi57A1QjH/0xXJWKB7U/7Vezzy/Z7gE+rIajtcooKBWgUdwV9gPpn9lkFTpK
 fbTGk4+Z1dwy2vVgGjgQURYU/Dcs8op7KP5X/IhT+M1qpaluuAsKQQMZSXgt7XkB/xJYYnypvFd
 XQ1MTfCv+7vzl7ORntHVHOuSgysFPmOVLU09n1vRzLT5Wxptgsz1JcECtsl5s5zj13vRxF550ZC
 Dcmy3+fRD0uTvf/IM4yrqoao/x1mIMkjK5eh/duboSfnkubHjmEkEO4ipYPoRlDkYNYsX7LOnoH
 SDK9D3GTHOhmGh37lSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
index 97d8585a287b..789f9fc3c979 100644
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
@@ -1605,6 +1614,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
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
@@ -1670,6 +1723,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	unsigned int i;
@@ -1730,12 +1784,20 @@ void audioreach_vi_calibration_event(struct device *dev,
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
index 713bf3ba5b6f..fb3f2f61e2b1 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -8,6 +8,7 @@
 #include <sound/soc.h>
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1137,6 +1138,10 @@ u32 audioreach_get_sp_operation_mode(void);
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
index 09d10b005e64..731828fa7d95 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 
 #define DRV_NAME "q6apm-dai"
@@ -1322,8 +1323,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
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
index c07a27bdd3a2..0e28c68c735d 100644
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

