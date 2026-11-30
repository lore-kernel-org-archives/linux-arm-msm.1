Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073812;
	b=RhBxuq3HTevMYJP7Dq8WsNjMoDbP6Fobv1Q2rHefKUjc3D7fERSjOvIo2xgHk/gypoCQ
	 r/hrmk9hrhyOsJn1kn4VkaBRt9vPJQciN+dXb1UCZdXJYJoCecP8YT5MBclqkC0nmqmB4
	 Ef8lfXpFk/d321w2s3iMu+X2cdkYFd/prVnxtn8U7B5syROz13hV+f8EF7zgyEPzRfLhF
	 AiRTIwXoyTCeZt5iCpA9DrHengoFS1coqzxB/GOMk8MnE9YD/3YTcQ+ZrqPrwIX7wIETP
	 H01mzNvQivLN4+qw+JzTDaJOoAEeAQgSYSXPQWizLsmeAYk3soJVJufpv1SYT/9Udtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
	b=fvnszj95tQY5NtV96b2LDK4AFNuaqrzKutXC5+Y17LbH7+p1+FgcRi3tOHpzY1EEVUYA
	 TwJDx3lFI+TEoDxCB7Rv4UiQ8Ch85ZvIMAsvjozedKfGBXGhqVK7OYEGQPXUB+2tJ1khK
	 RTG0VAJJi+e1TmE2v2Gxf8Ac30uIACLaacoExUfrpDdH9/zSohTeaZBF9j8hoX+vncGAh
	 XfjIzf1/G4w2kHwS7OZNdrcuunGTjwUl3DNtYXX5OvLgpK91aKTuv+GCDs+WQ9Do9iV1Y
	 uduiozl7fywOyJTVcn865ISDUHThAkX3fpO/W2ksHJRXD5flICZiFsW554tT6UcAc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34409606A6AD
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34409606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQEWE486611
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HpadF0RTs5C
	CcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=; b=Zc9Cl4hdOtHpK0WijcAHd/J1j1f
	cQbe1tZqIM/YoFvwjLSHFG4YhdT66KcgubXX0Qlhf1GhcAmeJHrMwltt9x1+xg/t
	kY68/i7cgKn8t5VIxeiYxJ6GjAG7GOTcEo45Hcl+XSEL78mBkzaql+wCA13pKePx
	PwelHXBx8HBwBRIvQzGahIl1h1rFl66yEav4Vf1MdJAwAXTlykmO2IdoPouy8IOR
	OnsiBe4moAZZf/PhRXoDH10FceTnx1Q4xVJ2kOJcZdyTGU4YIv51MlXlNTSE0LnG
	cFNhduH9xGl3sMZpCD1OGsVcre0IBhXh/B2Hg4nrgg7hRqvDDK2OaREac/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjf4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2091137085a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073810; x=1796678610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=g2elUVpF4ipdjgOZ4NZkMLHOLAZyty+6YkeJI6rz6PmEE5tGZp9SojQ9iomCNNaXbn
         XseqKzsUY2WQ6e27Vvcn4f7ZsL3CRp+spqDJX9PUQ8glg6TZ9eLHEw8f6Rh7HaD2c/9i
         GgEyBwXonNCMxv7C9SempfjI4c/rzjK+A6PMieW1E4kqQiTFR6J2sCrqMPEY+whAjT4M
         TIDBHlEI+bB7TovGRkfJHCD/n6SU/G8tb4RPE5mGzyNCQfu7dVCidQjUwg2P2KfAm1Ct
         J5BEtEz0w8HGU4TakMGgeEyvwVfXoBbCBlTA0jnkD+OxEJXst9DWOjRaTQeBhrvtf4rb
         y7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073810; x=1796678610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=NIMxjeT/xNRYzdB621X9Mzdxi04zl9vSqwWc68awdED0C4ZTXwy1HGXXVvIimXoSyO
         f5s4Em093VtUp3dCJZuTLBvPRWMJYKjfYRlYsfjxYMHNof5GVOi72QqVhgPCpJ3NsbrY
         w5aT52UlnBUgdwVQZTlbHFDbIEQBBK9C7K9GZNQaEOxcxsaYrCzIicg3nLYMCaQZ5rLM
         vBmLWuU1HapDTfnKvfV+uk9eWzEOL25YfeBaZU0l5HX38CrTkyib07C5xcFY17sp7Z9Y
         0JlFBJSMfQtIhKSXRS/VJ18j8ECWTx7BUzobTlApjlcsVS3QEjEEDSgUWElqxtmdzB7f
         Y9ag==
X-Forwarded-Encrypted: i=1; AL+hErGRYcr3YYqmyccR1tm+8PyP6Syk6lnX8iDmfVdKtg74R0Y1pzL9kM8DkhKxnu4walMSmhGuUFAdUGOKBm/D@vger.kernel.org
X-Gm-Message-State: APuU4Z8JfNiRjrv31SnKJ9pfP4uxwR/lB4ev0NDaq+qVt++mZ6i/+p8E
	CJ5L8Si/JucJ9CrNuSmfu8O96VxVWGoCEZoNyG9bv3kSbmGnWE/Irj2fACX0nmTvLKUKJ42tBrz
	0sS4iRKZXYWLcZL1I/R8mgGPcYoHbog77xC2z7Uw3N9ebseXTor40KSkEFg9JWUexcyH1
X-Gm-Gg: AZFdTZdq64cTbEqNQ+x/DxcYJTxkZNxzQPx9VbI484agXyJB/Y7399cL9o1iZFdJs1h
	lanOrfC82itrZ8Ja4Hy3ctULZeQ8g4BmjVHDUNsaw8Mg8cxeYZbq/cwkVopH8uRQXjYtgw5s4Nh
	GcqnRSH4ltRTAmZklgwRXsJ7vVLn2bJBZW4DIgeOJplvMj5j0pR811qWFqJy2PszRBD3WJ2HWri
	53iUuSovzABv38G6tx5Hz0c9hYJa/w9tX7fgmivqLDFCLqlV5d/iyknZ7Vaq6FzHqjtQX0u4H6x
	H+Jp6oyHkSCYM6BkmcWULlSm42vbwqDytrJ8ckwvXjFsv3ex422XXsIVaHSF3UwK6L73S0tyZKD
	JvyYgptrlzfTHPDrwUomSDq6/G4Jx3GEqNg196/0q9xSxnz8ZNo90M8oPXmh5jqYX
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351106185a.73.1796073810229;
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351097685a.73.1796073809313;
        Mon, 30 Nov 2026 13:23:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:28 -0800 (PST)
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
Subject: [PATCH v3 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Mon, 30 Nov 2026 21:22:45 +0000
Message-ID: <20261130212258.7376-12-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5bN/YfGVSTS/
 K8MUI+Xk7Vp5ZEfwktelPAch6jjx1L80zIOFdGz4L233DtzLO8qCkKMOJSw1XMyF0WWSJLhS/iw
 rai5D9sc+C+7w9RKvC3RxhlK+p3lOksC1q59uGw/hfLbLX5WDvr3r/grSWYYWJlKCbbjVLft82R
 JlVEdVDvioyran52udkwm/3BBFxCbPIIYTlYZnyTsUTD/8FwXGkPgb266gXj0Gi3g561eTAdlXT
 XfBYh5KnXkiIlpd8ew5XMXY2u/zzACqg+fkvouOMFSY7xihEiKbUSV2O5bY0zuKJoQ0G7F6rWd0
 iCRVIOE6hmT9UysgrgR7hhzZxvSc4XW0+ZBRHgjqUI5w5F//jyh7TLIV906bbs+AbmQGGd0TsRZ
 gpmKJ/4bjHv3peSkbipBRS5AEIQLrPFVx7VzBprj9TxGMx3KTsQF2aoK6qbzI4qSiSlbWelUa9T
 JEOVkgZHtnWIFkrJ90A==
X-Proofpoint-ORIG-GUID: R9kPzM_U0hsZyoCFs9WKrcCoCmbU-rAe
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0de953 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX7Rflzl3Pmv+7
 tLg4IKLpEvl6SYW/7TLxWc5MoL4EDGyNhDX3qc9kx2ZDXZlA7+Dq1iytyLFl4FpaAkiscT68v3b
 8J0MjCPfRACIM930AWkCfc3GFq+VHsQ=
X-Proofpoint-GUID: R9kPzM_U0hsZyoCFs9WKrcCoCmbU-rAe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 362f30679020..09d10b005e64 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -204,7 +204,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -224,7 +225,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -780,6 +782,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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

