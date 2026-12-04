Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383910;
	b=zhEzE7JGsBfrQ+NbEGzkktJdB2kRU3ey3IEpzIiFtJHpPT6S1DLy4SbS3WyfRDWeY9VH
	 BaP1CXye4bOvSD0e6ASbfmHlvYbFEuy5zVCNHL7toiHko/3bJMNkh5BV616kt9qkENPEZ
	 RkHzZbmrDInZ2bvOBtlvdKRwksUZho3450UZUXt9AFqOXzRjaIJUj+Jj3Dhu4xRXg4Nfg
	 rIgLJLCqyS407pW32drVEgQLkZ2GU8sZA7LC0LUd7eQBxuIuvTedmFZyjWJ8bhWpe9bwm
	 JRhO4EJpKWL0+BBHSmFEImwU2HRdc1ELJEGrV1omH9fyqkl0lBle302TyhA2l+8bwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
	b=JDwxPrlXz0jMKfD5yoo2eBAz/fbgZNkRqlLAq6F2ATMZ1IKwoO5LR1VowwqGRk7Ek7+9
	 qrC2h7pHUiBSovtCuTGdlmvbUt2dIgfjfhZP4cZyaV6UXLEdxLDZG0vQx3iWbtRObQsi1
	 ugPaKs/TEpJr25uYS2Zpq2AQzYsbCPIqWwbxnd3etnSc90gD/7wV+YXD8M6lx3+pCBpP8
	 vvzNhH4LU0XeAqb+jfwCSr1563jcdvnMWyf6LBEZKyfPmbHjeHnpOpEFVhZfDMtelG+0y
	 eteSWSJhc2Eafi7f7+NHIoQbEkyuB/D+a+AukUc8Up/23ezQtGXVmSq7MCf5R75dIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11ECF60A6F5E
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11ECF60A6F5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkSYNJTc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BICn72861521
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qh4t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so502479241.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383908; x=1796988708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=KkSYNJTcR2DE2iVSiKFc8mZkDLuPWBha5uMY/x2FOHchQ/LstiaAcP0WUKT2YdT5Qr
         7VJ2qPrD5DwosabdH9Vvsib83LDFryzRy9pUz9d7wuLHilsPIXIO2UuYCMifsBfeoB4Z
         OF4IbAXl8+Dz7Oxiy/ybZ0OrZ4cdNqcIOhw67wjNV4jaquVBlLhXFoJdzgLCZelfRq1Q
         6bCLN7qAGPkrKF51344uxKfUqJ1u/M40zB0IXShbnZbtQPpLsk2VRLG0KRykh2lmW0s9
         Hzfi8AZoe2cGJqqukx/0jrxxgkVh0JkZoejSkf9CsadxHu2r8kMT1BwLiAQBPLif26bq
         khWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383908; x=1796988708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=uf+aYq+1pLvu6ORdaigW+8Azn5gRfZK0jsUa4NK32enLu56I3GOc1HpkCKFW6PXn/p
         V0ZVE9VOlWkIIAcH/km59jPfvzqYvu3XQSmfTrqH8QmjWv6Gd3HyqpdW36TawqR5lO2n
         WBGJVsXzUOXl5Vdkn4dKH8CsgOH4ssthGKTAJopWvgIbE9ZPEwINJth6JJP6wVkA9gG/
         wtJnWxxe0+Ha8vMzVOr7C8HoPXiaH7hp5OGd/61C18AkQrIKD6E50l58RLGYYlIEQa/r
         DXJhXf155JPI+o5mvMNF0lnqLbTTIoH9nLhLRF6UlAIRDifCu7y0RnQgXUScJ8orFOxd
         2u5g==
X-Forwarded-Encrypted: i=1; AL+hErF6/sFGG1DiLc8eQbUpUmy9WWGA4fZJ1YRrVgMZYTRmZLAD9Wap24qMncMpiyo3iqN+uF8ydzOY03mvshJy@vger.kernel.org
X-Gm-Message-State: APuU4Z9vmkGTEeRUmDm6TiJxUWsgQHW3YurBI+TDiSWG9I0QP/RKdgI5
	UbaZz6kC03skvnIpvNCiIuVPvASfJSUaII2KtUtx3lcF/sOIB9BuVchnzztmdFMnByUIItP+HNH
	fMo/cWEEyKXHlzSXJmyBo1vXX4fASmPTbdRvPy6OaJXwtZA7zvmtujqTWossbBVfaREVl
X-Gm-Gg: AZFdTZcpO4evEn3g7GWVyeWvCq/j8n1jMImt5EreV3iaR9ByX/8RI5KRNWyN7XWP57g
	jtvvSSoJO3uXtlbDzo3giNq7y/2RbPtPsJiB7bB0EEds6YDYBiKyMGIxvazkpXxK+2pjCzda74T
	h8uN/zypNrjG08rZUYCZdhrvHI4g4QGMh0cdDtqVkhuWz+ekjkdLyChKqpXjkxcxNtkO2gEvaPv
	VVc65yKVV9P7GUyWM0/OjEWQdcW2WoSdJNwpkEvRU5QtYBdXwl9CrOjEWD38YRUrdN47BoSQTei
	RW45Au/dc0l8k+4NQZoXVr9CFHIbH3YGUJ3Qr82cBqibJiAwVhBRzWI3WQjc7KO1BvW0d6iLH9Y
	oxfSm+V5pIq5Do8keWYeVRkxviYMC/sbksJPd9ntqiByDGyZvEfvDezO4bQPucfe1
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387664137.16.1796383908481;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4VyJwGygM5rd
 nDT/AqewciHzIgir4cct1EcidrOJjiXPY3T0D58rfNKsYTI0bH0kqJEGqkuFtkTuX4sKeFRnBrY
 c2EjbmpxhC09sG2WFqGxWj3nWMdzKiw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX7sqjz1/G7Zml
 m1+0HNOGLyzgn0EV5tIdSmlwHv2BhlGKuvrrS7HcQaATBeiQV9OKsiueNAq7w6cBok2Z8HEtNo6
 BDMohf9P6Gl5IslWVuvLR0WO7bCO9auUP6togKE/Ov0xLSg5CVa8AYVXeWC5DZpJE6uXX+hU8//
 y5+UNPUoQAeSw8onzPjZMgfuPVQi9U4d1TCsSFwTrBx4QsukDwQOnrdvXCeYxKlKety+3JcedAJ
 Gq7Q+Z+b7tyUp23en00/fiQTPzEkJIWC98IMj8fLJTRPMpZaBia2/pjT8czhKusoFyH5pzrhrdM
 qZabGKJij/+Wpy56uyx36pQBUNlvV35NLwxWCuDGl6I8wAGjs69DF9224hg7EVaUNVGLjB3CYso
 S5iqh922HIoFeZhyFhMiBkKqhSqa2SSWi8pbdWz6h3tq4s2bkYhn6xFPRDdeRpI4M347pdheo2P
 2LeJiv2N5DBTvhP81Vw==
X-Proofpoint-GUID: __FCA1vdAjQa97JDCt4U0jUDi6R8r3nH
X-Proofpoint-ORIG-GUID: __FCA1vdAjQa97JDCt4U0jUDi6R8r3nH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

