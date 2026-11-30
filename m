Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073794;
	b=h3SzISxBEYnmQAh72VFezbNLrH2imp9zC1pUOTPu5lVQ+gHZern4qVXI7qKbtG8++58J
	 qLBUyjCdLqGtjB505Y0A9D/bbF8efiAX11f96IpKvsBER7In6v3k/po32kILnlwBk0woG
	 Sk7RsqCTXzxZUge+EDitsWR7HzAmbfioQ4xU/0RIOxJjD479MPi3T7JtcPnfZufc0pvWi
	 Bx7TyoZ2P6U6sPBwMI+ZNURF1qLziz6BVki5GmQNcz76qZZLUzOxJi0TzIyKkUQwQQILT
	 WU+eAKU2+BcZ3n28wxst7hfPbMxcEnLDDVONlSbrgGak0jPHM/ruejU1qcnBq5QHoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
	b=0VF/xt3tL1SKLmQhL4DBbZkIe1VAYGU4e6/M41QPqRZRiKSESdeHu717M8+Jryb3rQ3q
	 AZ7SnZCrpWtW41zhlJaaNdHYTmvrVleSkbo9spJ7ezP8kUo1LgH8qncnBer5bEiJoNC1m
	 A0xa59XvWKUyQpof3qbb3KQwckkp+crk9jatcmZz4FsaKD0nfNDJxRWjiRIoYEjtfNmQf
	 XaVA5P2tXJdIw+0s4LB78Sb2UohNFYLpc3CsQBSIPhNo8b1ZtWcTQudV47H1lJfQE5LLH
	 Tw5EK0eAVEfch8LNlnymlJ9v5XJoQmpsKvhkyksBhJdtveBdBgwMaW9SMu/AvI4WdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F37606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F37606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMCq3186523
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nz8BjQY90Zj
	DAbLji0BuoKMCvbz8SQXNDy64wIluF3E=; b=UvJyZd+rBDt/wKXtqWf7QJmoaTd
	eae08j9NuIaqR2fx+zuayk2RcflOn5NSuFo7kvdidEKm3RW7aDiR/NJSwDnIyU1E
	Ii50QZSAKrm1U1z0FvTB7FCqT07H+irsxuc3qoqkUEqNeUTG9m8EqXaojHJqcjjd
	HFo6XL/3W44w1+bXPrm9uVL1vuBQrC5kMKObrdivf11Prs0sz6AoResb6/+a3wXO
	EkerV9/Z+jwnxZy3EhpnkIwSJ9EEwC18Eynans5MSKO5BydUwtAe32Cf4XDfIp6J
	1zrL/7Jfm37ucCQu6FeytiUkvd1u7nsDGYIHX6Hb6y1PyRX5VEqEGQYfmEQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:12 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9213237a52eso172353406d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073792; x=1796678592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=QxTdrHSAF+kRyM9BFjYzkDCCj7P4quYmmeuDVJ1XGXD9ACp0Q72GxDjdu4kDlwdQuE
         +87m4UNjnz3qGyVS4pZSOPLL/cbIQl5K7+xpile6sHYYl5LY4Dy7rh3tAGT+Hy1KLbZA
         qnpmdMwp7Yu9fY9b7OaEZ97A3MPP8uCFnOADoOOeG8894YZlbxd6NqEMKbitcU8OscWS
         2VOsjof4XnFSdM4GJ0BKPaWiZ9O+nwlk/NHek/qsdePzC23/8AQ89IOngeYhWy5rr4Aa
         vH+pd+iTmHCyuWp22Y0AD7eiuhMWiU6VJODS9UgQe/2keCSyXp46NikpepQqiFYJC7+r
         Qt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073792; x=1796678592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=iYcZfJNs+8KKjIpThXI8HbdmBQFqQd1ml3mQGokVRn5w4G8jsZZ2K+5kI6lJ1dIwm8
         bTGd5TW0YFWAgQBcGwsfnZb3htZ9hVBz9+d+1M/aF3K4ZgI+eeivx1bvv0lggdzYLkUp
         37d4nMcvyxjAY2HLm17lUB3wW0fTr97CkBvtRHw15eEb01QPNXkmtvxlCO5ncED1qYrN
         hwgxkS+cw0IrEr+0T1CtdzMeKMMjpV3FNFZ6KF3WmB9BnjbbZOBcf6i5DBa54HWMl2nd
         8xmyU2wZnkTP2t71yRTuYu/s7vArDqLYcdIr7hjo7G1zKrRsg3L2SG+Fc4JCOH+jHfkn
         48AQ==
X-Forwarded-Encrypted: i=1; AL+hErGcaeq2Z7SzfgteUn4O4QZQnmwvqk/odlPOYHjzS6EGdoyzSy8+EmLY07e97y71W/j4jM4g3P6Ju4Pxf3en@vger.kernel.org
X-Gm-Message-State: APuU4Z+/ggg4pewgYhZ+76kJLmy5lF4pJs8A6BQgsWl9ZPokVzha1pJj
	VUMMuf9mvYtr7zXGQqhLbrNc8UqeVbFhYYhEOu+NeSmbTwk7NEiKocNieeGJmp7qoFmrL7UCG61
	5TyvGijsA9w7qmHyy3UI6Se/EJsK68WPAzSHQriXLEAgrVm8YeaEQ9K0EAyEmVZjjnF5i
X-Gm-Gg: AZFdTZelNXLigezyUgZh5RlRkphoCBvlfhI/Go5dIFpqmTL6SG59qkPZJJlz20ugdUo
	JU3TKNVwY97Mumiz4L5JyGnEATxw5g3XFbei8a8YDV+EUIrd3JZU5KlmMmY9JKRyY2q0layqQ0Z
	w9JQFxbmoKNWvWiXL+zaOQOHr+3peZMR5TNN0mz56VdzPgT+gOf3ojeG4XtoPw7Ky4Z5irxyezU
	S3KFhUuavEFPBRTfrfA2Jwo1F3A9FSyXsOZQYpsoWh7wsYbfOYdMCsHSFN+Xgm+YO71ziQGNs/6
	pidYRMKx7l+QkpXTNPT8XwIkdlruFyYoAcVW76jjzYAK50WmZySfD8l66/Sfwwm2kvvfYt3tIf9
	nRIKdaSjBYAnQw2Zt/42fPgeaNmlA5sQNX/ZboNkB2LgJYIMUZwQ9VIHgWH7j1C5B
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897445185a.41.1796073791937;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897438785a.41.1796073791395;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Mon, 30 Nov 2026 21:22:35 +0000
Message-ID: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+q4zGi1Qeaty
 RiV/YxNr60Zk3VYshZfm+vc0A8hf4IQQXiG1qMI0BHWunaMPDiO1+Et8Gk5LBJeO0DVmbYcvqGM
 wn/dF+EFWZKznkh1/P5CyKTM/PfqRq4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de940 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=t7f8eNB_dtoVRbBvnb4A:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: 69XndHRmHu61T-s6Y2tQswrRZ9IpTZIw
X-Proofpoint-GUID: 69XndHRmHu61T-s6Y2tQswrRZ9IpTZIw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+pzmUGlVDNr6
 obSUYVksQPevgxJsh4c9HA+G395hoPE1lfIPRWF3Jhn5lk/3XFDEgq2+ewYZsegVPPPaTEkmG0c
 ljb6jT4V48Hrg4Zi7jh8rPFWYc7eD97J1YWSXKd2GPoQzUFWCxN0bXBdzpqmgf4CyPAeBaE8Yan
 SQRoiYRGmxi/x1eQyTwp/2SzoaEwIG7izar0yQc9o6taT5XunrxZ5wthl1EjaTkHLv2DXp3BYAP
 kGHmoBopZ2e3C65tWUSAEXsLkMuLL3CxPhreHTUh1387CRkXjqr9O9HYQ7CxLbUBfNWhZUIzecB
 n2dyZR9pmWZTblBCR12R9crUCvVHqH/JW8PwaMULvkwVzrcvuJMqdSkEErqFsiZIVvTeoMbDqxp
 ZlTmrOt9AUMHCgzWUM6sO+5n83XnuQ6hKyq+9e60hpPkHnBYBVOJ/17BVAmyTvsFlCWnOP3NgxP
 tWd6UKoRGHuTDxONgLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

