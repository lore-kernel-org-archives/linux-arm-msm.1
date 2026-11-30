Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073820;
	b=1N54om4417rEkSQgOgjevjwtdze7pYqO1zvMd4WGmrm27ymk/mX0fwP/41/qBLcHngDn
	 TmL9dCF8Nscmykxc5vReXWp0NTc1AAfn2TcX1mcPprqZeOwMGqM4CZrMtTg8Z2VKBZrl2
	 K4g1Tj0Cx6r8n26MBfTbjk4EOP9Ajdixt/cUWs0h47uInWrQ86oMdA4Sux8/2GnGKRM7M
	 VZ1Ps1b7Tt3T0DL5kW/9FooEAiIagIA9zKrBzpTjexgWWxmgvhL/D215bApi32X9Puj8a
	 dpXMBpsROFq+iBxTlQ/cEmCbFCrYl8tS9N9i1wz+Z+8lV2Sbsb0CaqWbyxXrJg6LAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xe9mNmGNVrgK7uWOt7PejiC56UqOuv9iVTxY26r7kf8=;
	b=yYEsLYLbfTDXD1qKMIcX/tHX8EC2Ss+FDOuqH+gfyl28sCwiI4hWtVtI+HfEhEpbKXnT
	 E/KLHkE5cRjVv+Zopkrr5Pik9oFuhEHjo7iUZaqD80bz/7a2A3XSuktwl4jt+DEB2TdbG
	 rrB7ffr9X1DCwu2pPEi4LEaGH/LQeQGS4D7kKr3Dp9EecxAjB8a3PphoXfNH92i8JFf0T
	 WQqyNzJc9Rh+5c2oCTPxh0Fob6K8NCwh+kyPbqw0IPIJFkUn4bQZeg6pbf69gk3EAbLLd
	 BkoMiUAQeoZUnye4ivJEeci063MArJvnrhcBiEsatVAPDUKv1mp++YbDABkihfk2hcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h5kBgzxV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7iw7grP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFDE606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFDE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h5kBgzxV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7iw7grP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwP1n3812008
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xe9mNmGNVrg
	K7uWOt7PejiC56UqOuv9iVTxY26r7kf8=; b=h5kBgzxVuLNV5G1urf2A+8n24Au
	KCgHySglBjKKgUUsIeBN9/6YPF12Ssa9v6UDZ5LTI0oZYlxnklln9QS/YoFcnovs
	luO4XByGU85VqRxxrmjGQ1PEXmPr/nAt2itaW81YHBUJhoWh0+hq/9km6/QPVcmJ
	MRXrQ5/l6WypBVxHkzg+pbYkMzGx83BuUrfEyt1QYihush7Jks+zxPD6NA4EK1FL
	+aW5OYJL9DVQNyJKHUAfNOymjlHE3g4Ej1wtiTkJX7qcKIChfTJYf2CRQFsoxUQz
	NCAg9NNl0Eh0AlSUVd/gAoeJVAwenGxJXm5/2Lcg+DaxKdBSUvTvk3xNorg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg2mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so195171085a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073819; x=1796678619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xe9mNmGNVrgK7uWOt7PejiC56UqOuv9iVTxY26r7kf8=;
        b=Z7iw7grPaqu88vE+VoImOCkqGDrD9YWKJbK7z9Bt5JWzhYEKsPGq1kepJRO7NvuTrO
         xXuLR5X8fTppU18naakIQzYV6iEbFjsi4aTSZu5XM57iR7VydGYL3nk6Ud/HnSdeXTau
         5MW/HI48rRNVoHC8s8ivbapnqf38X1wEp8gCG6MHsMx9ogyLkGPtUjxHKdHVDCQUCB5m
         P3pj8GTcYI49lBirTT0sdvUidKGB/6c1Dw4ia0Hp4vLR+aneNnr+8SQN2xC9NiReylPH
         RK082vWmDLszU9YhW8YPXr4L0UphsXLE6XAztNCCWph17dQ24yzF2lvybKnQG03Crp/o
         fnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073819; x=1796678619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xe9mNmGNVrgK7uWOt7PejiC56UqOuv9iVTxY26r7kf8=;
        b=v+J6hpOvjGQB151yvcQRZ69EAtnxqRJ1Lv0U6EFXIkiXg9s0K7UInt35bIMoUKjG8y
         82zQBnCeKuIT7nGDuMWeAk/2Kez6ByH/uyVP5AI74l+9E18S9WpzFx8lqvhSQ77XVzSI
         9d+6yaTQdZachKMskiz28yZ1JAMgKQtYqUvQYkszNejpidCPnarA1Kv095NLcFy2/hQF
         oD51EmvvVfyGCIcs9tF+bMni121wUTl5o+k5xryaGhwOxl4UOtFlwI0hDtB68RUhX12g
         pfiqqZ0Q82E1Dyjn94VepbTmivzLbil9PS+yPv5Nk6SJeEhOwwJ3pnDDZ0C7E8plR3nY
         iVsw==
X-Forwarded-Encrypted: i=1; AL+hErH9lX7R7uZVxWYtf2nzgM4rhUblVwFrfoNEmu9aTblqbOZP+dWHo4rn/nONTfDBLT672ZUcFFPfa0YfUWR2@vger.kernel.org
X-Gm-Message-State: APuU4Z8fhfC8Vjg3WQ+xmqfFrKz5B2XWwC+9VE7+giMI2DheXF4v4ZXr
	10eZ7+usNWnjl/VUH6hKmKEo+2Jfc5ITvvVkRABOJdRRuM/Zy0q/JMJtIwMZpKp7J0Lh2BTLJVu
	0YoEQlhwb1eOcgwI24/H+xq4usQU/uUcOuy9YnNFPEEDWt1YRFoBYZPbxEpJwBH2waSy5
X-Gm-Gg: AZFdTZeQ5rnk75UK3a4UToQhPUkn+0LGHF8iQ5Kouk2flgTftZ+h97FDIn1jaaZLtzf
	34bX1R+36ujlTLQ/Sgdd9QNbsRglVLXP2vfclyrI2XY5x+KPAPAQ9JHwSxHkR2tMlvmlOayWaPW
	6hlhmNcRJNeMWdLJRkvnnB9wp6jCNk2muTDIq8R7nYcHBUwG5M+c9iie4/BVa1i1AweP4X1RB+M
	gvOs5flK7HRkp2epWnPHB3PUpteZiizJZo/H90OfE6jOzrPKbxMTvYwx9HVeclAqoadDUEVmhX5
	ObpNnr6de11OCsnurosA/Ze6LinyehPt2bToKpJbEEKNz162+m03G8Xy/5m71YFs8QvHGdeYiXe
	Jvv7yOi8PXLD3RBjyKWizsa2FwenMEyCoZYdXhhy+szvQF2sQqPGHgns9vwJEge4w
X-Received: by 2002:a05:620a:a8d9:20b0:94a:86a:4968 with SMTP id af79cd13be357-94a086a4dc6mr2491676085a.24.1796073818654;
        Mon, 30 Nov 2026 13:23:38 -0800 (PST)
X-Received: by 2002:a05:620a:a8d9:20b0:94a:86a:4968 with SMTP id af79cd13be357-94a086a4dc6mr2491672585a.24.1796073818192;
        Mon, 30 Nov 2026 13:23:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:37 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Mon, 30 Nov 2026 21:22:50 +0000
Message-ID: <20261130212258.7376-17-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0de95b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=IoWCM6iH3mJn3m4BftBB:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8YWIrRXbZWgZ
 UJZSd0eHhewE978HxABwV4C2eBf/BxV9qvu6Iw1cXtqQmufiDkM8T6OvMXQNa2fZ9sXO0SNE8PI
 oFYzAr7MJCLIXFRy6FXL3royv3xyiI0=
X-Proofpoint-GUID: UBAIFImXc1WrzHQWJ4EWYeDzRtvN9r71
X-Proofpoint-ORIG-GUID: UBAIFImXc1WrzHQWJ4EWYeDzRtvN9r71
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+9LJjKqAaMgd
 3OMWFRZ+3lhlB3fwI35VFHvk/ZQFWhdKfi1mpnk0wAXJhthndMEkGkJ6lCiqrJITjVqljtUe4RD
 5vYTtSXqjDXxJc5bES72gcrtgcNY31NTS6XnJNro5SO5/vj+uLdlMQdTAVoq3yKY6CxoNeStEvp
 p1+Po4rt91odT08zwcplO1tnLEmY73bUojVPUlDO9pttnmlXm2WqzIso5BO/dLebNGPsOlWamda
 lNug8usKRlGZmTt7YdNyLAijPh7R6uEAcZYnBAKyZpOt2F/GHXDlwWImCwhQQNimE9FtDrlvIm8
 yrBd7NHDmZnEDacAW9tJpEnmlh6QiH4yWkyoh2Ha3rCmDzyvQnF2j2zBbqR1R2W2P6MUwIWiwP8
 5k/4Oa8QM0eweBL50Mtlmcfh//F0wbgY0SmO6yYMM51NO01764cGgWe6MVqghn6eFXH/bz7262j
 em7Iw4xxlts/+3S7WMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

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
index 5dd7f2c51d5c..c07a27bdd3a2 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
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
+/*
+ * "Speaker Protection Operation Mode" is read-only status.  Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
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
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

