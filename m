Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408253;
	b=dTyHXO8mUYepYk+trDf+6o12WtdB//RoF2jBrHO9dZsv+6V8SPMHJHf4GLXWCAIMxh7x
	 h7hgis3t1NyupRy+QZasJ+GoQjPASdfb6khKpf7Vk+noBgFbWn/xepqfGTCvT9qRrD7/Y
	 xWotmCyVcw7IHbAf14JOfQeOaDMm5WQd3QDhtlV6goCcEuzX32rtTKFKXBZfD3x56YgPI
	 Imipr+TaHxPV2emcuB6dErCGLxteTww1aDVj2Bdgx1DY0yXs+T2eUX50m/yKB9UC/U2hx
	 BGyR2DZgKfhWlHDM0wnMuhy2yjQOMrO66tfubEcSEAcTC7fxgymH8M5JtwAnSBRX64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
	b=DD7skMzrTZsL4XrXYwhr795V/kwb7jbcUdQS6kgb0dMdj8dG2t4kj7MUwiMRAuiJEqJI
	 bMKVPxDbVMy+DPylIpe17O1nMaRicZcrzuUQD//WU5WuFxcFs1vqqp1OiWeA7Ed0dKAFo
	 IZiLjqZE237UwC5ysvDWGY0NkWZmBOgB69J3uevjIbRSyxX/sLmrfGPvTTXagITKtRr52
	 IukIFbrOVGj30silW+qkYJgpH3hwtUnowj344w4ZJ3J0DpIkOU/XXtGgpg1+UnMJ+FLML
	 Mtyou+wJUQbQ+ZjnoJ5vXqc13oxfblFAhze78i9e2mIcyXbAhPYlB5D4/7V2zJsPYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sce9ULv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D533D606A697
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D533D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sce9ULv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwtPH6FO
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7Nr2n1573699
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bRkTMard21b
	7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=; b=Sce9ULv/vOS1Ot5tZx+G+RI4Q9C
	pjpDf6xsWHVnv6xkGdnRbvbGnMEx1fbygDFeaKZsMpNq2mb5sRsDj38us86Q69HB
	vG5Eq5r2aQkHdQ0VcbLhuS2paU1gblCxKZRQl5FCcoZrO2plClYx4yFzCauCzq1V
	cYKjRcJdc54LeZN0+5DYlLm4ZA3wNHWQd613ifG2O7bESueMOUeA9yPJaGo3DyCA
	imD2GGSddKT5+yWzmt5r7iPhOUdbkBui9rLcis1HiGBbN2nHHQ96tnuy6G2IBdDk
	3/MpM/j9vVOOqAl96xY4ib6y7Jdw5Ec/BPTerNdb/CDFsHb3AOOttNTH5Ig==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8upc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:11 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db14347e15so159418137.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408251; x=1798013051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=LwtPH6FOijswDCKtBwKscesIaMWE94if5og7FZ58bDpiudW8tvoXJtWI63p4Pa+b4y
         wQlqnCoUkxNDw8dQ0NXlyZ5J0fCnQ6tUlxtFzECdHJuOlYUcGi0OUdB4gi2zJPZOsI2+
         3mlMlc1Fz2jmP5yg5gbnwhAPImXpznEKdNfoC5yYU7N2M1uLaDA5MIqjk4Kzd80kEEEu
         p0IeMiq0V622F6zFX/LmbjVx0Uq14MQpxGFYdUSo+MJok0k4ymHzPkDUeyKGeYYdjjO3
         it+RCRxZnl47WYMKOGkx9yxZ9EdMJPq7ZkpxqNsjH6iNTZqR88+xE4zH4GpmK97hbB/M
         lJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408251; x=1798013051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRkTMard21b7b4oTakBYy2OS/YBSOeHvihe4l4dyqUE=;
        b=sHm3/mrlNGdI05g9W5LJXC8SrwMzyBGviFng54lEGer4kXBktZX2X0ngX3qzoeJ67a
         A2Dj6kEUbYgzwOYWRYv7dlNCwkbvTNSHbHkbS4q0xPITweDERgHyULR51NneW1K81K3y
         2ECQ1Ha619NW5xwvDwHaKDCX55JCLBSBRWQ8lwqQkG6GJ5w5Yf86Z3+yV08lV+OM+rqZ
         56URhQ0rKqbTFzgnxmi8DaKE3VKDMvFsH96ZDY9ZIwrE+vxXkrhMWCcV9VrfumC+SBzl
         xUUagzwbepbEsxcRwurMFVdc8ZICntoReDX5yKGOwHAbRCA5Anpq0xVVMBwJheVESLFi
         yaNA==
X-Forwarded-Encrypted: i=1; AL+hErGj54iVnQPnGUmu+p0+Ba6NH6PB2S3fn6LydcGCIi5YpKQNM2kyRDg5valx2vxcHftk8PKiIfXRsSA8PEVE@vger.kernel.org
X-Gm-Message-State: AB4q+uFcWZiD0Gp1guEVT87HEXeY+y2fbbVmT3qQx1HyoNsLWcILxsC+
	A483ROfDIKYbmGSaTW5CI3QtP8PGGHGCowxfCAfeAKcjU0S83XT+ei939qtZOK+HydagDOQR+0e
	aD+qkgWGZpPXMrNa5H/6+foi3MRx08RhH3SpVO25zZkavIad/0d0eRuZb5Z84KskwaUcn
X-Gm-Gg: AZFdTZdoqvbO093Sfnrd4OErjzC34DzgiPjA56fT134dlHi7VzYjbO/bjY09I3ZIqmy
	Lwj/O8z0t8wiY0/5FBANyzt9R5Zs7ViQgnZtbj1PadV5e9IkCF1qQb8scFFlhsbMjUOqRgLcKDm
	9wVKqmY+n9J1U7Q+kTaGBoRgYKbu6eCrMPGS7vqZdouxo2yv6vGDIZM4/o1QwGT21SCH15gXy31
	yEKYJnAtB3G2O1U4L6RcL237JlXdszwFD4Z5aRMiIYjxQ6xZzfd0N98sf7U7YUTbSlhr9/J629l
	H6JM36Im7mZxJIsgd7u+bZpgx0hv+IbdBIKoq9E3L5ruG0OEDSIzn6hh0jy7uSUsJ4GHunIULpA
	2Qv/GPWq2P8NA9Zh9pRPmaCSpuTqP9aSW+rPh4UNjYia3yXo+2ics1Y4u1pBf6qpkJLGQOURlZK
	g=
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426483137.23.1797408250939;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
X-Received: by 2002:a05:6102:2c0f:b0:7db:75dc:714c with SMTP id ada2fe7eead31-7dbd25a3607mr426466137.23.1797408250502;
        Wed, 16 Dec 2026 00:04:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 18/25] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Wed, 16 Dec 2026 08:03:16 +0000
Message-ID: <20261216080323.19893-19-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245fb cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: adPHi5U-pkiLb8VjgpyCTA3cfE9OFqVG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7BrnsyQRWHG5
 dPYQnJwQraNhklle7SbvDeJhGywWJ6AcYSoudF1JUrlK9CDWc7/wuo82KDO9W0HbPHDybkjB5l/
 fUrDPSBsVO3Eg9LzaScadVrhY+u8pj0=
X-Proofpoint-ORIG-GUID: adPHi5U-pkiLb8VjgpyCTA3cfE9OFqVG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9W+xX62sfVpw
 s79EqypHk6g+bM7N+yhuAlPQ86fTF61w7qMqAOYa4WJALeyfqTnT87CVdLw1TYK5KW5LeibTt7A
 eGGAdmManzOS5fIhZYrrsdh1Pib5DHZ2QzrsXmBpGaWgpNJuif3kLx+mEp7oAs0YO/zuQrbH4Lj
 qwHhddDcrCCYa0gIbJ9kvlOyE1GEw4KBPBsc5ewloUxN0boV2h+cpp3kkcKDhDFBevcHIg6OOh1
 EOD+xxRlxLbwX0N/JLzmt1q/evkKXcJxOvoFW59hpHNRIAgiWDxUuIQqeYlmW/kSHpqoz73NEoE
 ypvxAYiurKoWFIEURZfwJx/awuW5x/QiwMCX40PlMC+XWriCIgPs7qm59E2/PErrKEm/AmD7XEy
 TQ35gKAXX5rBk4lQ1+gcB6N9bFY25k3uRK02RZsz686Q00/4zy7EybbrVdx8ryv5i6mG5KAtEp9
 g+OXXuEcVLMbeic4Z2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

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
index 19cbb6098fe3..ce6e807079af 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2162,12 +2162,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

