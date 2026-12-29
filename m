Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542757;
	b=ifPZXuF6C+i5FytevqAqdim9IctBJu/IUJ858x92uc54bA2w5CZA57ZGMbiXsrTrwvvw
	 thP6edea7dZ32aJdccChZZA8TrPiKWSe48mUaYuEnMF6CEQm99jc6WdHTpt45sXXDon8m
	 lH8jzOy6KjJkaDQ08O0Pz4xVXh6o5y+qSmUDvcMWZzM4fhbRiPFU95UrPAe59SpYSKhzX
	 czdkDoXJFb5h3n0M554jYZa/SKgJ5pLLl7LBz0jQSqXsj6DnEPgRgKt4ibQlvpOwqBAsc
	 9PQ4jeA8/DhkhAowxgVuno8W+LH3e4UqJrQIAWpOTO24jz43JjrriNFAeOCHLcFJxlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
	b=KTCu51FUgA05GwOZ3KCTYEY2b34EenYaWFyb7vznLPZntiYqkAQmobdgkm00TyIqTqdN
	 Z8RdSvqUPJg0aX74f7NAZEwHpQf124TaSp/Af5m53JfIq6X/oiX4pww7/iUfNGlSyPvnc
	 tQzQkE18JgSOkL2Fjo9iH20y3rlWXyGq6qgrdmpROCMQFJM5wSeSPxkqD5XWJiSJ2llil
	 OuxsZviQY45X09hKHUCnaxqNQcMKYWkOoMq9hTivyjkQMlOU+EmHUHF4uRQbeuc+ZLJy3
	 FvyZ+sVyz9Qlxd6kuqvSwZDglsYo/Tpq6GOmgbbG4OgyTZgvE8+ZGmXx93mlNJZzATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L3O4/ZLk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="C/iRYlr+";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F134606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F134606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O4/ZLk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C/iRYlr+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kRj82168776
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:12:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylv
	NbWWAAIg=; b=L3O4/ZLkfPXNVtGhFq4uzoaZV7dLF7laKP39lZ8o2YhCr0rxIs6
	7d27S7hpv+iWxjNEkL0LrVdeAPU4HMjOIXpFrZ1QpZaigyE7NOggOTruxEtdi8VP
	bbr+2eo4oDa4p35YD27CzMIEN0peVlAFotLNSFfCNw56IfNSpAizrysXYsVZliZY
	FdmLA2DC3jD/1oiR5PbtfEwrELlTIdBGm9XkkebZQ+FoX8SW9EDTXf4Irh4D9yi9
	HBc8CzrqD0UkZKQuFtdf1kQjzWt0bYTT5pVHWwaxOLtKFRLXLq9pw6LuhuP7Uv8s
	1garoNjtaQxBEdf1EBFy8TJGmYS4w4iXQWg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3safvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:12:35 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso5432790a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 03:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798542755; x=1799147555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
        b=C/iRYlr+3SsKusOgBkQgblfrn14x7mzBNkPPNanphONe/UE1RDHxHCrjHs1ym5O5lo
         0nlZeTqY/nwilEd4czuU+ZTxwV1hB5GKvjmrElOtYl6KPLydi3JlAnTqgD6KxiVWvcQc
         c6B0rCsrRizN3SNgaYUEKiwuC9rwKYuaDjgVs9td3hXzLRJAgHTLQfyQfyfJAh2ekbKG
         Jh4sYdV1UpDRXe6kY2KQ7EdZgUCEIHk45QOykJwWvaOd+puNGzg30DiYHyDuGZRzPDK5
         CqqOqo74taXNd0If45DEpy9PQaz2mSDFQRuni+7wHCQLBLcB0cfdpdgp8wO8kCtY9eD3
         MJzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542755; x=1799147555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VefffQ9F0rQjA/etYNrGYux7VzJRlHl/ylvNbWWAAIg=;
        b=2pXT+P7i7CLo8+35VYhXgT6KSgsq+eVQIk5NdarAKbwaviWfa20LW9Cy3QWp+WbiF4
         mct0xadXsnL5y8D4XcbIY3JclSwUQeQA52T20HKUFHXQq1gV3Yepp7uKY2SI+lCBp61e
         9B64lRjGDeEyiId2p23oN8g5zM15RWci3DufbF+WluLZy+ZyZIKmIVGNIySw+JsVDTyh
         171Zibb7hdUn6rWvOwsqP4+69Jm++gnAMiuekmSapAR/teNatmeeqDYksieUFKWsiB5Q
         Wy5fi08YjtjC5VflGwMgRnyCYD2B/DSvCYYUWsVSjve8Ux+/bLXXp7ti72NGsJ3UU15X
         wR1w==
X-Forwarded-Encrypted: i=1; AL+hErFCOoOgA+a0gF5fz1xGBBK51R3PkRzvn6fKlAMzAXpRGzST+vMLRhMXXVSXdIEoyI42xOhorW5zfKkwF193@vger.kernel.org
X-Gm-Message-State: AB4q+uEX5sjkJxsIVDz0inb1IonyNNFdqx4uVOcEWEAcKu7ErhNqZg04
	ZIrV2dJrnoQfTLB6Y/Yc0U363hUKCQyAlkFXkLiIAHmA5r2bi/E1SmxaNR5OedXenWNoUwYdy/V
	BnzOdJw414AurIS43HePbtbR7g5G0Sc/G+PKdIQTxxYoRUjfyo6/CRKUxxNeIOFnNJo+/
X-Gm-Gg: AZFdTZdhLPNXUi6AURv4YoZJw7xdKUjzOJsGSVllt9dhWSgDB6DSIQCfDuJxrHvYdE+
	p1tx5nHqPsJgCPAWbF57yVtXDD1EfYT3h9YvPAkxtT8ay1W9UyTz0yL5rANcMr/5e0yrjXsEEHr
	pBfKcMl0bYNZXaLXRvKYkLtO+84XfabjcPKROqIMsHXs7lg3b6VRmUvS4MMoAfdLy/UUaNTuf55
	fPrUvLiOuZu9eH49JBmXs/+/X49/x9iobYJWv21q7Ia0MxeZpB0B1LTsAKDhqbh6W5WEkR8k8WZ
	pOhL/wujKCmSlXYwev30sgiZmTQOjxS/6Sai0HpCZsM8MgVu5Gw4fscZr9squEDTPNYgSExpMaT
	5fYW1W8JzE8Pr4GWbmOjP3yafC+ERyINnnuBlSUZUbJbktbtZoSkhwUlMBaXQ1xGtBV3FSf6/kP
	n+otZYUIHC69NHIHSg/89q
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr434554a91.17.1798542754901;
        Tue, 29 Dec 2026 03:12:34 -0800 (PST)
X-Received: by 2002:a17:90b:3844:b0:3bc:ce5b:1f0c with SMTP id 98e67ed59e1d1-3bcce5b20b9mr434528a91.17.1798542754339;
        Tue, 29 Dec 2026 03:12:34 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm6202569a91.3.2026.12.29.03.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:12:33 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] ASoC: qcom: sdw: Set up SoundWire and jack on DSP-less QAIF links
Date: Tue, 29 Dec 2026 16:42:09 +0530
Message-Id: <20261229111209.3908664-1-mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX7y89/bIAPnfD
 05MLhqSP7r+sHaXZr7dpFbLkXswLGGgA0MBE2SNB3/91Xs4wQ0PxJV4pZ+dBsxaBpdJw9HYKJHs
 JMGbwqAXuEE4FQYZYmewVRImWDVeT6E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NCBTYWx0ZWRfX2+0DBffBiYbV
 tABsB2P96dmElQVKvncIpRg/QxBDCxZ/u4dA8bKSpZkPkHnrEQXMTt3u+xC7YPz1pDTNs6N8TaB
 mEzVXjQhRbUvXoYTtOBsM/WFFcrtGxlkca1eO8RaZAvciaQd9DfJz6g7cDJXFCSEzgN2nux9jsB
 Lnd4yGZqsqRfWdEiM4c1UbTxRQ61WObUbHA+nToM+fhXedX73VNqJesxoq8Hdty3b9XUxFQRW61
 oSLac3h6efJhe4rEH7DwdVr6Mg7tVD9PH0pgKsp28Aka/+ni1if6Drg44qDu4ypmI3FbpWRfoNg
 w6RZ1tBLCDNoNGIISMNyHJjpvzHJmMNH+RjProZPWdAn1TOnRr5cYkASAf+2vBISwHJUSfWb80z
 bqSzVHVuoE0o+a8Yanu1+FxGh53a6KSE37ovS2HwmdMqMSCRaxJ0r3U3MRa7cWs1Tg+k2fM1aKo
 X0xNo3cEnwTVjKYccBg==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b3395a3 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q1vLB_LmeEWwzCxXvPQA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: wypPkZicxcOkZ4FUzwURwligXM4TF1Tn
X-Proofpoint-ORIG-GUID: wypPkZicxcOkZ4FUzwURwligXM4TF1Tn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290044

Boards that do not route audio through the DSP describe their DAI links
as plain CPU <-> codec links, without a platform node. For those links
qcom_snd_setup_dai_link() leaves both no_pcm and dynamic at 0, so
qcom_snd_is_dsp_bypass_link() reports them as DSP bypass links.

That predicate only tells whether a link is a DPCM frontend or backend,
it says nothing about which CPU driver backs the link. The id switches
guarded by it, however, assume the lpass-cpu port numbering from
dt-bindings/sound/qcom,lpass.h. The Shikra CQM EVK has no ADSP audio
path and is driven directly by the QAIF controller, whose CPU DAIs are
numbered from dt-bindings/sound/qcom,q6dsp-lpass-ports.h instead, so
its ids never match:

  qcom_snd_is_sdw_dai() takes the bypass branch and rejects
  VA_CODEC_DMA_TX_1 (111) and RX_CODEC_DMA_RX_1 (115), which only lists
  LPASS_CDC_DMA_TX3 (19), LPASS_CDC_DMA_RX0 (6) and
  LPASS_CDC_DMA_WSA_RX0 (36). qcom_snd_sdw_startup() then returns early
  without calling sdw_alloc_stream(), leaving the stream runtime NULL.
  A subsequent hw_params on either headset PCM walks
  pm4125_codec_hw_params() -> pm4125_sdw_hw_params() ->
  sdw_stream_add_slave() -> sdw_master_rt_find() and dereferences it.

  qcom_snd_wcd_jack_setup() takes the same branch and returns before
  snd_soc_component_set_jack(), so the jack control is created but never
  attached to the codec and headset detection never reports an event.

Match the QAIF port ids in both bypass branches. The two id spaces do
not collide: every QAIF codec DMA port is numbered well above the
highest lpass-cpu port, so adding them cannot change the result for an
lpass-cpu link. Only the SoundWire backed ports are added;
VA_CODEC_DMA_TX_0 feeds the VA DMIC link, which has no SoundWire codec,
matching its absence from the DPCM backend list.

DPCM boards are unaffected: Shikra CQS and IQS reach the same codecs
through q6apm with a platform node, so their links are backends and
already take the non-bypass path.

Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai")
Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
changes in v2:
- included Fixes tags.
- Link: https://lore.kernel.org/all/20261217162858.3227700-1-mohammad.rafi.shaik@oss.qualcomm.com/

 sound/soc/qcom/common.c |  1 +
 sound/soc/qcom/sdw.c    | 13 ++++++++++++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..80e81c78fce2 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -490,6 +490,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (qcom_snd_is_dsp_bypass_link(rtd)) {
 		switch (cpu_dai->id) {
 		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
+		case VA_CODEC_DMA_TX_1:
 			break;
 		default:
 			return 0;
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..9ab55a19337b 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -13,12 +13,23 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
 
-	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
+	/*
+	 * Links that do not run through the DSP are neither DPCM frontends
+	 * nor backends. lpass-cpu numbers its ports from qcom,lpass.h, which
+	 * overlaps the q6dsp port numbering used by the QAIF CPU DAIs, so
+	 * both id spaces have to be matched here. They do not collide: the
+	 * QAIF codec DMA ports are all well above the highest lpass-cpu id.
+	 */
 	if (qcom_snd_is_dsp_bypass_link(rtd)) {
 		switch (id) {
+		/* lpass-cpu ports, dt-bindings/sound/qcom,lpass.h */
 		case LPASS_CDC_DMA_TX3:
 		case LPASS_CDC_DMA_RX0:
 		case LPASS_CDC_DMA_WSA_RX0:
+		/* QAIF ports, dt-bindings/sound/qcom,q6dsp-lpass-ports.h */
+		case RX_CODEC_DMA_RX_0:
+		case RX_CODEC_DMA_RX_1:
+		case VA_CODEC_DMA_TX_1:
 			return true;
 		default:
 			return false;
-- 
2.34.1

