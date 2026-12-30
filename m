Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655644;
	b=kMwH+C/cx3fykul1pxFmNHbJRJ6P6rPZx6ZWwpL/ZMNd2rWN1/bI9EHJDJg9kIRW7xsK
	 /91P5HgN/yNJg1Z7NDMVSuqSKv9dgdRqOHeGlrTq5qHCsY8NUE8rU4uw+wYFZ81w6anUc
	 SMRWDRVeNbTb/K4dgt1TWRoVY4xzl7cZRftQk2ftOKxhQgiKudQ5oFp/jWx8xH8e7VoTB
	 UWduwVZhlAkf+0Pu/uk2MvfwbOm8ExrAg7DSYNGaVAOL26dJ/LHi9d50RcFDOkhXndjug
	 LEMlsIDo8HrysHozJGeT/z8uv+5nIZzDhoa+2wPu5o4LUjep/nyCCqIEBSw1X98vjvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
	b=AIyplFCaOcO8DKCiUdfX2gJmDBFNgTvbnqMIBNmsBXg6wKzpiGB+W9XaPeYR/OxluZcH
	 utBxJGJ2NVB6QYhiPbJgcRfH7U8dZ+hoqaC1tnPiAssEUS9m1T1EUyxc2xuM/cGqz6LOP
	 qBGtmZB8S3E8I3nMh7z4nLpGiAcB5ITSMWRxaAwBFbR2KHM+aUmtXs8sFXKfBuidW6hnX
	 4XdshN9i1aHDBxOtWv8t7UitrRT7xRLtQDLoLbIxSnp1tsd1kFv67Bws4hpmRCTD8hJhb
	 bL+VxvLV4VlxGWOyPXq+oj4ZUb4+Y7Vq4cbua0cc85dt+bkjZVFc6i4ylC9mll3l5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyNEStdh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz5NGC2A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AB6606A68A
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AB6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EyNEStdh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz5NGC2A
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIPtxK2535412
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=; b=EyNEStdhjBO+xoCb
	548JFkw1pWbix7lcU8AN9GmA3S37kHhEPrRQeHukr5cmC2arMzKyRckqVLGNhObC
	JpNAEhNbA41ZhtPTvIQdMFNx8sFXbuxh4PdKENEW8HHrHiXbUwX3+JxednGq15+G
	VYAoXpjQmYJ0CerIZ+cDmLkrDPQGassUVoyvySE7/AOMebU680U4W+uVVisckGD3
	cVQ4mOV2Y0IBg4xEOm/IDKMQC8A7LCDc0zoK5Q4dwpQGW/U8P1H8DIhT2CUmA18g
	tQcENyCPt0jwxdQmYK4tqMfAm+xd9N57QypGqU9ljWbqG4u3J5ARww+UpVYzhRbp
	u9F83A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayt8bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:34:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f775b08b46so55054435ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655642; x=1799260442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
        b=Oz5NGC2ARnRNasjNyQBcC5Dwq8BiAP7pzmMR65OUy0COB0nUchv2kJM4Qg3H+p+HK4
         BjR6Ustaaa//sZY6kob7c162KjQebLgqenveAd3uI0w4WG128Oz4Oo00CzJkb+s6FfqB
         Std6UWdobqhF1+3DPX5RzSFosrd53LknFEJo+SVXi7ubumZhr9wPeEGKiZ4hVbQaezta
         OQ51Z8lZmqfjlVO4k3fvtyOUNdUuznUmRBgnVdUBB6t5jWmZK12gh6AVproTnL7+r5rA
         skhnMlC4C2ctGT6Wuh0zXKUsyMulfLJTLhoyrs7H7QYx3ec3iJxZzyJhNoU/ji93nr9W
         xjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655642; x=1799260442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/YHgLgNj3ENT8HV7cG4U3H0KNf+4LbJCdwqlxMy+mE=;
        b=qoCPb8N+/tTHUBseMADt1D/lCndDpRhr2jYJGr1WSDkRs+QIjWBtI2NjPWV6R92gZ5
         DO+hCGkPlyJ//dPjG4sMJRJunZsEimaBUwsRjYLFF3zJRJ2IDW9Ydu3iwkZF0OGEK1Fr
         cmBrmWV3Q8m0u3Z4pOCz2VTqwgw165ygCIZqBpBqFG87KBH5fyJ7iQG32IW63845Jfcb
         LzNnj9HB2UWlYX92BeXa2qFtRkwJJWbpGGnDhsZ0GqLZEF2idZQl5ti4fdLYbo9o76Tv
         DtLPLVjARusxK/y4nlkYwQziZqADjxvaClkYNQh7a2gM35q7fZiW8AMNQEzddxrVtqB8
         U60Q==
X-Forwarded-Encrypted: i=1; AL+hErE6UikMwQYKeOw0rmwCPoiY2HmrigoFx5fn/rrfPFHduzaoLkafCOzSUs8db66HitarUSev4SftAadrLPI3@vger.kernel.org
X-Gm-Message-State: AB4q+uHnapsYvRNuDn5VGCHdGHquUco/EXQDob3k1aFfJ67caZh31Kzo
	vwYb5g6j5Hr8VDG29kxdYYH/SxPkALZrOumXBK1Y4X1oGaGDE/oc2kJnbSE3DHAI1HvZUelvoC+
	7JONo8bg6igX2Fv+nE60EVisRAWMU6GKrkNFcA52qOJhWAswAsBR29W9JuLDyy9XQtcXp
X-Gm-Gg: AZFdTZf2NB3jKl4ajt37p52qntdElx+vb239SGiOPYqrQZAMfjDF0usDPEFN9/FbaT6
	rbPjiijQXzs2zv0DQhXoxrJi3RqQ4duHs9anoxhp75n23pAsWH5nUI9Kl4t3Uej3YVTNR0NsdCi
	CLVwkqGi/12f3dVhTkVJsYQOHpnVVVQenJXzd/cyFXsupMdOGhDO0eG4/HC/F45/v3bvevs8h2h
	N7INdsbUr2w44E0z+rioGaCaZwpOZJh7kr7+9XJEcm9AzyVsi62ckKpPLozQHihVxIiFBnu4OJk
	qjbGwAts+LiEF1kSn+06Bp3XfIqxHj11YRMNKSCsO/bzzwjkHUQ+jOhG8kEL0BERMlywh0fvU4J
	iMs1ZrgrOwBGhsbu7MTnaUBpU38rc9Wdq24NeYdkl/HLVV4uk3yGJ8hhH7y9yTtiUQ3lyVs26kl
	r1Zzq68kMXkEKZChwIj5FT
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr216216575ad.44.1798655642435;
        Wed, 30 Dec 2026 10:34:02 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr216216395ad.44.1798655641987;
        Wed, 30 Dec 2026 10:34:01 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:01 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:39 +0530
Subject: [PATCH v3 03/15] drm/msm/dp: cache the sink DSC capability block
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-3-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=1894;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=0jEEJyHTa49q1062jNx2fV2S3RnWOpm56pOQAeb7aUY=;
 b=dg6slSp/P+RbZg0VgDpmdgsXqdef4MgvwdD3P21soU0QHjzkBdSkbcXo5pxuPlVc7nKDHGPws
 yEU9FuyC3S8DvCjPQolt7oomx0HBGSFLCMiHAyt30YXfKs9M1euqBzG
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX/mRKicSZYPdp
 StTYnuQtG0vS4FB9Sg3N8Lvjt+qcfLCJIhVcIDreH0VGt69k9rGqdiDAl8+qaIwXQI079ai7f2u
 tFRiSgfBZ8582w2W0d3Pr9aEhYTBeG8=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b354e9b cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 65EcD9CDEdQzMmj3_OuSaCTbTjl9FTOs
X-Proofpoint-ORIG-GUID: 65EcD9CDEdQzMmj3_OuSaCTbTjl9FTOs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX7Ib1jleWCftS
 seL0AezN5H9g3O+U/LAvV+E6cSdqypoRDM2sVwkI/YIq2Y2H/y+kixrLkc1FJJ7OridgwGwfNG6
 OFlJ2m1DL5dsMP6+set/KsfncN5icnaEGD8+rUIOvfefkpHik0QqSz4kTjCal3I7A3TrXK4tdqk
 t6CAITDyZghhmfd37G190ORExfKj+mYt1z/yBBrE3VGDnLGyJEgFNXOkDBjFH3/wOektkNsJv3k
 lf0Qz8b6vIe/I1Xm87MJ/SjyVvIX6ndCmgaucpi8E0KNBVEvNp1my1Q+ULZMkt+kRTgjE+8JykR
 tT2AZpVuLnIUrTfgXvjRsIddqFs51qZlIsDSRat3+FeT9U0y7eBVL9ItSvpYI13WaZIyuHWSx5z
 3ZtxNU946OR0jLho8XWgueI85Q41Qa25IvrJuHTxFOO9uiKgr1wlYkkhNQxkiwLVmjVz8yQzFNN
 wy10ud1IBBn9Ls2lmFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

DSC mode validation needs the sink's DSC receiver capability block.

Read the sink's DSC capability DPCD and cache the raw block in the DP
panel state so later mode validation can use the standard DSC DPCD
layout directly.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 9205a5a59ee9..dde2b0a2fe72 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	memset(msm_dp_panel->dsc_dpcd, 0, sizeof(msm_dp_panel->dsc_dpcd));
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
+
+		if (!drm_dp_dpcd_read_data(panel->aux, DP_DSC_SUPPORT, dsc_dpcd,
+					   sizeof(dsc_dpcd)))
+			memcpy(msm_dp_panel->dsc_dpcd, dsc_dpcd, sizeof(dsc_dpcd));
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read DSC capabilities\n");
+	}
 	msm_dp_panel->fec_capability = 0;
 	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
 		u8 fec_capability;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 365159feb3af..38b08a157565 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -47,6 +47,7 @@ struct msm_dp_panel {
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
 	u8 fec_capability;
+	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

