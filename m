Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655706;
	b=iluZPCTEj/6jeVs0EWW96mAqMFzu6hErkcU8sszROUXKNkFwqcM+Iau1dyNJLO5atzlx
	 aclbmZNbH0lGoWGxe+moqMSSKEWqj54jFlOTmvXd0tT3KdSMNLqLbMgzTPV2FE//Cl7qi
	 nZUalC77Ni8K6CEq2Pf8IOR8bxBWnsh1saEhzgtIetqusEz70qvmoHwNqVzAe5rMeyLGP
	 Xb7yMiqcJIwqpyeJJ6mJY3/s/pKXnNSkv/QuUrJeqJa7KwAcsEr3cps0AxzwkPP7ZtPOq
	 R/mTrTqm2COSoO/l/5y8zvzanz8tf+4tfDPojKxN/t7SUGh+VeJTP+RdC/xb4pOsIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
	b=qeb6XRyV7egUwdd5s9ZkM0UISEqCvRAe6M1PKkdJM6gumGLF55pxHk2Imlomw09z/gMh
	 BVGC4gzsq/GwPsnGP8W3+2QMZGbgED6a34wwQw5q75pGF4QHOR96NewmksVcJSHpYpFek
	 2vyEPJSSE0Joj31bz1b0nOX27O6a2pTe8oji02pF4EAudmdGvPCaJjGOwv6o9khlrZZgr
	 ejq80ftlyGXtsdsfLvXPHEFu/bJHuPhAdXLVeUtqf6bU/eNsqyQBHfiQnuMNS/PBgYyKC
	 gMfNGAJDnnPK1dXEkWCmQ6v5AYkpaOsq7WMO5X39wGl41Y7qPrd9eR5oTh9+TTe9bQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gmLSOA/n";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxrkrhbB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94290606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94290606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmLSOA/n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxrkrhbB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ7UM4097247
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=; b=gmLSOA/nDS4o4rIy
	La96CpCz5nqlfbL160R4I9KzFSTDKCC0Q8zGGHyNAu+/mySl9UA8kcBZtDWmNDQd
	UfsQIJVSafoklpynEDkgLYseCmzgVC9RobNGm0ABjv4ph7IsfkdzvR60TzHKAEeR
	ojNU2RVesJ96HiHuBNREto3sDO5YbF4N5k2nEEby5HO/A77u1H3TjotFbt841z4/
	H7S76s2hPzHscOHgBoQWaP2qMCpG+G1ntgmpeZflqKW1ezt77GD4/076KdX2qH/e
	vBNnMnBgBsXJRjwTp+Z2e6fqypT4fxqqKI70fIy3xYfXyOrguSPJ04gOU+M0P6SG
	RaKpDw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1rn17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:35:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso4772304b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655701; x=1799260501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
        b=ZxrkrhbBAfaZKWJ4pSRJphjoJxX8xulBoYxqmx1lu/QmBieQEa3fdrbvo7nUC6r2gE
         xWlPvXq07V/K5djhWHDlcKjIDjHnu4qg2/fDdsOetUpfHXwfcZkuAckoyne2TdUn5Sfb
         8CkhHz1aQOBUTJvpaXMUzKKn8WbxDZsX3xA5EZ56wUs+qgPZdGVmn7aHJQxD0ZkCV2db
         Gfueex3JtImMCbkzyvEy5IMst29vAS+LGqsVRx/AzR0LFczFnYL2ogsMW4KPNcQk9jbz
         SI5JqBu5bLePaQQXKRkckjJFtJy9I+NqxyTgtfa6udNMMyBG+QFmHFK0Lq+T41ZkixGO
         GUQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655701; x=1799260501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YyOwwLot5YOS1LmAT42DSWbu2hiX+Gxsk9UbEZMhLWw=;
        b=GARFAVs3kPUfz9MAdHfQWObqp1RrYJL3hq0HA+Aei/ICOJP4XUKv/2dIxlw4QyUU4W
         iKSZeoZmqvp1unLhBOkdydVRAUjmqO6IGMpF12l1B4vmqspaIj+YQrmDiFBxz5hyGDK+
         UlTUSUCB4c0ndeshV0k4XUgejmElbyBnTKQoh/cvuszdS79AIB/5jDd82j3egUYHmMP2
         naZ5E127wMVr0Ja8CUqnkldk7aoU4BYM9OAdabi6mlZnyo54T4CNhj5/n7ZY2IQaPS7W
         jCREhjVg+KOaaC2HJFWu6GmGDQbkHHQbZVZXYXoUl/Rior+fbjttkFH6xSuGImsv+Ema
         AHhQ==
X-Forwarded-Encrypted: i=1; AL+hErFZP3DCdSDY+Qa+A5OgzURvbhGqm3niwTSeFdxxrrvU+ypS4HMRF3wAjQlEVckSUOec1oYo3eIrbVP6EeG0@vger.kernel.org
X-Gm-Message-State: AB4q+uEOH6mOETVm3YQCph65sDATJa5FrtkdS+8iCKXl/1HdssNDkrYm
	wVRwbWOG6jLf7tEx7r0IoPpbDZEcRToFtPTXoRAJ//892U9wrbR62iCs5OKTfrYscFIovLGHBGA
	d6HZmwwBzamEkJAoDTcqQD0Al+sdRgWCSa9lKLhwoWHBdaYd/GAc5G4TlAE/GBj+6Qk1j
X-Gm-Gg: AZFdTZeHHlOdiDR7R8KH2hLnza4kgYi8KoA3Y7krd7QxK4GNgTAbZg6PSxLCoQLVLpX
	rcXj+RHddQCdHPUxAJeHtdCepet05VoXWsP67QzaT5EODho93Hu9oYT+ABm9UaUyD8R3NEU7b1E
	WPMEvK5h2TymYberLLTR42rgv6O8/e4KM5wJEjZZ9eHiTBD+g+w5+MpA0TkqBSw3fBmLwXk752N
	mPDrGP5SslB36CyjiXyzXhJkxTbLGHZ0M3wVZid0k9PZ6sTh3gE3mroS9xyQtkZnPjccdwH//LR
	Z6bB0BBXTIakJL7dkabl739YZL3ATEtSTniVMMNQ6ZYGxY+LPyCgBgWNTWrgP1wUmKZsTFTQSYh
	eC07iAgR+EOegZen7TITOiomnFy9GQLvk/M4/8+75p78yrQM5kJyI2e1YLK6ktgwRCkUmiCba7F
	wmUKq/iPFw0iN/Bi3pQ0JG
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f772129431mr197300945ad.37.1798655700725;
        Wed, 30 Dec 2026 10:35:00 -0800 (PST)
X-Received: by 2002:a17:903:41c1:b0:2f7:5b24:36b7 with SMTP id d9443c01a7336-2f772129431mr197300645ad.37.1798655700080;
        Wed, 30 Dec 2026 10:35:00 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:59 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:51 +0530
Subject: [PATCH v3 15/15] drm/msm/dp: clear MST DSC state before AUX
 teardown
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-15-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6392;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FUGlRY17omq8RtRO+fbOtnsACGR82AE0pA5DEDvRrKA=;
 b=xBkJMUiD3uF2TcdiMWZhBBJcWxXxx3/E02b2UAiLJUGJ5mrL3j6WtdyKIJMQHezSdh2xseOGL
 xFvpxwJMFPXAKpE5IPsUB58qU2lt0pvQs6im1qwpefAFtg/9gYOB4MW
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: vsgFwpMhbMsh-j27tNRd5RnXTNOL9Ej5
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b354ed5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=O8rkq3X0JvQfXlpbtD0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX9u19cBY500ED
 71o2yY+Jpgs2dWTimkan8rQYqgykTpa3Pj3v6y8ZlE4oCnfd8k9ThMzxv3SwYZdoqF8hfrgMx0I
 T0ywka/wqMUmZQHAfW3/LOc1D47OC5h0qel6EmJ2IYb0ed+a4TxPV1+cZW7pjzAA1VYcFgE7+l+
 v2HlifYicEz+5XR9ORF9MqEmJ4g5wvE/wD3wZkOMPKVxG79QIMrlUFqFNGC99a5emE2mgGSR3nd
 y/9p4FaG2leB98h0vHOSsJj1sVA7+VSRuTlRf0maSmSjMsOAdMFbM1a0eDiQaAzhh3dKM3Ly1Kg
 Qn7555ZdaCMFoBV2NXRpVv5oB6s/rNRIeTAcHDeHJCB9X0kYJzF71uP229GUHKhqojj5jlzMIdu
 TWfW1dSHtgSFp05oJ5nhB0FKz+jBXDH+xo9l1OfYKUo36eobpLD65n5v/MWL8yinFqD0ktPzn2T
 W4I8DxwuXlK2JGBB0Ww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6caO4tPXOUJD
 pmTOi213z4KlV8i3z3VvEpw2BTtWlQTlEifI0bJe9WLIcjCu3DvNyKnB4PSXh2dLAwCvWilAblj
 jlaIw+yj+pTDwPvGhOV2SGS5EB2UvHo=
X-Proofpoint-ORIG-GUID: vsgFwpMhbMsh-j27tNRd5RnXTNOL9Ej5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

MST topology disable and HPD unplug need AUX transactions to clear branch
decompression and pass-through state. Disable the MST topology before
turning off AUX transfers, clear cached DSC state while AUX is still
available, and avoid redundant DP_DSC_ENABLE writes.

Keep physical branch decompression enabled while individual streams are
modeset and clear it only during full MST teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 25 +++++++++++++++-------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 42 ++++++++++++++++++++++++++++++++++---
 2 files changed, 56 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bbbabe2dc588..6a110f98bbe4 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -560,19 +560,33 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 	dp->link->link_params.num_lanes = 0;
 	dp->link->link_params.rate = 0;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (!dp->plugged)
+	if (!dp->plugged) {
+		msm_dp_aux_enable_xfers(dp->aux, false);
 		return 0;
+	}
 
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
+	/*
+	 * This handler only runs on physical unplug, so the sink is already
+	 * gone by the time we get here. Disable AUX transfers before tearing
+	 * down the MST topology so drm_dp_mst_topology_mgr_set_mst()'s
+	 * DP_MSTM_CTRL write (and any DSC-clear writes) fast-fail with
+	 * -ENXIO instead of retrying against a dead link for seconds.
+	 */
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -587,11 +601,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
-	if (dp->msm_dp_display.mst_active) {
-		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
-		dp->msm_dp_display.mst_active = false;
-	}
-
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index b45b9445e1a8..c0ca50930860 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -662,18 +662,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
 static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
 {
-	u8 value;
+	u8 old, value;
 	int ret;
 
-	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &old);
 	if (ret)
 		return ret;
 
+	value = old;
 	if (enable)
 		value |= flag;
 	else
 		value &= ~flag;
 
+	if (value == old)
+		return 0;
+
 	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
 }
 
@@ -716,7 +720,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -958,6 +963,7 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 	struct drm_connector *connector = drm_atomic_get_old_connector_for_encoder(state, encoder);
 	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
 	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp *dp_display = mst->msm_dp;
 	struct msm_dp_panel *panel = msm_dp_mst_panel_from_encoder(mst, encoder);
 	struct msm_dp_mst_encoder *mst_enc = &mst->mst_encoders[panel->stream_id];
 
@@ -965,6 +971,26 @@ void msm_dp_mst_stream_post_disable(struct drm_encoder *encoder,
 
 	msm_dp_display_atomic_post_disable_helper(mst->msm_dp, panel);
 	msm_dp_mst_set_decompression(mst, mst_enc, false);
+
+	/*
+	 * msm_dp_mst_set_decompression() deliberately leaves the physical
+	 * branch's own DP_DECOMPRESSION_EN set across stream teardown so a
+	 * sibling stream sharing that branch AUX doesn't see it toggled off
+	 * and back on. But once this was the last active stream, no sibling
+	 * is coming to turn it off later: msm_dp_mst_clear_dsc_state() only
+	 * runs on full unplug, not on an ordinary DPMS-off/suspend that
+	 * leaves the hub connected. Clear it here instead of leaking it on
+	 * until the next hot-unplug.
+	 */
+	if (!dp_display->active_stream_mask && mst_enc->dsc_aux == mst->dp_aux &&
+	    msm_dp_aux_is_link_connected(mst->dp_aux)) {
+		int ret = msm_dp_mst_dsc_update(mst->dp_aux, DP_DECOMPRESSION_EN, false);
+
+		if (ret)
+			drm_warn(dp_display->drm_dev,
+				 "failed to clear physical branch decompression: %d\n", ret);
+	}
+
 	/*
 	 * The port's dsc_aux/passthrough_aux can be freed on hot-unplug; drop
 	 * these cached pointers now so a later clear-all pass can't dereference
@@ -1219,12 +1245,22 @@ int msm_dp_mst_resume(struct msm_dp *dp_display)
 	return drm_dp_mst_topology_mgr_resume(&mst->mst_mgr, true);
 }
 
+static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
+{
+	guard(mutex)(&mst->mst_lock);
+
+	msm_dp_mst_clear_dsc_state_locked(mst);
+}
+
 int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 {
 	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
 	int rc;
 	bool mst_fec;
 
+	if (!state)
+		msm_dp_mst_clear_dsc_state(mst);
+
 	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
 		dp_display->dsc_caps.num_encoders &&
 		msm_dp_wide_bus_available(dp_display);

-- 
2.34.1

