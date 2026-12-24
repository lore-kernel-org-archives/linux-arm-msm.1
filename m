Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095755;
	b=zDhgO6I5tFPfsd52tj6A19jl4XQBej/zRgVEtz/hHZpwYevCiNsTSosaKKsGBdE7aEj6
	 KwiGLqKH6tfXOdtgoOod4JykmH4Wg077i68teZ8Z/ZUNrPz+MwbDk6SWrenqdw5X4bLN0
	 adLRyUfX0GDDRjaR/QOsR05024ISsqWmFRavdSo8D1xKmagnMMHiEZ8STcS8Uvdw3Gu+V
	 YC+BfKEsTYGkENX/o9Nq5v3naFmg5j1ZbA0e69EODJLWoDn43LWvRg4O6y1HFdELrFdH8
	 isTb3noppfqDlTtDalcaqSwUiQX7x0em67IT+LI08WfN5SaRn8lWKwwg8R6dKXnbu7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095755;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
	b=F8UQhrmEVJOqdDNOO+kg6d4OyN1FNpYwL3fDzvnf9l1X4SKMpB8VJfexdkFZ1hY8rL2j
	 6tIQVFPexhZZIdjdKCyXRNAfSiHu38a9e9n/3/E5Yb2xKOae3Y/kUrzzEbWU4UHpYIbZI
	 NlHAtzGI+tuA/bB+2aSrxxDWagGfDlz0P59Xuh0klelUz3HbW516fvKt+Y4rTCwxZoz6y
	 CgzGfevh3oN9I0EC3s/BI0tr/7oJPxoTlQLEjjbUcQbvGp4fF6+f1Nm0yr+KLemQkUSk3
	 SMchJBgM4GKddI72Bo1Lb9NpE7g/DOdCxUi/tFF12oW3rEVsJPhwXycII72i4+Ut0NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C31D606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C31D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M+9RV+rl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OhSpBfhy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5TAU1276097
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=; b=M+9RV+rluHYOB4gc
	8JpEEwi6GYX1fOMq3BT+w5A3RmUHVds1GiYsPsYdZG92RlA5i+nWxHkEHxcRBnSG
	8yDEBxOGyDg2d3WJtgz2ZPWlD6+Mo2+BnTunhCCA3g+FrLqX/C7g5XLa5uFHMYOg
	h9zHSDAfr+Al4afyINSA/ichdx40gY9K2Nk4FZKQYpTtv/JsabAJBMHYt8OPT5Xr
	+RdjYmW8ypkzpzSmigj0i0NYpYxC1eMS/UKTmRtv7eWr0t44QbeyGodT0VjIqWPx
	aomaXk2llWL/bZ6+zB0ASAx/zm+xg06uf1rJmnAaZ+vRkN6l0g7nwz+xaaHB/zHs
	PQH8SA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbkfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso1590077a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095753; x=1798700553; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=OhSpBfhyW/U/cppvSA+Q23fw2nZgAEJveGY2zokN09Vr26ApeZ9rJcHqUldzcfW6Jn
         VE8cO7A4JVo9xsCYpYsWefWasMTE7O5j0kGnim+kBBjqSFLpLnDFkV/i7dTczRs9Td9g
         3l68ziSr6D/N4GmQF7RWPcfp/zdDbNEtZGJWKq4eucUCxW1ZuzZvvR/pjpthKNah/JIT
         Zh4SLH7hR+a/oFB+YBXujrzJ3c2BeC6ZIuu0Mz9RRRR8fPjbILFeoi1qDhXUy9Gfkvty
         qjQCIOnsttyCy27SyQrLhEvpRpXNR4s8DFvHmRgUIZ0UeG6HOo3aDVIy4FUmSGPZpupH
         f5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095753; x=1798700553;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A6mBRyGsHqqfDpEjp28Iktw6yZ9gJuADFm8Iy4RmQfI=;
        b=uBCzyCmGGYZc83tHjJ+6s7ZtSied9VgMy/lbGtkMl4E5ud819Xiloa9R2yJzXwq9+e
         qQSXTYH/dlmjjSeSzYoYT5ex5WNJShzFEJom2FcR+2g68O0JsWs4Y390P0wPlCBafoMS
         VoSqXaeJgbVdSiAQVlqEnwCKUezRV17bIOn7ZXv7z+iSwkMR7puaexk4QNMv0A7V/YBX
         x7/RjEKPP1T7CUaDDlBGOkeNOCfwXltaHRiDx06OretPPiBKT6PVhJTYGJrls9u4ln07
         LkcUiZ+QEqEKbJKRrB3RBAiWVWks4g7Luz9syZhj6pexe55MUxWJfAEVxE0XNwFTfqj0
         nxLw==
X-Gm-Message-State: AB4q+uEiCBLydLcSuJahCDqIX/PxcB+tZKbU/S+m2+ws5cOwrYdHmTUQ
	EzzvTGYr4nMJDsjzJWmgNc1Y8P3QW1sqbuSe55iLNSd0JsxJf4S2VF8r3g91MqnTarF/NGGSHeH
	PGZ8VXqYhR7d0kR6AyT4ICsq8sLNz7FL3mhvPyICbcOPNZqU14lAAATBAyEnSvU7NQ2cp
X-Gm-Gg: AZFdTZcV9eBw2eVQUFvUtoCchjFJUssUis9wHRbNVQ4ukBmiOI4jNzrbEKd/H/2VMHm
	VPjoZVgaVovSU1QD+rH6RGm6ZgLvi4gBav25W5g6ApV8Qb+j4SmVl8kH6RmY97f6H2G/qPXXziI
	+cLpltoROy7rSogGbcSaXqQ7PFo6FAWX833USGt1Z6z+cA+I7CgNyFOfzkpq7hUrEq6idl4M2TH
	p3IFIMLQvrJtbzSqEz/GueeY6+2/YD8DBA0/2p9WbHsjiENx3NN5CVDgKvj+WOY1EHm4/dbWJeU
	UD05zQEW3dHmfGV7cF2RXALMxLHUdu7zN/ohS4YlYOMFZSMeDrYivlfrYXx+wudzO/zqudLWWmZ
	enNVtQ4vY+kIwlAgCcixd5puNE3rV7l3PCtgl19NEWf4cqZvPzhZU1UPyp6oz7OgdRQwft5ydyR
	5+Hc1QJaVsO2k7vQ==
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422054637.36.1798095753337;
        Wed, 23 Dec 2026 23:02:33 -0800 (PST)
X-Received: by 2002:a05:6372:4584:b0:425:4e22:8b14 with SMTP id adf61e73a8af0-430dd61392dmr8422013637.36.1798095752855;
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:32 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:32:06 +0530
Subject: [PATCH 2/2] ASoC: qcom: sc8280xp: Add Seca sound card support
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-seca-sndcard-v1-2-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: -pkAWsFTRc24YIxnnBS78oa_39mHD_ng
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX8GZgoplf8AtM
 Rn54pLyFsrupcGD0tmKgrwSQgumS601e26MY9uXGThuGChkocialUNlATWAITGKwdVtnfthiQ/r
 eafw+lQAaVZwg3KqG6fp/0qJezviLzI=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cc38a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Kfxja0Zpdc2GUCkUS18A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: -pkAWsFTRc24YIxnnBS78oa_39mHD_ng
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX19VL45UltV7L
 fP/xpUTON9K689bH35z44BtsdWVkl2CSE05FsLINCYKLN2vAkHGtsF8JJsK9Z015Yzy0HuzbBON
 efsTCzpiUQHIkFNYjMegx1YhNUD16eM5BHEs8+quNuPVOiMQw1FwS/ufzwpfqVB6r8rofWkr9gK
 eMPX2jzt+6cI1vvk0KqtkIDwYfg4KLwVgsteDSL77cAvvNUm1CUAc8uhBe+hZW+8P7xjux91tEz
 WDfCj8iESdFhSMdAwj37xt0Yu2r20cjXdkBnaDdUPAD9Vistibuo7F8ZGAfP7BS4SRoigWE4yIA
 24WsO2Rjll0Z5jmbfpRph67mRgtY4UFmqa6wEgDeo4RoojkL78pvnatdAX799oKcmnpizynCfui
 C3WXOv2xwzXbgKf98WOOwpmgjfzMSBikcJNIJj7FCGwcOkJBY+pDBjyoq0Zsp9IU+6Xo8QkVyra
 TC41WBqlA4JpClvJBgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Add support for the Seca sound card by introducing the qcom,seca-sndcard
compatible and associated platform-specific data.

Seca is a derivative of Nord and carries the same audio configuration,
so reuse the Nord initialization callback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..afc8d8f2c8c5 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -845,6 +845,15 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common seca_priv_data = {
+	.driver_name = "seca",
+	.mi2s_bclk_enable = true,
+	.codec_dai_fmt = SND_SOC_DAIFMT_CBC_CFC |
+			 SND_SOC_DAIFMT_NB_NF |
+			 SND_SOC_DAIFMT_DSP_A,
+	.snd_init = nord_snd_init,
+};
+
 static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
 	.driver_name = "shikra",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -962,6 +971,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,seca-sndcard", .data = &seca_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
 	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },

-- 
2.34.1

