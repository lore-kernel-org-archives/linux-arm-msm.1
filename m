Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408251;
	b=mN93d4e/tAq99BySOme3VYnDytkfZ+XR2La5oRlL4fGCXw0jzEl3mL20mBp1xAcVkuHt
	 TH0ux/q9KqBBYHWN1i6RAa0AvFuN/Dsva23tOLMxJ+Gd/J2b43bXrH+9dgiwiKti4iksj
	 OooR1T3l8td7L9IRvUDr0ch7p60rSdzyOLbc+q/lPxsgASQP+CxiQ1c97Ca0IUoUe1tY9
	 8wCVj5s1UBQ76Lww579m2KoG2q1ZoY4gJ2fpnkS5Xz/MT2ZPgb6I/fj4F2dSQvN3C5Rb0
	 0h6dC+SPRQUEWymteDx5cjWHjRhOtuiX3gc41FnARCDawnDFqlEnNQo3R8JpyD8eotw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
	b=Lny9YTbVNZOmT9z7mM0ZhSP4xmVKyWaqMlxZ/+ZVIBDp+oNoCYiG6CXwU9QlJqQnFpIL
	 LgOIcFT2uPnJOI7U6S/9P0laXeR3D7p08SpzxEjV7iHvPR5ZeLoTLkzp033ob2UNblt8V
	 gbH16xHTAwU9gNv8P7sGi18TdFUPnTclMoJaS3Qon7/1DdXpx+FyKJcrKp4m8/l17C9+v
	 jFyM2ISyp6KGIW0E76b0AbTzm2qoepP5jllp+OgrJaj/5kMK8Td94u8qaCY+Hl4C72n1J
	 hpLhLkzH2ejDa2sy+VyQm8rcKT2fArMYLP9DcRp4zGcgjEAntGprRrZMPFfuwcJL4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kZ/gjnj4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asLYDacS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5969460A5BC2
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5969460A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZ/gjnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asLYDacS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hs2h2027028
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=//U4gZfnHR6
	PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=; b=kZ/gjnj4O3IT7au4CeSWd8F389Z
	hPaLLGZfbGfCvuGqLKuafoHEUyJh5t94nN0c9dWC6U5wYJSQ0rWkTq+0asUNkPL1
	ON8DVVTGvXkgtrA4JuHeo5tkkbhah102RJhfZfQzaxArWHg7L4Y6wgfmRFkTlx76
	rBfcjMIZCXFSY1m+PEja7OiMFkHzlH/HMoEwEg0VDulSEqS8NNacHmH1RpG32tW+
	RZSaMxvC0qqtQLCJdPD+fZgkxwWBbXcfSiulPBgB/1C8DTk+LOKGU23ewdO6zcWl
	VM7yW/IwkSgMdNynTeDZJ2Gb5q/d+A1A3bllJA4wdVxcOlzYvK0ThW02YOw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db11133c3aso1399230137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408250; x=1798013050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=asLYDacS+/HV836bcfhWRTVomgFkjsR0DrV3ASQrpPwZs78nZuuPeTyBtewjCrOuZ1
         4HTbq84l/vbQMtdCoRIpMpEbaP3GQIyo4TXmpC8ofBGTlobg4JF2m3DkfMLFwWY9ayFW
         yH5HaBvOJxFGN50UedXS0jtj8shA56ys3Qg+PZQ1YGlgiStYGQYhLJ7PQFqHB+Yp8yXQ
         a5zzDGaqEMezFPywADrmHndOVpXeF+GJkMJZ10zLwfUXDnxCd/CUuTzMdEWlJXpgq+sn
         X/chjedfNUZUKZu6xLGRvD98cJlSuV65qLbGkkSZX9QnuP4v/XkNOyjkct1fnw0362oj
         DQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408250; x=1798013050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=kJUC4cVdFhnsphHnc+05W9lVKrULE5bG6baVukf8R04PW6xfHdcYhq6IOHybC80fO5
         23bFdsXwcaxU0f/EvwSrEgDpv++5fksGT1f8WxDZTElyv3ae5NGaOAZK2dLiM8e7V/qb
         q+9iehOpHZXQLZYD82/gVEcDoj11uT8hKdE38dDMWprN2Vu5ezq7fYH6lGyAkx5Lf2WM
         DzoSi31sHV4uh4Ur4pB9CyH9MGQI8MOjIu4kwl2n+yQA1KegWGaDY2oy9Iaxm5gn1Rlx
         Evj3zhLeYzrkGdON6jQyjzL3kV/CezI01qTBJQHM96IjNil+xroHooqJwb+XRLP4vbrg
         X4yA==
X-Forwarded-Encrypted: i=1; AL+hErE4wdjNIE6uFva3zpr1RbDm8QIh2+1fAuogoWLr5CxQuBtrEpo/GMdmuEzgrnGhDjzNSQkwScFqFjQymoca@vger.kernel.org
X-Gm-Message-State: AB4q+uHKTZ4FnLg9wdpgu9qkI2kwl9p7GU87jTQ7a4OeOMvd2jNfhESg
	0WZYrpFBgwCp+bKMc84oy3t3WotN6xDcelLbr/NaLFx+wLfzFTAfIuJemfAIjNXC1C9xHpw20lT
	tSNr7PEoQBtl7Tl8/R01MTvtqybLukUjG8+2+r1IqURUzW9QmVBOJftUDt+fxGmnWBOxH
X-Gm-Gg: AZFdTZfuZUQWDO+G+V58pi/SivSFLQuhMriarZif2uSh/McZd4krvT3KREWAhGq+cy6
	T+PQ+BuGlU5v3h4Ys1hVR7TV95V5Q0z/Imzg4Hq2RlNv6k8D8UMeRA71wAkyPUuTE3DWXSWCw6s
	AgJyLcsmDCheEIx6KJjxesjDDQqe5MlZ234hEs0nbR1cNg73XFVMYRpum3FNPiwZ6GKQmVblxE0
	uBHl0NXOZBEYZfXsJ1rjx0W4fu6x7WMhz9zOIF3fEjI/yarYFJhvhGbFUlZod59Du5C/oB2I5dB
	gBdRcrxOrhAT48IBTIpnoHoJA7z4PJDlpqZfkXEHm5BWDGPxCfeW0OrRdvNlIp/oIKGn3e7Qkii
	6EKH+WgOrEGV0qIzjjVYWBvwZffkexW3xVncYvGfBfh9anMBb0Ie+tWGWzjPNS4fC0hVoaaRXCR
	U=
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008226137.22.1797408249555;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008209137.22.1797408249124;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:08 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 17/25] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Wed, 16 Dec 2026 08:03:15 +0000
Message-ID: <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXw3SxR8CiS5H0
 zZDXo3ZMDRGkNgt83uAIYeV4eNHfRk0TVRc/kiTwWRE3ZUACJ9rBelEs611soxRbLAbJsoDGkk/
 v5PEH0hYoRx4jUOARaqItYFoaZWaD24=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX0LazNmFxbazX
 zHdewpPRZVJMYhIxGvceuSmd7z5Bfo0/rmmVxmQh4CwbAokeiWwGvyGsmGtEFPfdV4RnfAR21YE
 kllIe9zTFRFTUbm8/fG1jgzxivWQIeYJv9E7a9W5X/RHqwpKUGXdLfalN2d8u8PpqQske4Nq35w
 2wSFSHEqNcgIX2jE2s07Pj/JYQZet8owXHNgHMBxx2t2XBC3EKVDFMinuuYNQsvcDPSHdYlZ4of
 Fmua5kpAgNiMNizMoZ0k2mfuwKeGAICw7Jo+lTs0TaSvzRIbDLbzAXVnangCAOh90M72tUzEBwr
 ileUtWBubUAlujCB/XOHNLvBXvvCGJkCxsXtbuz+let9A1dzKP71Fs2yCbt/RKa22W2ux/Vr/Tr
 Coik+4hlb64EUl/nbscTHmRmqqEcE0tR5oDR31K3tayX+zxkfizmKLxJ7M9X7KF5VeWdePvQ4nR
 RWKA4+LW9RuJ6i8jKyg==
X-Proofpoint-ORIG-GUID: G9L9laIZtRVsu_3h6IizlmQu3ehqhv8P
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245fa cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=tGMcDJELFufbX9-zSLsA:9 a=gYDTvv6II1OnSo0itH1n:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-GUID: G9L9laIZtRVsu_3h6IizlmQu3ehqhv8P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 85 ++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 3b5485d0f53a..38f1bfd751a0 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1474,6 +1474,56 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1514,6 +1564,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1525,14 +1576,38 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	switch (le32_to_cpu(hdr->ops.get)) {
 	case SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		ret = audioreach_control_load_mix(scomp, scontrol, kc, hdr);
 		break;
 	case SND_SOC_AR_TPLG_VOL_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_ENUM)
+			goto type_mismatch;
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		/*
+		 * Read-only status: enter Calibration via the
+		 * "Speaker Protection Calibrate" trigger instead, so a stale
+		 * alsactl state file cannot flip the DSP into Calibration.
+		 */
+		kc->access = SNDRV_CTL_ELEM_ACCESS_READ |
+			     SNDRV_CTL_ELEM_ACCESS_VOLATILE;
+		kc->put = NULL;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1542,6 +1617,12 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	dobj->private = scontrol;
 	return ret;
+
+type_mismatch:
+	dev_warn(scomp->dev, "control ops id %d does not match tplg type %d\n",
+		 le32_to_cpu(hdr->ops.get), le32_to_cpu(hdr->type));
+	kfree(scontrol);
+	return -EINVAL;
 }
 
 static int audioreach_control_unload(struct snd_soc_component *scomp,
@@ -1559,6 +1640,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		NULL, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

