Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773948;
	b=yuBgGU6uWQhHp18xLPyPrFhyChl5jmpe2kxHu2c26+0oAChdHn1tEn7C29zdlgS+vs3M
	 L2CIe7dHt1iDFFza2lL8J9heFGhn+Af4bQ5mzLwSzF/w6rrt4epyBN0aOSdNWvDSihpbA
	 FJ48DqMUN71zLSoecWYbpB5SnsuZrFrAOD8WbnilGXcOy5+Ai1IirkYpIfQlkMc4792GR
	 nhEoChm48PjekIRCHRNFlfmaYN1OgDhr6Xcwh36llkt7n26kdgvIMXqsC94E6SaYW0CyT
	 lsPFrAlaiVvOrZmCtLigxhnam0hl1M7Nc+nb6n8yrKK50ARrtlJtj2MxViR9kPNp5Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=;
	b=Y+43YSfzkszO0jOZnrsQpV7dvTY1s/rKLRAv4JxulAkZb0vlMKLtRFmWftQJuiCmNSdH
	 24wCRtGSt7K2wFkI6OxyfjVzfAdMMDiXpnKAxKGyn5TQv2CYolZQn68AKNrdvXw9hfrhG
	 OFZT6IkilglacBEhzCj5lnd7Mukngl093BuWHScL37VHDAWarY+LVpohFE4HBrqaXGP8q
	 Yml4Emepk1gl4N2FhLvug4wzNvxXLDxBZzmeEYPRhAFTl+salar+qXPR+7hLqlTL4ArPx
	 pPIBWuMylbCmp6aFip3oHCspOUXGatmS48mbX2yYKO7ENBCE6Jgip9H/hMqmVBjYOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=btgCGScu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0zG1s+6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEC3606A33B
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEC3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=btgCGScu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f0zG1s+6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pRlq1242590
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=; b=btgCGScuTVo3HIOi
	20n2+6PJkPCqes+jCOi64KI+VixkfJ3TBH5o5+Ci9its4rdqWTxFtgBspeJ3mBOw
	Rr9d6svh2UAPsryItTMJzmG0wCi/YNNKQUt8UCtczv47giJudMjYNqzIPJARwhMM
	lyvUVOhk7Dmje4Aplmyv/VqA7dksTflnRwixtYn03FlLXKX67OLA/Uf8isJ0/mog
	CvCqWAhf3Fhy93Zp64WIV6K45O5vQwl6gJU5Zh/UZ1iU3YY8LiQp/rmW+5TSkkAW
	1p47LzEGGvXfWoLFitrSvIygxQYuZ+aAT6pCbg3FRUIrDPX8fjMF1a1yjLeYnQ1l
	oKcr2Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k30r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:39:06 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so4797463a91.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773946; x=1798378746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=;
        b=f0zG1s+6kRVySW2rezY1zKwG3GDm9OWrsjEJYuZW5qzRSe9vtrYSvNMIWrmW7+ZdaH
         5kptMDo++WKNTUlbkZaFCli2Gxvt9lAd9b5pp5qM/9EKVV2A7ywe0rIUHuln24CMpo5s
         MQ5yOwF6lSbeP7lwTSvJlpaabPc4OrHXBKSdKn9HCe6LJiOFOK/S6yuP3y4gFqfxph1M
         k5hm6xXZa734rQcK6m2IM9+ChkYyMH/iZwSKkUyXHzxhlAVHzWzj3Pywe4Ie9Nkz6KIW
         djyD3V7IiKQwr/937wDN7XvPW/PnWPOh9i1BftBY9loBtXxLyur8C+sU0atJ13pBmtZU
         Qepw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773946; x=1798378746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWr1CUyIx3aYLLtPp0TF4bEtus+0CkpTfyOpHUFCdow=;
        b=pgs7RAChj2Qgc2CbWZ+DYfjNgwfxngUQsylh84tRPMSpZCNNf9lu536KaeN5CE42+x
         k4+hXihfSaoGZ7mJ+4n/+mg4xK68dpkJZZXjJj9zNM5v1LIn7yu8IH8Nl13cOpTvKn2j
         V2TAdit62QrsOdqmJTDtU/Px4EPJIxZBjjHb3S61XGlTwlI553RVIgLAryH/rp8w/Dlh
         +ZLeg/u4wMb2jCjlZ+1Yftagy+YVIjoTbJQOh54JS5FrxcuX2iem9qwjqLGxg43AhQ7W
         TyLKWJvG8mvRBKDbSOQvUNbQv6/X8MPX8czTrU05kcV9+xMw4IoHyPAY0q+QhcqXrIhw
         yUxg==
X-Forwarded-Encrypted: i=1; AL+hErH6cHXjcr0NcS7pZywt2GkfmUR4VvVFnX1K5WXvo5NvaX+BYzw/4ASuntXfrEkrxcCxeoCpMfwi1fv6YDe7@vger.kernel.org
X-Gm-Message-State: AB4q+uEE+EISq2RSvnmnRk/6GI5E1ASrbYoka9oDZ0qObfsFtEHlOS9c
	iDUdJzVuLAOHbp5vo+ez91Ix08qEYB+hN1za63Q8WSQcNJ5hBhdfy+ZToD4y7I0fTqj8Wbc9iQE
	5b6WSKczVJxJL2x/JO7fAayBG6JZ9/LuE9BqK6D5v3hjhmHxYEi+pHYaVYyk/ZYMWyMzn
X-Gm-Gg: AZFdTZf7jRQhqtoD+G6QVGPVm/eQtGZ9EdPDaZ1CkjaC+fiAuwALdXPadiN56LlhjG8
	M5Nlhg+ylzv24ETzWq7fd4M5a1jBfi3DHRuqJTKDn3QT222IGAXuK4kT2Vt38mn1WWCxwZefifD
	Ftu/FofpnrssEREbyoBtTte+nsxFRImfThgJL+h1i2a6hzqyAMxaRkVRNy4YHBVX6OFOMrXmdxs
	Lsv2pCpWtUgOCtS01Qtpcg1nEoQuE8tuQQxXdfqHRoNk/GB02HE4bHh6p1sdXVvsp1p7rtE5a7T
	ssiaPGJXPx7Lup7oL8F7yRHsMqiPqlBnt1aTZkfoPGEe5B2+uIi4e+tgKEaEusM3sRa72R/7DSa
	oHfMKddo1yVLmSE49PTxIKrwGLVvNHTVPJxE/9xs4f4EbWRm0lYBVrASSEO/4/t6Ga7NURdfvd1
	MVCMpzTDZXS/ViX0Yd/qar
X-Received: by 2002:a17:90b:1809:b0:3b9:c890:130e with SMTP id 98e67ed59e1d1-3b9c8901355mr2308147a91.30.1797773946030;
        Sun, 20 Dec 2026 05:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3b9:c890:130e with SMTP id 98e67ed59e1d1-3b9c8901355mr2308133a91.30.1797773945542;
        Sun, 20 Dec 2026 05:39:05 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:05 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:19 +0530
Subject: [PATCH v2 08/15] drm/msm/dp: build DSC mode candidates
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-8-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=10672;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=SLd7HIOKtSjL4020JcJrZvxP9OpL2dHX1uy/aZIteOE=;
 b=wXrO0CCC/d1PluoNQuBeZTdrJnSi2FlprICKyBaEa5NApeEpdMg96tosFwxEqP1WaqkjsPYjQ
 Jx0d3gq+YEfD+O0hD9+bKrNjXLAj4BdR6ZQ4nsAr6+E35+47cvNM07J
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX5a78Mj6brrrH
 TVlhaIp/HbQNqUzZeR/N4/3M/YVlevMoKB9acZ0iLN8upgxykP7Zm3vzpQstDWh5PL8P5oFpfYe
 gxqw6e0Sze6W5xmLcSAXxfjR1AVDss8=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b27da7a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6s-Cf1OMX4Ql4Z0xRZQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: HoynQsSyV74kVcqdv1HD42JrnBYvzvqw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXwChBI2ntamwb
 EAvYwOneoVU5aEBxC0bCSqysIKU4oxwBfb3GawdXEJlQxfGCYT2P3zcGyMJVu2ws3SdmC1IrkfR
 aLGX2AjZtbUq2eJSaEO7tZog3od1Am0+KJnj5lHZr2FTyEnr1Nf3LGJuMsLS3Eq9G/NWscsLzZy
 7sD0OSokuomxdRNWY6NtmSLqlg9h0KYwvoi3PGzVppejF1mZjoBdQEePTuFQiII8ux/B/dWy8NB
 3viGqsSWQLlFgNsUPBZFArjZl6iI88G32lV6BqfVNocc/MtU0n7sOZ2YAQ/KEBIerVvmEKsfUR8
 95FRLbyZS34lCRHdn2RuCKcMDA5zCPSyVm/RNJ8rlintjLV5xy8reKv2/VOPQR/zSQmzm60/ZU3
 07TfodHfluDB0uA3fIJOhvBD8s8U8uQ9OsCgCC2KuQgjqWQgKhM9Re2MZ5oxxLOn/+8Z6qV6R58
 pss0ZfxCUww0DkYDdww==
X-Proofpoint-GUID: HoynQsSyV74kVcqdv1HD42JrnBYvzvqw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

Mode validation currently determines only whether the uncompressed stream
fits the link. Selecting DSC also requires choosing the source depth, slice
geometry, compressed rate and transport parameters.

Add caller-owned mode builders that separate source-format initialization
from physical-link budgeting. Account for YUV420 and wide-bus clock rules,
prefer an uncompressed mode when it fits, otherwise select a DSC
configuration within the cached source and sink limits, and retain the
existing lower-bpc fallback.

Use a temporary candidate when mode validation needs DSC. Keeping the
candidate caller-owned avoids changing the active panel while an atomic
transaction can still fail.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 191 +++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_display.h |   9 ++
 drivers/gpu/drm/msm/dp/dp_drm.c     |   2 +-
 3 files changed, 200 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 46d715de0fbf..c47173133ad5 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -618,6 +618,20 @@ struct msm_dp_panel *msm_dp_display_get_panel(struct msm_dp *msm_dp_display,
 	return dp_panel;
 }
 
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info)
+{
+	struct msm_dp_display_private *dp =
+		container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+	const struct msm_dp_link_info *trained = &dp->link->link_params;
+
+	*link_info = dp->panel->link_info;
+	if (trained->num_lanes && trained->num_lanes < link_info->num_lanes)
+		link_info->num_lanes = trained->num_lanes;
+	if (trained->rate && trained->rate < link_info->rate)
+		link_info->rate = trained->rate;
+}
+
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
@@ -847,6 +861,176 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 	return 0;
 }
 
+static u32 msm_dp_display_link_rate_khz(const struct msm_dp_link_info *link)
+{
+	return link->num_lanes * link->rate * 8;
+}
+
+static u32 msm_dp_display_ctrl_pclk(const struct msm_dp_display_private *dp,
+				    const struct msm_dp_display_mode *mode)
+{
+	u32 pclk = mode->drm_mode.clock;
+
+	if (mode->out_fmt_is_yuv_420 || dp->wide_bus_supported)
+		pclk /= 2;
+
+	return pclk;
+}
+
+static u32 msm_dp_display_link_pclk(const struct msm_dp_display_mode *mode)
+{
+	if (mode->out_fmt_is_yuv_420)
+		return mode->drm_mode.clock / 2;
+
+	return mode->drm_mode.clock;
+}
+
+static u32 msm_dp_display_choose_bpp(const struct msm_dp_link_info *link,
+				     u32 bpp, u32 pclk)
+{
+	u64 capacity = msm_dp_display_link_rate_khz(link);
+
+	bpp = min_t(u32, bpp, 30);
+
+	do {
+		if ((u64)pclk * bpp <= capacity)
+			return bpp;
+		bpp -= 6;
+	} while (bpp >= 18);
+
+	return 0;
+}
+
+static bool msm_dp_display_can_use_dsc(struct msm_dp *dp,
+				       const struct msm_dp_display_private *display)
+{
+	return !dp->is_edp && !dp->mst_active && display->wide_bus_supported &&
+	       !msm_dp_display_check_video_test(dp) &&
+	       !drm_dp_is_branch(display->panel->dpcd);
+}
+
+static int msm_dp_display_try_dsc(struct msm_dp *dp,
+				  const struct msm_dp_display_private *display,
+				  const struct msm_dp_link_info *link,
+				  struct msm_dp_display_mode *mode)
+{
+	u32 source_bpp = mode->bpp;
+	int ret;
+
+	for (; mode->bpp >= 24; mode->bpp -= 6) {
+		ret = msm_dp_dsc_prepare(display->panel, &dp->dsc_caps, mode);
+		if (!ret && msm_dp_dsc_fits_link(mode, link->rate, link->num_lanes))
+			return 0;
+
+		mode->dsc_enabled = false;
+	}
+
+	mode->bpp = source_bpp;
+	return -ENOSPC;
+}
+
+/**
+ * msm_dp_display_init_mode - initialize a mode without link budgeting
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno for invalid source parameters
+ */
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	unsigned int bpc;
+	u32 pclk;
+
+	if (!dp || !info || !mode || !dp_mode || !mode->clock ||
+	    mode->hdisplay <= 0 || mode->vdisplay <= 0)
+		return -EINVAL;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	memset(dp_mode, 0, sizeof(*dp_mode));
+	bpc = min(info->bpc ?: 8, 10U);
+	if (max_bpc)
+		bpc = min(bpc, max_bpc);
+
+	/* The controller accepts 6, 8 or 10 bpc, not intermediate depths. */
+	bpc = bpc >= 10 ? 10 : bpc >= 8 ? 8 : 6;
+	drm_mode_init(&dp_mode->drm_mode, mode);
+	dp_mode->bpp = bpc * 3;
+	dp_mode->h_active_low = !!(mode->flags & DRM_MODE_FLAG_NHSYNC);
+	dp_mode->v_active_low = !!(mode->flags & DRM_MODE_FLAG_NVSYNC);
+	dp_mode->out_fmt_is_yuv_420 = drm_mode_is_420_only(info, mode);
+	if (dp_mode->out_fmt_is_yuv_420 && !display->link->vsc_sdp_supported)
+		return -EOPNOTSUPP;
+
+	pclk = msm_dp_display_ctrl_pclk(display, dp_mode);
+	if (pclk > DP_MAX_PIXEL_CLK_KHZ)
+		return -ERANGE;
+
+	if (msm_dp_display_check_video_test(dp))
+		dp_mode->bpp = msm_dp_display_get_test_bpp(dp);
+
+	return 0;
+}
+
+/**
+ * msm_dp_display_build_mode - calculate a candidate without changing live state
+ * @dp: Pointer to DP display structure
+ * @info: Display information
+ * @mode: Requested DRM mode
+ * @max_bpc: Maximum requested component depth, or zero for the sink limit
+ * @dp_mode: Candidate mode owned by the caller
+ *
+ * Returns: Zero on success, or a negative errno if no configuration fits
+ */
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	struct msm_dp_link_info link;
+	u32 pclk;
+	u64 capacity;
+	int ret;
+
+	ret = msm_dp_display_init_mode(dp, info, mode, max_bpc, dp_mode);
+	if (ret)
+		return ret;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	msm_dp_display_get_link_info(dp, &link);
+	if (!link.num_lanes || !link.rate)
+		return -EINVAL;
+
+	pclk = msm_dp_display_link_pclk(dp_mode);
+	capacity = msm_dp_display_link_rate_khz(&link);
+	if ((u64)pclk * dp_mode->bpp <= capacity)
+		return 0;
+
+	if (msm_dp_display_can_use_dsc(dp, display) &&
+	    !msm_dp_display_try_dsc(dp, display, &link, dp_mode))
+		return 0;
+
+	/* Retain the uncompressed lower-bpc fallback for sinks without DSC. */
+	if (!msm_dp_display_check_video_test(dp))
+		dp_mode->bpp = msm_dp_display_choose_bpp(&link, dp_mode->bpp, pclk);
+	if (!dp_mode->bpp) {
+		drm_dbg_dp(dp->drm_dev,
+			   "mode %s rejected: needs %llu kHz, link carries %llu kHz (%u lanes @ %u)\n",
+			   mode->name,
+			   (unsigned long long)pclk * dp_mode->bpp,
+			   (unsigned long long)capacity,
+			   link.num_lanes, link.rate);
+		return -ENOSPC;
+	}
+
+	return 0;
+}
+
 /**
  * msm_dp_display_mode_valid - callback to determine if specified mode is valid
  * @dp: Pointer to dp display structure
@@ -861,6 +1045,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	const u32 num_components = 3, default_bpp = 24;
 	struct msm_dp_display_private *msm_dp_display;
 	struct msm_dp_link_info *link_info;
+	struct msm_dp_display_mode dp_mode;
 	u32 mode_rate_khz = 0, supported_rate_khz = 0, mode_bpp = 0;
 	int mode_pclk_khz = mode->clock;
 	int link_pclk_khz;
@@ -901,8 +1086,12 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	mode_rate_khz = link_pclk_khz * mode_bpp;
 	supported_rate_khz = link_info->num_lanes * link_info->rate * 8;
 
-	if (mode_rate_khz > supported_rate_khz)
+	if (mode_rate_khz > supported_rate_khz) {
+		if (!msm_dp_display_build_mode(dp, info, mode, 0, &dp_mode))
+			return MODE_OK;
+
 		return MODE_BAD;
+	}
 
 	return MODE_OK;
 }
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 8a7c60b3d8c6..89a52b3f0897 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -32,6 +32,13 @@ struct msm_dp {
 	struct msm_dp_dsc_caps dsc_caps;
 };
 
+int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			     const struct drm_display_mode *mode, unsigned int max_bpc,
+			     struct msm_dp_display_mode *dp_mode);
+int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
+			      const struct drm_display_mode *mode, unsigned int max_bpc,
+			      struct msm_dp_display_mode *dp_mode);
+
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
 bool msm_dp_display_check_video_test(struct msm_dp *msm_dp_display);
 int msm_dp_display_get_test_bpp(struct msm_dp *msm_dp_display);
@@ -63,6 +70,8 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   u32 bpp);
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
 void msm_dp_display_unprepare(struct msm_dp *dp);
+void msm_dp_display_get_link_info(struct msm_dp *msm_dp_display,
+				  struct msm_dp_link_info *link_info);
 
 int msm_dp_get_dt_stream_cnt(struct msm_dp *msm_dp_display);
 int msm_dp_mst_register(struct msm_dp *msm_dp_display, unsigned int max_streams);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 269742827fbc..7636da6ae2a6 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -104,7 +104,7 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
-	.atomic_create_state           = drm_atomic_helper_bridge_create_state,
+	.atomic_create_state    = drm_atomic_helper_bridge_create_state,
 	.atomic_pre_enable      = msm_dp_bridge_atomic_pre_enable,
 	.atomic_enable          = msm_dp_bridge_atomic_enable,
 	.atomic_disable         = msm_dp_bridge_atomic_disable,

-- 
2.34.1

