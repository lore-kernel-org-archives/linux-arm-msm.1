Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129313;
	b=O1tKUS61fkrMHXzfgaqcmG0s2XOOrLRF/Zh1N4u51Aomzq00e9g9+BHeJVbM0HGiQLYk
	 GM1emlbb62r/Oyuea8tjZE68j+NdI1WUpDxx+4b15bpbDpVuIqOdLpg23wMjZRGsP/3Qc
	 2T9Uh+xks5IC/A7vTiby8gVZwG/7QXpA3Elt8rf+cc8XtStdPm16HSr1i0gnoJ+io3QPx
	 7HJahJxjb/CwYEEYdTPb+XBro8QWp1tMqONKRdFyrAY0mqCDexOxRlu9d7ewwcxAS33Bc
	 o33f/WAisdNg3nOaNb8qcd2JoNZjnsrAiV6k+3oqQahkM5QblJnksinodeUu4d7HL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
	b=lBXvcqh9unfAMARCAsINx4v6no8jxEohbMhs1nmPRADz1CRzfc1j/hKY0GErqpbQ8yIG
	 USaqILjigjeE8Jq+5d0PJflwhhbHB2wD1VLhCJqXwixzx3dEyWM2AL0AArxrzFvGhHUkN
	 /OW8THXOWtaV4V87a9bX6JEseYE19j32GO3hvdvoqrlJxYB0OGzI4OE1kV6FJuo2i4B42
	 uE55mCWMB7oDT4Vh9zql7PnuY0PaO7qNanE0kX5yMtkYyRWQU6kbYITb6e6dDNLPKc2Me
	 Ng8TqnkF7dSodTLe0ecWy6M3sw1BlPI3T3yfXBj97dipTEyVefT/Q3jkqfm95Dz6tUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B7E606BBD3
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B7E606BBD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EKRVxCXG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOSLRFh0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAZ3455634
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KPql1Y/uLju
	b4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=; b=EKRVxCXG3FXY7vnzvNGcb1UKfNw
	CdFjrO3ZoKrVKjBzc2vofEaDKgup03dj1NquaI83PnQDj43QUQhzFzTfRI8HM94r
	ZKhbCbFWpyF4QN/UssIXDUs/YL0KJ6/2E8EPsEk01vVd47kdyTvIiTMt7ElSpr76
	Zex2EGCK4djprIRMOvsotc6v0ggf2I6aSoWp6dMWDhqtb00sN3NexuRve++bSgAO
	3StN4x4CCRIVIiwnQVHnqcXJZ5xhJ9KAYzWJC2x11Gfcptgy6co5jXCh6/Pb6aLw
	6iZGJxmkNYqEh5bbZlW2qiQSrHkuz4Gd8adGSgQg4E5VUCAYuCF9r+y24ww==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1us9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:32 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so1364264185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129312; x=1796734112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=FOSLRFh0vuOC6FozK8QR/lruVqClLCcuq+rNw8S5cV886vqAnmwjOCpVqT/8Up/f5p
         qiPllVbfPj0KKm4fpI8X9yXPPpO1AY2FREGxACY+GnlsW5WMckllFdXlvK9QBerFPmTy
         YD94jVynUQBSbH/5oiIW0KzeiqxD3VNrODTnpcoHGDkiThSYU+ZdKZMNAw7+mAnie67e
         FhQRCeg8t1pybnVjcM24/b3a9Nd/3533R4S3tMOxdPDoLzqYsii18zwCnO4UQBvLlv2J
         eJikkBa7hDWIwkUx5bVf/GIR0fUGHYwrKD/MjdzpyLGFDJOsjMWND7f/ExVawLxXao+t
         laaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129312; x=1796734112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPql1Y/uLjub4qUnzQs7ehqll5Axn1wQ8vxULh/MEYU=;
        b=XOwt1PgfGVK6+bv71EfXZe4qqDC++R1UMTgSEXuuNQ6IESdLXAr7RPVGEW/vTM9Wk+
         Uq9ws3J/Za/clr/TIB3Ro7YTuJfcTWHQTR3WPqZ+Cuo1hnQMFyco0hXvyEd768va0lAA
         q1lyIJZHIh1z7i9+v0Y79eiyu1f170X5wXkcQqs/3qyiiYTHb1yNk6kwCdD7Vz8cNQb+
         bwPffjKa+cx6iEQf95kgd3fMNDuWTy1Oc+amO8CShUkqhipQJnxy3UIH/Dp1NnjnVOeD
         OjeRuywsjhlfoL3xDx3gm92cAACol4OOzMF8kp/SIODrgFDattbs7oNw+Wj91wnfXyZL
         z8dg==
X-Forwarded-Encrypted: i=1; AL+hErFuYetzVO2m63teFm4DarN4ZPtb+C7K21UicuhyF1nPOIuCR2lfNWSvxCJ5rbZAaf8jdLjKXm5lLT+68ozG@vger.kernel.org
X-Gm-Message-State: APuU4Z/K//Ut67XfpiJ3HP5TEpnQ8rq9r20JnIinFMu2ZrCdAjDmKd8A
	N9Rm+XKWrko0QpVPmUPeGXLJTmbnOL7CCATcqiy5TDWgqY3lp6ht86Vne4LiezofN73SS+dmpml
	NvpmP9BZbi6JmQ5GH58oJPgCxGqxwjdLfMhvhBHZVsUUjIK5nwhY8A67mhTUbLOWBHbAw
X-Gm-Gg: AZFdTZc2Iy9FcBPxdqc/rxsx+dSCyN/noLhEkXSBYZ689WPkn7nvGNspXZuKh2hMGfy
	I6IbDyiLU/boo/LD3bAALfkKFWJTwbGMRm7aNhYVhmffgj3i8biP+aAOKXnmDGn3LXoRaIxQ8EU
	OB0jZlcKext5yumZHTGlmILgJyCPkuJwtdud8sNyJuxR4VeW/mA87e2lKlM55dol/jTNgh9Ala2
	vety3Odqo7SXxC1e4eCHInoRqEfyVeOzK9u/oUDz1U7F1vX4zQQnQYzog3Py8txgpnJ8GpWCX9t
	5U4LwbRsUbuMN05b0ogw/eO1J3iWheolr6dofRwDseo0ixsyZ+6IcCvJ+2gP4wkzvvWC3Rx4baM
	IbjPBpjKAwKKA331JlU1OASS828DjM0602G/wAgYWItOCSaA39Z+GG3MmeBEesavS
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440083885a.35.1796129311792;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
X-Received: by 2002:a05:620a:46ac:b0:944:3c5:ffd8 with SMTP id af79cd13be357-949ba9f610emr7440079085a.35.1796129311281;
        Tue, 01 Dec 2026 04:48:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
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
Subject: [PATCH v4 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Tue,  1 Dec 2026 12:47:46 +0000
Message-ID: <20261201124753.196748-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: iJ8SAmDUIAyps6-VvkOWQTEZXWs53Pto
X-Proofpoint-GUID: iJ8SAmDUIAyps6-VvkOWQTEZXWs53Pto
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8CjLBsOjOJyE
 pZN4g3VjV081Duz11FdOxD+Iw07mU1BN3xMgOUcp+7pYBAciQjge0UD9rcjt2GuwnIMxRMIu8qV
 GgeACsZbzIFyEbIOVGnkZCGwaGZyAko=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX+iTFOTsl8oPv
 L+1NO5RDDup9pdkhMH0DDM5WPuIV1ou9NWpwOXdak3rQYsspNBqD6JozMiiT9Z4xKft3b3PuG4h
 IgPZcmF/U8wbMcOGtnc8rHnMOYSP7PJ19/HKABFNb0uD55TZ7njf11dNK84JfaAP+HIsYuSr5kR
 uwBlHGktsjHk6tSVyyaipF2LfcqXTcOSfytQuurpLogi9A+fBajrrHJrBTomEoBP+6JAPkBkOWD
 GBhTdSM11qjwAIGARg0Aa0f9FqzOKNkrwtOSXijyVNh9g76fli8wND5JD2n2o86Xr/7U4mWiS4f
 kiYz34DaoNAuzrhEfcwCmYLfpQGZ0iOBV1EOG0rCBDD5sxptMTyro568DcwXVIMcHIpusmhXVlp
 Le1AaRrlUO8y+Mm7EBnx9ZkY4gR7hJ9B75TO8SI/CKukjWsvO0fJl2ugYtJyu3AVG4hMNw4oroC
 on1TnxofdaYf0pKU7gw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec220 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 2c1ff8e65b67..42e542f30591 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2058,12 +2058,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

