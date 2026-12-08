Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727970;
	b=pC7je6BwBHJaDTqopv5xP5IhBND4lsRRQrggIjFI52uwdJVhbCc/Ks+pRybQqUcFgRDo
	 5J30aPAUVDCTnv6cbIVuJBOU0wK3Lce7FFNSyLM5hetgJC90HXM8F2F1O0o2WvQDVOYj7
	 2rjzNBV7U5xWalmA692o1MIGIWHZlLjb5c9Quknzy8Fl47GXRd+52zDOR1KyG8NY+nKMP
	 M5O5/GyaSKPj68Sb/Ji5zu9/SPOg7jQLgfn1mVPIjbiRtE8OTgq2K5L9xJgnM4zEzlwg4
	 RXtPbrYsCB7mpXfYtAfWgkJ75TnVqNp5AkWlgxrKwXe/gZljIgr660pVmo/wZbMarNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
	b=Dy60yT3Xa9oRXZa8zmuI+S4YF1m9XUvgyJhCru9dWiFq9SP/i1P8paYuX02XTNryl+YT
	 a9odLeRU5mDAVWO/rGjVNOemkEtE9Bc8pFdxwmW8bX53MXOXIYoCaHTT0ALz45MmR6w3x
	 VIw7I3vDMhacrDXd6spBUFSm1LqZk74sUCQ4QHHP3FZtTxGhfkTOIb3zhMYWepEbM7hwg
	 A30AUkvjCwwSGghWHafMeeidVzN8tcx6ItWanJB5NcTvQhXehuuj7Vmlp8dQMfODQt5t5
	 HvAq9FX+OzdJsfxYDvjYruMTtnV0m7yejBbjDj1lL+SI9V3w/0vYFoZp8OvUEqughUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DIHsZeZC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmnSjr0x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A083606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A083606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DIHsZeZC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmnSjr0x
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85wKYX4098532
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=; b=DIHsZeZCaq6k/ueg
	gz0GRzEWbcq3kQ1zTUKuPKxqPlS7hemk7q70rXZv7+ciy0ObaT8Tn9I2U2pxRdn0
	vafVKFwPCnnQ36PAKH5s0QYH6UwIjXfH0XktDG32bhQNGcc1nQCroIySPTp+rb+F
	/T2XvK2bkPra2lHJGhZPWTgdHsFcwYnbGkw10ksAQwjC5qW68pGL6vejsVDt28nD
	YBBwucBUc7F+yVthDrMUzA6pyPPxYYdiYObtLyOOwzmCV24j/R9DxZnDV2LLyj1i
	Kt1+3lHyLaYxJqCpqSllYMva0xrOHcMWkSE1AdxXkOXxcfPYYYE1msU6yXkcQJr9
	SR2iHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjkx7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so828168585a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727969; x=1797332769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
        b=WmnSjr0xYJajMI6xYu0Oob+owsdbCCnsI2h2sNwzSVmdlcNDM6aNbbFSQ9qam0drWS
         NrYSRNHvF9EUKTNpY9lAKa6OYIbqoNJ6l+IY+0VZkEXhBAU5alj7KpblyBTD1hbHygQm
         LVPOEb7QmrXZPWAD5gBjDx/NweS7EIY/tS/Gb5EpuLOKBvt9FPUxUBGbspEI/aWgxLfr
         f6qSFzyC3stwUjToxVEpF8eJ2JBio8dJd2iobnDD8WKNoUfLdbYmScQ/EIPEqqZDeF7Y
         0HOcyokIxQLPvuR2p+BOyxGMQfBmqMCN7MvjeFpEbp7yUowAr8rgL06p1G/3i6FD2tY+
         IJVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727969; x=1797332769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
        b=SmrjaPgwmH49JLeQtqhodUDUmAXd0k8Tw/17P6Vv6GTp55Wm8Rp9mI/e357jai7k3V
         9xC9X3keiUjAeSZSD+j/z1yqGBaCaDhp/N9ZWSy01vuu2GbWCCrNn+tz+0ZUAQwAIeWK
         aih6WqlKsLUR/8um6+bA7s1V1HeNmy3Ub8Qjx/5qB+7L5MVSTj6ozVIrymISENRU2zJf
         k/FbzgrWupjNmXpNFvzjtCFUHkEhplqU5pF2CUw8kjZyqoclifAYurk57qO5fA8cz131
         HsqfFSy1zkx6uQ04EAw3/WGrPs4ijYvGChM/mU2hlE/ffh9tHwx3dlZIJTmE8MAWkN3G
         oX3g==
X-Gm-Message-State: APuU4Z9yS7e3IDFYWVkf+bkVJSnEd5Q486dC49UyCa01N/Y9k7JmTcDo
	cWnOHmSag1PeMARzeBxm0BmTIhfhqC3rdqMo21TVmJVsEA0qEOaYXNImD897/I49YOyN5CYY4n8
	v3YFghfqlL2LRuKI8d8Xpn/e4TZuanU9EbtxU7MS3jt5Upf+gbf0kNB0wvH/dmwmy3rSz
X-Gm-Gg: AZFdTZeEEclmeCRUmlln29JcEhjeX2dYqBIeUILRLgeec5DNiFjkkKDnWiQNNJOP/Ls
	xX9s5M3rrmZpBci+/afCA6e5JrGvtC3PoKmrvo7T6dnYX1nMyBAv/0zsIoFXJxa4N6Pomgj4sWh
	uXtK6WChQ8ZmhZS6YRlIH1X+Ae6Nz2L8e6Uz49+gKs+K5LhqaDqDGMwITKELOUf7pBYZ3Qa9Ad4
	+Vd1ctLrHZ9t+Fm478CoxfK65ZyVBMlKa0bTUjhYMQ03XcRgtdFJpCYrf4+FYgS2Ij+sxWoqF6p
	uKRu+b/ntTr9kvNY69Fhz0NYNT9TjhILZ4buDM4Sr2G53eOexFmaXfj4vDig8yERC+BSMVmkOgS
	q7CRj6RhruCjBCYBY8ROrl2r6HHuBVi/qTwH6fIhVzhJ3Ap+2gaL1r8x+x6M6GaRJXtCyM7xmAL
	tpZFwkaagDgSSlnrVQg8aQ3U1uui8ffwRZMJpZ
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94a8268f80bmr2068102585a.7.1796727968750;
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94a8268f80bmr2068098385a.7.1796727968270;
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:29 +0800
Subject: [PATCH v10 05/31] drm/msm/dp: always program
 MST_FIFO_CONSTANT_FILL for MST use cases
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
Message-Id: <20261208-msm-dp-mst-v10-5-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2537;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=krH77Vgb86MrAA5y8yfq4+EvtBvRsTDFF0FX6uIdE4w=;
 b=wP+7AmLOTqI4ml4jcGXbN6iTKDqvK4A8qXj5R0z5hIRRFbU2sW2an6rpoROFiY1Gt5KVRniSI
 1HsrsYtse8JBu6iUqLOr+SXT0xQDExw9ornRI2Tzsw7B7r6/Ry8ffz7
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: bcMDY4XdhaKOpCOZQJvs9fUfF_c0lYnR
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4a1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=_o_Q1azn2oY438DeJ5EA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0p9YyVQ5kK86
 Sq97R2kTHWR2dHHS+xhiBF/STkp0cRDmQCGZjWATHzGDQjpO3K3vtLLSnoHuRybgDAWh+5BxH/h
 QaZ6Wt1dzldlYLfi53XYsFIbDkBfQpM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzkkHTJJ9p9t8
 dHhAWevAh+kOBwR0omWjjBhfoMN2bVaWQPKM05EkgxnjWLY4AAWSmONoJ6QWipd7nM0rTyvUKOq
 yrjFUJQ1paEnwkPWuJpeREAZYUAgn+wX+CUamahutQCJDbPPsSULCIVyr1kxmjZddKvrf3fXi8U
 nb/QlPtqeCkw+WzZfrW8pVgXiV51yyS99q8jcsznqP969tRGmlDlSgMnVEbq1o5NsoL11YhANMQ
 3BmHeJRiMjhz7g0HU846Gan9gcDMSy+YE5mevfBrpc7VNJRCAQaQlLnZBZiGUD1PsdYKY446/9/
 +79GiQBG7c3TxoIf0h+7nFIZYb1PLXOdhebfAR4TBLo+7uyexFS+ASCXRABKy18sinEH9yATDft
 p8fu/PuMwSmhpxwHrfIZERYHTXdxXycy0OVmPptw7Cr9DxCYVnGMnlm51DRm3Wqp8eYVgyTplax
 /QkFriY87b7kI6f/T9w==
X-Proofpoint-ORIG-GUID: bcMDY4XdhaKOpCOZQJvs9fUfF_c0lYnR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

As per the hardware programming guide, MST_FIFO_CONSTANT_FILL must
always be programmed when operating in MST mode. Ensure the register
is configured accordingly.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c  |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c | 12 ++++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9946d48b0ddf..33645eceb5bc 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -584,6 +584,8 @@ static void msm_dp_ctrl_configure_source_params(struct msm_dp_ctrl_private *ctrl
 	msm_dp_ctrl_config_misc1_misc0(ctrl, panel);
 
 	msm_dp_panel_timing_cfg(panel, ctrl->msm_dp_ctrl.wide_bus_en);
+
+	msm_dp_panel_mst_async_fifo(panel, ctrl->mst_mode);
 }
 
 /*
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 7f89532a331a..8592166573e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -741,6 +741,18 @@ int msm_dp_panel_timing_cfg(struct msm_dp_panel *msm_dp_panel, bool wide_bus_en)
 	return 0;
 }
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en)
+{
+	struct msm_dp_panel_private *panel;
+
+	panel = container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+
+	if (mst_en)
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x01);
+	else
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x00);
+}
+
 int msm_dp_panel_init_panel_info(struct msm_dp_panel *msm_dp_panel,
 				 const struct drm_display_mode *adjusted_mode,
 				 u32 bpp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index dc046fec24fc..04938b9d2091 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -72,6 +72,8 @@ void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en);
+
 /**
  * is_link_rate_valid() - validates the link rate
  * @bw_code: link rate requested by the sink

-- 
2.43.0

