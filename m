Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129306;
	b=tTo0HxOXhxhgArPe2XhEgln00VTogj1i6XAkOfZIjgeoGyOFGfaPv2rWyzX/ghg4QJFb
	 ntuhwEouYA2oo/XZ4ha3UWAZtG63C/h4/2xFoMFWWU9ePLxVVX40z1CiwEtPWIdHI5bK9
	 rmS/b0kqP6bDv4iXVG7HysBir+7ksXIOSPSUPS4xogK9/up6LA5pH/lObUoDLeH9RcZsM
	 3Fzq57DOzPMRRlrTFkrZsLeILaaFrGKnzFUcnvirk0KfPCdUJp7ZNI/8PMeDMKBNpekku
	 +E3RmY3sK+y5uA8cidfLopUx3PHrGV9cQC5u5tX7hqLIAiOa87b8lpFGITk0lvkZnhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=Bal5wdsKcYxbcQTcVsLV9jVJsAO0BuCgczSYDJIKW94Adv1g0+GBKKXeOa4fhTfuwhaj
	 GnwAMhvya9V1N71bQiA707ulXs9lTEM4jLYEYfJv2U2Cj2rPROuD3I5fJ8H5By6Zie60W
	 zoSmIufjx3zJxj+ICqnm/SjnuHxgIXNWX362mKoIgHDjAgqTb5KgdI1ElMpbbLgLCpsrs
	 CpOMbLpjoLDkc/qmdpx9NQvyAh8BI6SkMKinMGpHtwIgP3iGiY33893eatrr6FxzPMUIQ
	 QIWyGiFmSttOj2vxq8GVrwIK9SHDsyxww3Q7BhSjQlT6MS4KuFmJZkA9r8rJv8PPRlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8C260A383B
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8C260A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQDWj455694
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1uq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso252135485a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=hzP07qmEA4hSJ5cKBmHYdanvyBYzjU+7qlGO/Zn8QJtB2JZ/2idumaSfiS7NTUUqQ0
         k2GPCaNPCYHu7yHtl2D3RE8JBjetrJ493LYYuV6ysNsSLcfmjH7k9NcMbvQisPh6CDre
         mqU4/KnBoB42N8MgcNOV5rHJr8nJgI5o9SO7SODgSoDm4jnWA26U7TopxvTeZCfGBA9m
         IEMgAxv+nSpgfWgIsCmQVW/TzQ335qlXFXHsn7MjEpToND29QcP4Uvk/Nh9qkh+/JveM
         m/BWZr+HoWNUXhIDcdRpQGgqDsGCcTjoIzvFOPDNkKoKOAmV2DeM32/0qBkrvWY/PMeW
         jZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=UyCx9PhHcmG9/DlFSqNG4dIpbdCxRhQqKryxujnAwPEARCRObmhqZC69TF53AxUIIM
         G3yZ2rOdDZYECaWH1W9s4z4BzUMoEAtFkNb2I5+A/GD0KbACWjneKLXUsM4ElfvT+4JD
         tbiciAyU/uWJc72DLTmoaoI2IL68QH+hHIwIgGKQpBUWUWQDH7s2huldHaju//+bcDv4
         lOWVoh/bCue6eBqR98oxh6Irlci9NkCrRyWLvceszv4MVqB7PBmn2DdCb6R+oqTphLXp
         Eq769HHKXctYxfMFfLJB6vCpgP01Lfm5VQqs5qHDX3raoxUAzm7GKIwbCv4dBfTaRGPQ
         b/yA==
X-Forwarded-Encrypted: i=1; AL+hErHSuvIssOIvdeg7GNUritQGHOoHOTlKAM8ShBOKl6ncfqcRDN+3rHu1LQcvmB5NcNbRMRMEhS0y2voxwaWu@vger.kernel.org
X-Gm-Message-State: APuU4Z8BaJiLDxjDNkj6NDLs1A3xRCACRknBY0bMyda/VzO+hz3VM8Wv
	q4ndlLWLJvmNTQhPB7ARugIJ2Ktowti6DzgV2DGNIhWP8aRGCDi/cJzxa8iozu11He/WkLS50qm
	VfrVTgD2ohsg6mjzASv1kPsAQ/LFS2tEw0FwrfHYQSLmLb8DJ0vdAnjbEGERZ6NqPBIYY
X-Gm-Gg: AZFdTZddiuQrzGkubWUcOBZCf6dPoEJdOw/Cv0ljPPLWTraU7cV0BkD5QufrZFN25IX
	Mf2jMYpgGJ0Eq1OK1dzRr1CMYlAbVeZfzKEyqHZGLmJP2SyypPYIxJeh+/BzYcxiftTBuoZ1Sea
	ddnn/H1yLXFQaEWphPwRrWkTKm++AkkWmYLenM8mkwybSqBj1MMsNZI1H/G3TzsgLTIj6iuSNo+
	2XjHTNqriWrb6f7+AH/LLLxa7CNrSQL4edQpJVlC5084mjwQT1T4ailZySKi9il4O9aCmVnN/BC
	C2jWFaIRnf7jrKpgWZHzjn/+P6yRKGf3+64IENhrWptrRCc/sPsGtvgMUylQO3a04ZZSw91qnUN
	+s/uXYhFGfMhqEHANOLxMTBLnu+2o9Uu3pu21lIoKeEessekPu9wTyfFGBNT0t7Od
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674980385a.60.1796129302807;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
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
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 6qg6HOc01DzTCmyRULrebvHM7k-oD5T-
X-Proofpoint-GUID: 6qg6HOc01DzTCmyRULrebvHM7k-oD5T-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX9aAWELpjTyr7
 HXhKxT4RgH3m+BqO32adaoCRHa41cgMbzKwoUU4tiev/Ub9Fq6LTJTkbt8R1LqFr5ZRzvbOBZJ7
 H/bsoE//gQeV8iPzebi9Lok46NC+XP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4bJFeXw7dIn5
 KNq76SmeihayYvmpKqCYCtUmePMWe9WJDjnYjliRi9iXFRWb5MdgmkBXijpdIbGwX3xInpzwfCU
 AimJ8zNNcKWMzZ4qCWdZPxefQxdCK9BfFQJ7hoNHxwSM/slJ/ib3OIeHpeB+rdLTWi8T1RskyJs
 8iRHYvTsP3IzeNY3jcyqPQbtx68nqUqYZksNVhno1PQrz2DbEmwcEzux8wxiY1brPkGwk9N/b52
 /L0LeDP/+EnUgWlsbIwIa3xvbgWp65VfVaYWOMfi96Baf6jsrCLTbyR/xoC9fBHocncn1PJabDv
 SPzIkPiMSYraMeHtXdiGJVCE8bBGXfEwOfavcDoFDc9zwTZwU6RsrDKZ4czgEX3QG3tVgR2oEp4
 MWBUgeZu6PSuPKe8npn4EJsDztOb767ucVHrrH5XqxihK/e3WSJ7I2Ujd+1K2pFhup1OxlSY43e
 d9ALUIv4BH/OqPH3d3g==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

