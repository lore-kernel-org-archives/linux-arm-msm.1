Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727998;
	b=CtnDlcFiNdmRCAavjS6NpxKk4pSK2qJMAXSUfEsdQl5zAv4Jxopwyz7QshBXgO1H9EZ8
	 +DROYvXQvr40uJlXzdVhdB6fVOvKmRFCqtZsdPQDNdi28+ufEiARxMm2smgEisRLd/To9
	 KLOffjyHDFJ3ZXF6x2VXZ/UhQAXv87Ucd1XdVlf+87PXl5wCo8hTPVP0u4KiHl7yOVNKT
	 s8mJYSTY5q4hrhIuryps3HJ+Yx6t3UK+RfmNPEEu7Fs0Gs2vZ72VLYqwZHjv59k7ygK6W
	 sw3TEf56bbdjpWJpZ7pz1HtoCU2xgL3sMXZQAZv1Q9XB54nuU9Kn62lQEY7Z+4UibVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727998;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
	b=5JUxmGFDbd/34k5qT9KZTmuVuVXVUbAaVZa5k/djA9UdRSi2t4N3Cx4uz3B9krVxK3jD
	 O0QSZKsCzqP2LUxtaGy1M3wCy/ua4TQ7xreJ/8RHGYzQDnkTP7+BILy5aC6DpZ+mBdfdd
	 ZNiQvtqS1+17+lNLAzPAeHbCDeHbXT6YCA6vnPUiJ2o3S4CVUQ7ud6QGRhftiTW0nNkxU
	 qHiHO4Koe2THBsCftUHoEYzanVdz9QlVtC1f15nmK2rWKtv7YSCJOLzcvuRUYjEQps1Zh
	 7eTJ1I+Q4l0NswZartaBgBUBp24DkHiVR8bcSZKHNjpRXrdB6eodyJ+vTOFqHL1WbTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FyI6Kj/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+wSxjuE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C72606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C72606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyI6Kj/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I+wSxjuE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8ApSHM4098541
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=; b=FyI6Kj/JvJUGPcrE
	75n2T6Ryq8EsHUMEwHqiOyshSNjZxD5CX3D/y1ofA1RF7xOEpWLIN1Ii9Wj/0vqB
	6MQvtxBUT7LaRZE9Av5Sx2YhWENmzQQTPEj4AKcD7Hv4jcG9zT1W8i/ChVPKv9FQ
	5AD2QDLGCHAXaoG1R3TqTUtfcmhDmcMaBBaXfGaigBYFhNn3XdHkg/eG3ZjHDCx2
	1vQHGS9c+3YWEDfgZOUG1cxavtqVvoRG6YicJJluj8cLtpl2YqBSJWW5S5BIXucg
	Wts5e3sJqrV6qUqLyVA9OJtQIVgzEaFI2DLenDkeXhF/69PEwY60QftM+B/iIl/d
	ni9KRQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:36 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f20addba1so691918285a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727996; x=1797332796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
        b=I+wSxjuEOLwkI5ns+6P3pjoJoB9ZL+/ekOgVAGcT9xTb4hnJd4tClVCzm2ifnAquUn
         xmfMA4V1fw1fWW3pJf4DODQGafH/Heo+s1PUo0yvPXYJf1zktuPbCTgCY0MYNgxkagdI
         7rH4CpRnS2s0MTe35/kJk3VgMvin0UaOHRlxdL6ZLZfnc+1okhXtV+17Zrqns/BrM6yU
         7IVfb0Y1SheWyr9nWqj5G+UuevIeV2LDK/fCEHQyog+gV7NMbi1Yw7on3sZ0FskzzO3b
         SCGVpd5m0m2ITWH0aXc8HCAMJLOOV2Qq3tVYWiAh1i5hMNvDv2MciaLqKCWM+J/Fv1AA
         UXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727996; x=1797332796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UcnNmxrTsE1h4lst7t9lHGcXD60g1G6r4Te5AAvchrQ=;
        b=WQscdv03aXShOgt4NXcnFJN+YPnWltNMSbA0MkfOWobFruQT1Rsov2vOKi1HpmfOWh
         iTl9iKcJMQSecgB6cfYwn2v3kLdWplaIbP0eFTTGapXac3YfEdfuO5rvoVamQMp6GZWt
         RWRASlq1jM1spkVzIJlwsHLznoWyEwI1oq8ARw/xUc3BcCX6+chk8QmbyZWXNbPIhIPE
         37FOqmtNeF9eClnKM6fRtU+AupGKNlXPl1US8DUY2LjhNiIrrngCKKZJ2tQUk9xazY6o
         uZwvoaJ3HWLr0oRUgee1yedCMMiE2S39JiX7hrhomSPLnxxD5caI2ahkX/Ozz0yZuGiB
         nC6g==
X-Gm-Message-State: APuU4Z9cVYzFjjuS4YrmNHCMHZJuCiwA6J16vvaYTfmepksRzwrfkyMi
	03KXwuw5ZrHLX28LVfsW3Mw21YlrrkHXpF82b8dPrz5ZRPw89eq5l0VqNjKrQeFOSq8L4wiLHTD
	K0eKBw7au2OKxn9bhv2/EGpVEI+3ESld57qZD+1LR1mS2zwWRmHE+c05/mqApkfBx11Nk8X+Btl
	3L
X-Gm-Gg: AZFdTZf2dFJW+PRdi+MgJnC4yxf9kCJr0P3zjOykokeElkkPs6w9uMUFQvNrPkb1H0G
	W55qgXuFPiwSWmEIAUP4fesX0hrDmYdmLvd08Q/s5LX+ARhT8sRmq400j4IqD9P41ro28uV9W+8
	GuAMTbZsPsnfauWquAUiqnRRYJdYY3SjvWcEklhLV/7l8pJ+GMOBbD7lqrYpDiZxBSgF4mjZrJK
	EXAbvSTGAJGCGmIbYM9CrBAk5xW3vCXnoXzrf6qOvhSMto10mOrj2lRluotZZenYOexC5USBBl7
	8/h9LMTU/wE3J1Xq+s+9sSO8xOlGsTE0MA5DyRqMx3TerLbMXw/Wta2xfD67VBxFHaR8XC1NDET
	kyxHCYiDiuVAEDW5WBbUD2FE3IRCff1SGCliLdtp2cubTa8cwLc8pVFQMGpQIpJ1FVIQQQOWKZh
	ph4O78YahcadhqJa2BanyFPLtzfI7iTRMFCEKG
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr2032467085a.38.1796727995953;
        Tue, 08 Dec 2026 03:06:35 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr2032462785a.38.1796727995477;
        Tue, 08 Dec 2026 03:06:35 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:35 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:34 +0800
Subject: [PATCH v10 10/31] drm/msm/dp: add link_ready to manage link-level
 operations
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
Message-Id: <20261208-msm-dp-mst-v10-10-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=4145;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=PmRBMDU52NeTNuf8/IhQckkMEL4rnMC6iBgV3VvVQzo=;
 b=mJ4uDBSf1Vuu6Ye8CdAWNESx/zLnng0I8XrulzSKlw1e5dTuFZBY9va2z6PHsQuUc0+Hv5ywP
 G5S/pCRT8+LBnGQp+AikkVqaOmebKQqeP82LW73RhsGVrPA1jjRINXK
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: vWH1ivX-aTqmmBhKkLQcHy71mWLee-TX
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4bc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=EJHzXNQmAnllz_DQdb0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3/IOmeHMCvof
 YkpgzDwqTOIZSnOWtCuYIYEQ9FXVGCjF8c6+YaKPmKY1O8cmi5y96TGvDDIY7bSyFH3eSF7lOXT
 Bi4tsqoVfOo604D4rZbN4J5R84gTJWo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwnMnlzn1R1DD
 /ENdu30aLXmdvNvkcxDfDmo+XxP7Ywlk51kanwYdOzZKGRgtIWpJe0CN/zA4NRsg+GD7NpAINFu
 LBoGHwK9EGUFPjlcID3p8gXPaWJ8/30DYfDbgYE13f/hgMeFC/qJQDz+58y49KOeRFWKh6UD96u
 AZssvWu9s5EFcb+T8TPrzXYaSSlzzI8j7Ox/7huK773+8Kf2kt/UaLBXmHPJZkTBilTWg/5hIFs
 f5vqfwYN33RF/78Qskp2XSCVJu9Qd5ATI6y/1sCQlY1FwSJG+8GUnNk9vOJkUAgy4mwxBP/cwTw
 EbcLOLmSt1hMmShXNhgV0II6gc/YTnj3JBOF+jhhrR4gHIlPQI7sz8g3wADCBEeu0McDh0QLM3v
 V31SvLtopjtwLjj/+sdBF/tXbfLYCBWB1oab1w0hM6A9p+lIn4jlThLh/1rVUbpysJm+FFih+5A
 v4b9LTF9NJVmdB97F+Q==
X-Proofpoint-ORIG-GUID: vWH1ivX-aTqmmBhKkLQcHy71mWLee-TX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

In MST mode, multiple streams share the same DP link. Track a link_ready
state so msm_dp_display_prepare_link() runs only once per link and
repeated calls are skipped.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 48 +++++++++++++++++++++++++++----------
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 2 files changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 27811304be4b..e60927d26a75 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,15 +645,19 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	/* Serialized by modeset lock or mst_lock. */
+	if (msm_dp_display->link_ready)
+		return 0;
+
+	if (dp->link->sink_count == 0)
+		return -ENOTCONN;
+
 	rc = pm_runtime_resume_and_get(&msm_dp_display->pdev->dev);
 	if (rc) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
 		return rc;
 	}
 
-	if (dp->link->sink_count == 0)
-		return -ENOTCONN;
-
 	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
@@ -662,11 +666,22 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
 			// TODO: schedule drm_connector_set_link_status_property()
-			return rc;
+			goto err_pm_put;
 		}
 	}
 
-	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	rc = msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
+	if (rc)
+		goto err_pm_put;
+
+	msm_dp_display->link_ready = true;
+
+	return 0;
+
+err_pm_put:
+	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	return rc;
 }
 
 static int msm_dp_display_enable(struct msm_dp_display_private *dp,
@@ -1504,14 +1519,16 @@ void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
-	if (rc)
-		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+	if (msm_dp_display->link_ready) {
+		rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
+		if (rc)
+			DRM_ERROR("DP display enable failed, rc=%d\n", rc);
 
-	rc = msm_dp_display_post_enable(msm_dp_display);
-	if (rc) {
-		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, msm_dp_panel);
+		rc = msm_dp_display_post_enable(msm_dp_display);
+		if (rc) {
+			DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
+			msm_dp_display_disable(dp, msm_dp_panel);
+		}
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
@@ -1570,6 +1587,11 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
+	if (!msm_dp_display->link_ready) {
+		drm_dbg_dp(dp->drm_dev, "Link already disabled, return\n");
+		return;
+	}
+
 	if (msm_dp_display->active_stream_mask) {
 		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
 		return;
@@ -1588,6 +1610,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_exit(dp);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+
+	msm_dp_display->link_ready = false;
 }
 
 void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index f6ebb3d409cf..b0b7570cb16c 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -20,6 +20,7 @@ struct msm_dp {
 	bool audio_enabled;
 	u32 active_stream_mask;
 	bool mst_active;
+	bool link_ready;
 	unsigned int connector_type;
 	bool is_edp;
 

-- 
2.43.0

