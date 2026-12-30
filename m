Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655636;
	b=gD0G4BDQ0m8eU1v6khiO5NMA+fofzvBKLvXJMxLgyU2ey8Z3h7tMkvQQAEdhrx59lCmP
	 vCPnex9XqaTaeb0li3IbywMUeUpaTUvbGnauaDeibI7GyLiK/W7NkISoxnWQ2+FnO499F
	 ysUMbRbxgP5x8ROAjeg1Pssuy5xvktD8H4XOX+YtxB/ulHh4XnMWPw+v8JGckHu+XzVB0
	 IJV5OQga/gZcH3UWj28XsHk381P4rL+FMmFKXOx3F4XVizTTwhAJoe99j0HSDapLEbCsc
	 Cx4inZI5yRjQ2+H86z0V3b1OlS+/RTfY8PIoR6YMkTiFtOTTcUGzi8cOaQ/UAG6DDtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
	b=F/d9QyIoppTH9S96m8X1DGzSXIYPfWoOY8t6yeagjSLnX8GGioRwy9vyIGtn8yVyiTZZ
	 xJiLvhf3naTuYTMbwaGBwrufxqOPNy00Jq4Du6wuoynSPFn+aEhqlY51kz54ehfnvp31r
	 bSUECBfZi9jVraDgxC862BcNPy6yM7Ne1o7I4q0bEm/ieQ7nzDA2UIVf1W9br7wzHuOLa
	 fpd5kVWPDo47KvgbHpQdQDa5APHua0CRcvFPvYD2Nl3cm/Nyqbvem2P+tieBH8o+T1rVD
	 CmwcHesHp33OGP48Xn8lr1PZcE8nckp5beE+r6mCKuRDJdqGyZoDxT8hzJIKPesgfaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X3h1DaeM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lvd4193s;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FD3606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FD3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X3h1DaeM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lvd4193s
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQBNJ3620647
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=; b=X3h1DaeMiB1Iy5k6
	kMqrdlbQ8HM1PfWUlxgXsJg73bYpYjjQTXHMDLiL5fxfMEs3IqNQLFq7npZp3iLy
	1aqBkQjZD+V0TDKNsrKDS0bfst9ZvqJwZQMnI7Xhjt3crDsIZY9aPTQAwSmY3bMq
	YVZjx4Ujdfn4XNCziS7lCIX5SdZZ4wVgSHSDVFtCVMTfcNP0BcE0xWkYSrm6kPfG
	4fdK4SSw3ENL175UtZfBNNAnx1zs9BYY7IpudxlfBWsZrb07sMGQXDZMdUUgpiDW
	dBT3p4VMrFgd6M97nEtmmlW38BnWgevxbs3W5hWLpdstAwLru+yjbmDFobY+6WpO
	4OK3Dg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hqds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:33:54 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f71af31576so67506685ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655633; x=1799260433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
        b=Lvd4193sEgE0RaVEPIo0XhaEkXlJF2QQHJ4oXm+12bOexqMbewjZyJlnF2P4H3P7EZ
         bHz8K9BGFwbEKW3lhBBT46BlNJQYVKu3/bt9OpdAF1xyCPwnLeK+Dho8eU41m4wifPlD
         gXiI7jG/WwurVqu1oFcg9EUwFAzxHarroKVSSJIr3FKIEMx5RjOkdj/zS7Y8o7F4w1c+
         ZnnZPOwLOHbGtdr6H+RgorWV6FdMF2dwAl0HURwsJN2AxRZqazBN7H5GOE+ab/UkAo5k
         bujjz5DUJTw1eDkSao8syg3T0flKVPYiLXxNzmFeNLau6L5oqCjQoFQePQqeoBZDnA0G
         uckg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655633; x=1799260433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
        b=wM8Quw2ef63mU+84pAZ6LH0yGyJ2tbOvvg/Lqy504hW6KJxMZb5R6poXYYfH+Twm3X
         lyUCefw1Mr/zE2wFYaXtPIFYGItClDaSBRc0TYejeqDyec6EuAbJNqJ4ZpOMr+yGaNOE
         WL9AAeM/XPXmsTUKyF/N8BlM/CeqNhrd4sF4o2UqZXpZw1Bjt963ALieq9DUmFAQmlBc
         70imj2JY9j+LjAZfUJPFBqgRrj2cpwrxASShGYkcATovZa3BzuN3PYEATgKGL5BPyMpi
         Ro66z3TSrzEagvPwz4uvex3LZhvqKE3kmviT+coZLyPZxa6TBZUnjBtbTiSC4zW0kkJ0
         FFFA==
X-Forwarded-Encrypted: i=1; AL+hErHSsqZPpK/5SeLXlW7+2j0LcZ3/KzBLnV/wVc+8016cl0G2SElkdgfAjxbd0sXpP5DY/ozExqXwduGUujP2@vger.kernel.org
X-Gm-Message-State: AB4q+uFhyCvwXOnRMBUiWmHZ4ifTgjPyQfuXOABpFHmsqK12ZNwaekev
	wxzAfvs+KOVyj+Wl3aSk7yKXFG7KvvBmQA+PqXDZWT7vISodofZaA5FtaMV/4D5Y4ZErXoAgP07
	Gu3FiQUkKSiLd6vYImaTLV+K1k/Gje3yrZnQg66x2c8IJFhGNLFyd/i+F/bVYhW7tWz+8
X-Gm-Gg: AZFdTZc0qgZtngyjypQcTg+Y+pRxMfrcvrBi4VJzeiAzfhQWyQGQ9WPnz3BDhrktXO+
	g8FWZeANwVlkhL8t00gr3+JZoFeq/Vp5xUMk/GYpdIhWXQWJSrp6+Pr3lIvggavF3qfiu9waXWK
	cVM0AzVQYm2dfoWvZPhvTFTgIIcvc4pKxxZArXwpMDxHtd+UUzz9pffyrRR+BeOov2LQpsEQPZO
	4EPbBCQomfFQRTqFqlenkxOCts7v+jyhvFqtJWnfR9zw5/6N9eM3jExGqqySt+kv/R38HJPk9Ot
	ctrP+dlAtp+YbzEw6HO368bhxOYfCJqE6gYtdUDt1saXFnG1Kx9kjRvhch6fdvBtsw7f3yeizq/
	DrqVqCa73wFrcBsvaWY+01Ba+R0mhgs8qbHp2PwEqHWcJET0ywsj5I2uDrbMNkxjxzF9gXFPxGc
	1WnlF5kMHwEAoj3dISjAX6
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id d9443c01a7336-2f772370cafmr215325545ad.42.1798655633375;
        Wed, 30 Dec 2026 10:33:53 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id d9443c01a7336-2f772370cafmr215325345ad.42.1798655632755;
        Wed, 30 Dec 2026 10:33:52 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:33:52 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:37 +0530
Subject: [PATCH v3 01/15] drm/msm/dp: add configure mainlink_levels base on
 lane number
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-1-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6234;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=S2kaII1HyXPOfdnU/9NdqjeCuBKkEDOVod9TjIC5Sfo=;
 b=ChYwksaIWXhn4Q7cskVLvRFUOaezv+/8KTnndK4UYOcsNteDbn8Yjb3NImtmnlA53MCsEdACp
 d75y5RGhmFRC0YQRzsTX2wR770OCkRNrQ6b6AQULMeU5jREFa2Pq6Uj
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: LWTE7QWE7l-3kK48wDxo3Hoeoq4-am-F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX/Mhz6rEmIpV+
 3y3nrny8tQpWJbCGgFPXTU3KRNcmbG783nkOfVUDmFvJkDwg2ujW5nL4AQ0223+HKenMHcuZkPb
 Y4QzlCGRaEbTls+TsqBBcpXmfsC8mlI=
X-Proofpoint-ORIG-GUID: LWTE7QWE7l-3kK48wDxo3Hoeoq4-am-F
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b354e92 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=JBrycBiVwjGoFAbohf4A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX/7ooVvXRwIvl
 Edvc/cTMaIgedO+mBGggXJmeTywoMvxbirsUZqU17AQ2627hVnu8SCXhYT+wx+SxO6kBKBFKow1
 a0vBj67j8DE8HwmRzcq2JH1GvEcK1jQDA2V2dbt4OsnDKfodx8ojyjp6azhf5rvhdJHPmFEHZVE
 4infAUBSnmje8zcul8amVON4y9Ncpaxduy+JP4NbLVpoBPpae/mYR2Okg6tnFf+XNJS/eGfC/St
 B1j6BqInqx0f1rj+AB47USTiUBYQtiMpylZV08QzJjWPXPxG5gxOR6h4M7hbSPqL1GxiImNlTjp
 ZR/zTcPNMmGrR0AuxcsmURR5lLavjBgTyTW4t18BzlRs5J4u40Hqp/M2yKCBkvrrDV5ApTYcTfY
 szGgdLa87sBc5PaOAdsL+HBKkm7H72OMIZJrAT3h4hYE+KeA4TzUsopVsSbr4CZL7bHdiAoAq2L
 Ec/KRCHHXuBH6Yj4s5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

Mainlink_levels determined when two actions to take place by hardware,
a new BS sequence due to start of video and a static HW MVID is sent
to panel. This patch add function to configure mainlink level properly
base on lane number.

msm_dp_ctrl_configure_mainlink_levels() duplicates the lane-count to
safe-to-exit-level mapping already written to the same
REG_DP_MAINLINK_LEVELS register by msm_dp_audio_safe_to_exit_level()
in dp_audio.c, using a different (hardcoded) mask. The two run from
unsynchronized paths - link training/maintenance under
dp->plugged_lock versus ALSA PCM prepare - so they can race and
clobber each other's write to the register. Drop the dp_audio.c
writer and its now-unused lane_count field; msm_dp_ctrl_setup_main_link()
is the only place that needs to program this field, and it already
runs under the link's own serialization.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   | 34 ----------------------------------
 drivers/gpu/drm/msm/dp/dp_audio.h   |  2 --
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.c |  4 +---
 drivers/gpu/drm/msm/dp/dp_reg.h     |  4 ++++
 5 files changed, 30 insertions(+), 39 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 4828b4399aaa..dee1510df802 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -201,39 +201,6 @@ static void msm_dp_audio_setup_acr(struct msm_dp_audio_private *audio)
 	msm_dp_write_link(audio, MMSS_DP_AUDIO_ACR_CTRL, acr_ctrl);
 }
 
-static void msm_dp_audio_safe_to_exit_level(struct msm_dp_audio_private *audio)
-{
-	u32 safe_to_exit_level, mainlink_levels;
-
-	switch (audio->msm_dp_audio.lane_count) {
-	case 1:
-		safe_to_exit_level = 14;
-		break;
-	case 2:
-		safe_to_exit_level = 8;
-		break;
-	case 4:
-		safe_to_exit_level = 5;
-		break;
-	default:
-		safe_to_exit_level = 14;
-		drm_dbg_dp(audio->drm_dev,
-				"setting the default safe_to_exit_level = %u\n",
-				safe_to_exit_level);
-		break;
-	}
-
-	mainlink_levels = msm_dp_read_link(audio, REG_DP_MAINLINK_LEVELS);
-	mainlink_levels &= 0xFE0;
-	mainlink_levels |= safe_to_exit_level;
-
-	drm_dbg_dp(audio->drm_dev,
-		   "mainlink_level = 0x%x, safe_to_exit_level = 0x%x\n",
-		   mainlink_levels, safe_to_exit_level);
-
-	msm_dp_write_link(audio, REG_DP_MAINLINK_LEVELS, mainlink_levels);
-}
-
 static void msm_dp_audio_enable(struct msm_dp_audio_private *audio, bool enable)
 {
 	u32 audio_ctrl;
@@ -297,7 +264,6 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 
 	msm_dp_audio_setup_sdp(audio);
 	msm_dp_audio_setup_acr(audio);
-	msm_dp_audio_safe_to_exit_level(audio);
 	msm_dp_audio_enable(audio, true);
 	msm_dp_display_signal_audio_start(msm_dp_display);
 	msm_dp_display->audio_enabled = true;
diff --git a/drivers/gpu/drm/msm/dp/dp_audio.h b/drivers/gpu/drm/msm/dp/dp_audio.h
index ce2342856adb..846c332857d8 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.h
+++ b/drivers/gpu/drm/msm/dp/dp_audio.h
@@ -14,11 +14,9 @@ struct drm_bridge;
 
 /**
  * struct msm_dp_audio
- * @lane_count: number of lanes configured in current session
  * @bw_code: link rate's bandwidth code for current session
  */
 struct msm_dp_audio {
-	u32 lane_count;
 	u32 bw_code;
 };
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c19146163e39..b673c7b84f15 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -498,6 +498,30 @@ static void msm_dp_ctrl_mainlink_enable(struct msm_dp_ctrl_private *ctrl)
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
+static void msm_dp_ctrl_configure_mainlink_levels(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value, safe_to_exit_level;
+
+	switch (ctrl->link->link_params.num_lanes) {
+	case 4:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES;
+		break;
+	case 2:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES;
+		break;
+	case 1:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE;
+		break;
+	default:
+		return;
+	}
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_LEVELS);
+	value &= ~DP_MAINLINK_SAFE_TO_EXIT_LEVEL;
+	value |= FIELD_PREP(DP_MAINLINK_SAFE_TO_EXIT_LEVEL, safe_to_exit_level);
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_LEVELS, value);
+}
+
 static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
@@ -1927,6 +1951,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 {
 	int ret = 0;
 
+	msm_dp_ctrl_configure_mainlink_levels(ctrl);
 	msm_dp_ctrl_mainlink_enable(ctrl);
 
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 012b819d909b..95b00d416733 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -819,10 +819,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	rate = dp->link->link_params.rate;
 
-	if (dp->audio_supported) {
+	if (dp->audio_supported)
 		dp->audio->bw_code = drm_dp_link_rate_to_bw_code(rate);
-		dp->audio->lane_count = dp->link->link_params.num_lanes;
-	}
 
 	/* signal the connect event late to synchronize video and display */
 	msm_dp_display_handle_plugged_change(msm_dp_display, true);
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 36cfd94ac162..a82261c7a19b 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -203,6 +203,10 @@
 #define DP_MAINLINK_READY_LINK_TRAINING_SHIFT	(0x00000003)
 
 #define REG_DP_MAINLINK_LEVELS			(0x00000044)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL		GENMASK(4, 0)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE	14
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES	8
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES	5
 #define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2	(0x00000002)
 
 

-- 
2.34.1

