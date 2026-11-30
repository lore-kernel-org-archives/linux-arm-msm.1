Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074284;
	b=aOVWVdAva1RvKq3GNRqqtRMx0CKsRxkap0e2J1echcTNpJ+H5yML3WBKIG4iqdJI5Cro
	 ip6l7ctWPrNpvFf9j1ty0oMyLkGFvmYqoQMYsdUx/RxIB7b2YYrSyP4v6Z4S4ZXjoOYeI
	 DjxwExEIFwrG4bXiq8SeaqiwCx2N9lGHaVqTzf2yU2NGbVb8Ozb/5KTgcESw8AUpOutgx
	 MsiykkhJLuEjZN3ff2gV+tdA5gcV6C6x8mlu0q231cM2K03RWdH4SbjZDt2UhP/SGz10K
	 z9wDFPXirtZ15hPYH7cSuGTfZbwiTq4OhGsIVSO8WhP7o9AssXXMqAjh5H+/xO+P3DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
	b=5AYkR3HfdYTDegCZahcg3qOMPX1gzGbyGe1cR8Kvh0lvjYNCSUvkiBHJ1/w4vMQQrLAG
	 5vK2tNaLGEJVqd+wE4KGyQO6vOPXDszmFX6fOmaVKzQIZibtIkz7gGWlJqQMEwX0wodeq
	 PoRJrcZpygcHtTVJXU7qo25pBV3d7Lv41cYQwqhqje6EfJhR0sfK9/7Dc90oBSsWTvxU6
	 XHGustArWOLuXYbh8UkSC0KbOLzml323GQbDz2VPy2bMZMpxlsKTU/sWo8uC9joyRK0SR
	 4n3ANyEX1sl4Bqj55UGTHySI0QIdwRTpg6a7lGFcVq+LcqIIC12kipTppIJP3hvOgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SVL/kkZa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECE5606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ECE5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVL/kkZa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDtZ2032742
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=; b=IeS9IvEe5vKRvCHO
	VAyYy19wf73oh+pOC28TRPNGzNuiZDmJgzdZ3hF/Tlj2ed3oNJhz/63CqwaA+jel
	PiKkFwyro78HufR7ym2tesTNPXlQoYgivq3aXy36We9w48nhMEmCEtvRi/A5u/9g
	2M1clsdu5QHynnFAEE2FwdtFQTPvGuwo6rv+JGHa0uKElIn+cOrekaRabNi9BpMg
	qZm0dL2Y++xtN9a8lxxQOIem5VPiop0CGSxD3wwTMWeBS7WkgF1IVbsVbFaoZIjH
	oxDPRMkZ/l7UUnpmqPQ1gr0gFoafGOBU0HG7qTASu2M658Y0+nLJgnuLbyC7QQp3
	RfJKKQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0jax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:22 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so12086721eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074282; x=1796679082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=SVL/kkZaISKH2pz7XrXvkuE1ISQkO1tgaMElkmbtY1hTQSPTNZm9iQlXQPFEARgB/R
         eTMlXpn4Czfwb8yK91I1EPP6Zph3tvrU4/M+un/16ScarcKENZ5kaxqWeMQpiRHZqdzI
         vN2SC5vpKl/e7ItsRKsMrqcw66o0Egnfxvu83yo//MnwF/6MRpWrdp9DTmosz28jBJbi
         tP7GxG+aIvGFDX7ITqky3CYoQh8ln6tgw59hOhOqAj66VnZZrrFoGgS9N7iMEIBkVjXA
         /BKeqp8Hxzo71XbWh8bWO0p2kjYr0FE4qYNO5L+Kip8pqrq8UQ5+CLGbrUWvCcgOGxmY
         9XWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074282; x=1796679082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=PKyYa4XDYh0HkU9e7MPIQQ34GNuUUQYT7CzuH9pmM/5Jpd1rw4X4Q8cFgA/H2Jfx8Y
         +tOCw1faAq5Rmeh8ERO5a1KXRS0UhkFKTq+QAqUo/U0Z/uZdOmm2zxMm1ErxSt5JGJWE
         /XRkbUSJgrMXAv28pEbqmJ0JT0Pvr1H1fIdDDDLv/3Ci2YtNZSSj65B9WDqlrYHb+jjg
         VCAsrefjY2GJVTtdbEn5HwYdstGWYhY5MEG86UGPhvjbQMmNfPyrNu5DMfPAVHTAEPmM
         gnf01rVNxTRjK0phYZrao9OHA6ShXyik6y9s1RuXcxYLCZ6By9ptVfmzUcqi6NZBPGVF
         xrAA==
X-Forwarded-Encrypted: i=1; AL+hErFf72LrDuAHgT/8IS2AYc/TbdiSN8Q1XjKvTRNaGGZ4+A15d94/pP7VPNXpx1d2QQ19s3FRIvWsLrKQa/wv@vger.kernel.org
X-Gm-Message-State: APuU4Z+g+KpITWBLaZATB9UdqJaeaz52qfX1C/Okp6AK5LkKroEzLDhW
	hyOy0YT0+FLleDI7Llz/No283HYKZYmGTE5v3M5UK6KNTlt4/vd+T8db9BYwzEmhzkWGdlF68O+
	YpsvDA50Q1dU/6eMxel3HpEIU/QSCVa63xOLgpbA7rNu6YG7k/OKcZ8kQ4ZkO2/Ld6Ya5
X-Gm-Gg: AZFdTZdkMr43oBhtR6tGwFbadoeMxvsuoYomyD0jQLozYnvKH4Z/D5+B678QLKlf7yd
	GssQsuLygUGaSAmcmFhSk7nXwG7PgmF5aXQQup5F7Jfs66+52rExRopRbrruotxN6vZjQAnRtva
	oF44sR8+Ph4UbVC2ewsXTsehkp91FF//rK0o/tdP4YA2xBt26b1s+twPVtZZh418cBuMX2aN7t2
	ghIXC7yewMAyButpH5i2Kt3yauo1ppjYF6hx30lTtF91Gud17Afq16m4j9S8OhCZTc/sQx5PgMB
	N8Zrkn5KzwdzYPcdW3jfaoWeW2L4RfvNCO5/d8Q/yP2Qq3/2KiyWMPSgwPRURZ2jCj9ur7a1B94
	aYwo+hOW5cVuEEipx7XBeqcGombV3xadexurcTU6UxrKXEJNhWHOe0WWM7vAmYm4/G+oFenURdk
	aadWtMrMYw
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31422006eec.37.1796074281967;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31421968eec.37.1796074281287;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:36 +0530
Subject: [PATCH v4 3/5] ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-3-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2016;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uSR2qkDmf6vhsyeTagBIjumBgJ79tseTRDNMn6yC9ko=;
 b=6pjcKSeTL9/hLWsADU6V/tAZgang+8MBM2Pp//pvF97U1uG52YHBmNGjLnlJ8XzQqdJKkyBCR
 MnBE+X1GyPnD2coRJHyzJNB95cuYyjaawWqGPMtNksAJjbo92RcKswt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0deb2a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=UZlGdQy-z1Bkd79u56wA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: wE4mKn7pWqC5OsGKiAz52r9YodtYGshD
X-Proofpoint-GUID: wE4mKn7pWqC5OsGKiAz52r9YodtYGshD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXz65p4lVej6xe
 DN0nzgXDgQg6//WbaEB1c/cJKkKJXWB+2G5ZDXkvA/+TBc7QXj0Qb/P0+cNsy9Mm0PJKkUqz0HY
 u5Co41ye2ipOBrQDxMRd2yaoPbbqZ+Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXx802eDcuyHl/
 tENOsZJPraXVAljKAj1qMJycen3eU7BH8FaW+gTKlKzg0U3piwyC3Q4Zk8cuIFW8SGvHjyJpzVX
 AvWtS8t6DPaQuapJm/a5QeYCzVh9TovDlmMWJrUN6G0LLrEXEwxMh67idrpSaEJeJ0h5W0W4ztm
 EyJmFGrtcGY2vw71gdbe7OR3m99/ftUJBt3H6Xd1sCCo6BvgNv2Q3M/aEpR7Qbbd5Lhti9UMN6z
 qT9OwDa8qipB5p3C/1ZIEuamvxy7LWmqZFiACNMlwq8BoNbjYJafua+K3/VwJUnD3d/AMzM0Z12
 zihZpJDNS5nVOlEnmGlKK5MtZ1po6bQNNURvwvtUbs6Z1x3a6p2tLGK/lSsBW5kaWz+tCjVpG8R
 t+R0T7Y5raSUNFrsDHxo77f6wiarzBUyOKWUp8mzjRlqBydvgAXWlV6aDAiLKFQiqWcg+VAE7kB
 KglYtqruJhrguGcipBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra CQM EVK board. The
Shikra CQM platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components.

Configure the CQM QAIF TDM speaker backend with DSP_A framing using
per-DAI board data.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 889543daadf3..4beab1b0e6e8 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -734,6 +734,20 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.cpu_dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_BP_FP,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -803,6 +817,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

