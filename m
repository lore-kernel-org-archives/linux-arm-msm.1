Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727988;
	b=128Lu5iW0i9b8LsokYXycOraORuWYFlPs1K3abajL+YdmyrFiTOfnrZrhLuADkllkpRf
	 UPBVkfZMNpZ6OPv8l7aDlETog9uJtMUt97IY67sg3gcOY9lcTmsYk/7Bg7GEoOp/Qqz+T
	 UYF5Vj/9Cqq+mqzivBYkspCOe2RWAHF/x6NVTtDBp3O0iuMZzze37ND0/XAt71fBYjGg7
	 HJcPLEtgc7AfzruAMS7TjSojsYbp51cEXjt7S0u8hD7v/ACa2aIBf+UK6MM41Q76aPBWh
	 OXsKMrwFR65JsBPlqpPc54lgeaPN8UmeaJcdyE+F5U6VM7LQi7spy/nN1zpck8uCGYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
	b=2207TjpOcMWofSiEc0RreJGXb6frbeX5GXw26SibKDMA+e/8ppCvY6Wnn7PpqFhLnveM
	 F+MIAbABs2wS1jEsGIzFSmAFDjfPf6pvYPB2V+2hyDqV/CMdgVtSq29VD1hq6/BvUEM/3
	 5dMXLbjLZzhq8IwQanTeVJcUPfPw49U8Ljjz2M65yscfz71BYDNn+wdxK7zZsAvB501ma
	 h9K9A7+ftI+6mgWG4jrEzF70WvmP1MXB1p4ZFprfO9gfNX7XFIBqeI2TrKP2/pqyJDIuU
	 MBitwqphB6C1yk12ZvmmXYlzdjhDMm5gDaFXdygRfpsUyarGXBgt24VHG9F/4RS3Yvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlKbniKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DxTkhwxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1906606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1906606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlKbniKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DxTkhwxQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ODVU1432257
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=; b=nlKbniKiwbhyuEIg
	IQZmopZDH+tJRBM6HbqqYrwfV1IOWJpipRd+kbgZNksWA1jZr5kECGyzdmJq6XvX
	LD4sp5fhpavqan0cGoIqnNoPpfpcDIAq7SBYLR7FjQ2kb3tkaTkty0ub1YUXULh0
	BD917oYkXT75A9/c6x4b5WjyIGwr52lKGh52dxd8wqDeL9XKIIjOovhalymDB3Sw
	mD9pigpm8pBSAwFpWD1pNd9pWordhasVNtVKm3pQChHGVvmuiDPHvFxH6CJTd62+
	T1SA+gE2Dvgd+uUVFjYVBN2Uh8iIuwJGtNvOJNqfBrV4owQUAZv/l5majShv0kIF
	zRB+sA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8sbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so163188985a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727986; x=1797332786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
        b=DxTkhwxQvPQjJSGKcGoJWJLfMUxn+EYsD2jfMOEuQQpl5bPq0S2m732EltG+4cm0Cc
         N3jChXJZR6afFVq9q0kuWUXd1PwGi9LAiA0KAh0K4U/fiJvAzdi1la0OFuWHyH2mFNgc
         uyCnOnDqCW/1ZOUma8dkiTUANR5PzqzHAfDrxYi10Miby14NvWUv/+ly+fwY43NNZ0kw
         JJaTLW5Gzru8p5lIdfDG3oiOJPIGZ7KNfq25laUED2/o0gbu0GsH7qV9JcQ/RYQS/b4Q
         ySFmoKSoEnd/R45CTm2642GR/48iy3FvoJD+vMuhHAp5jpPkUgazrAZoumr2gY8IFGsI
         zwGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727986; x=1797332786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
        b=0XDAvfkxy3mADNzTxn3fzAWbOOLIV+br9G7bL9qRFkBQCe6k43XlWdrKWOW63FCA+6
         f8q78uo53G/VvhtHWXzAkX0QgDKQlnt5caRyz4xrazIfiu+Bg/xFXBb2CfNBsQ1Of7mE
         Nhw7YbE3Dv4qkQZNOUsS/6JpOXAWpIUVzE/Lkvjg58pLDiNV7Hd+Tr0ZDNmBx2ZiNqKh
         g5mYLB80IP2f8tFqhOALkGDI7UMlUCcsJ6WKLXYVWrJclmBqccM9eWkyXxBt3ycBoVqY
         ia1dpDhwvTyIdO5r+UlKflN5C341zuCa8W5ZVpyyv6jIIJBKI4/x4JxbUE3H5/v90rtT
         +2ow==
X-Gm-Message-State: APuU4Z++92GZLL5SQYKpgo9wvrnRikFD5TjNO9e03xUXxxYEPSngNS4d
	9lR9DKcWqxeorqkav9ajPkXUwq0cl+H8NoRXHDINMFBgsC0a+UQdFTlcCb0hafF+7wRg3chEfrd
	5OAjuG6rvAv2TJmBDMak9hxi76xdNtdSdVT4BMKWo05m6zul/FF7M0GJOniMy3LohJ31a
X-Gm-Gg: AZFdTZcXlRpMPCVipJwVSavTaZouMQFuYdDDMGxXr3XFc0beRpIbnszw8A7B/HQpwYr
	YpokJxV3aS+a0XiAHT1Tg9n/BbE6TeWeljVFlecmNIXtm4W8caWQ3Y31rUr32jEEdeuwwz7hTzG
	4YDqkfN2EmZILMh9LULnOhtIJBFExUHriYahJE/zXQNn71piIg6RPSQ6ltyAj09CosdcyYGlmyz
	kile5eDz+844KhpYVWB+FgdiyrTfA0EkWm2F69GVxuj3Unmwp75GZTMP2hhNb+KHgw6jmf1BezB
	9b6bOwR63OfQGazsdBdShRKw8IVu0tpf5kNpeVt5RejOBH8ETKt01KNAz1VPlX90i74VGJCc+qI
	LPi6bXm0Ne7hZhohkBu5RYbC3ocSFPn8/oZfGLO23yJwjHst3z5ux5ZDPNNjtgCV+xvlxJgxn7h
	2qrjLy+HvfX/pa8EESNLnqjP0SDyWxEzl2OdBO
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id af79cd13be357-94ab45f19a8mr373513985a.29.1796727985500;
        Tue, 08 Dec 2026 03:06:25 -0800 (PST)
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id af79cd13be357-94ab45f19a8mr373510785a.29.1796727984984;
        Tue, 08 Dec 2026 03:06:24 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:24 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:32 +0800
Subject: [PATCH v10 08/31] drm/msm/dp: replace power_on with
 active_stream_mask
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
Message-Id: <20261208-msm-dp-mst-v10-8-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7044;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=RfULEZdEjCmlg9MBlNasIllHAjG40WjpFA9NMzB6OFQ=;
 b=ShKt+86+RigFb7tP/dp1B3l09Hlwe7uNq3ZwPRVaAEV1MCaZs2vKgGjtObVAxbgO7YwGyMsU3
 K6AZl/QHYcFBTZoQB546iKIiY5/JfU2tD9KOeZfOAh/ezjNoLKDcyDn
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX0KQAGkPcnDp3
 o0vfO53O4TpiLbXHG+oNY2v15Di5nneti2o9pS7tBEquS09ZF8fgZkTcNDay2VuG8ycolrFKt/5
 xPupm1Z4/EF8/I6y0KiJ4otjjBl7cfg=
X-Proofpoint-GUID: nSciB_tHJJlAyNDrCkw2TQO2Zve6nJSD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXyCP37L2AWOF9
 +uQweoM25Kf+GUy925f9GlXY7O1PahtXvveUjXyjKKUnSpqfRvhyUd3aguOPj+sFtM96e1bISHp
 xQMbS0xjYq+Qj5FQcAcdQiJgxIeoSw6JLJ4v6ONKsJ6611VQM2a91hSJdTxHAoRdBcQXxl3Sz9f
 8c9WO9gsDlquQxZ5C0uYfXBin7ZON3NucPeTPAUinZObjJtvbqqY82MHrTLzIGHy41MmM21sWLI
 CaHoMJiMIAY8kp1y7op4PMf7xOdhAVSa4RthUItklsD8hn4qHNWdQEHdTSt+vXUVpSrMVLOJ5B7
 6ok/Z4hiRuDq3kEXwJOUKtd3MzBbY9v65PsHSJBe6URaBJz2fr4Jm9VtlYln28yOC71HNS5OtcV
 eZKwbZjupa3KKswU1eNKXsa94NpYZQAI1BRzxIw1rVqBMqsuCVHT21FZFEmzcoCnPTz4UDuNQZh
 DXKKh6T0LlotEqpq1AA==
X-Proofpoint-ORIG-GUID: nSciB_tHJJlAyNDrCkw2TQO2Zve6nJSD
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17e4b2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=OPa7gS6xof81t_cfdRgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The power_on boolean cannot represent DP MST, where multiple streams
share a single link and its associated resources.

Replace power_on with active_stream_mask, a bitmask of the streams that
have been successfully enabled, and use it to track the lifetime of the
shared link. Link initialization is performed when enabling the first
stream, while link teardown is deferred until the last stream is
disabled.

A per-stream bit rather than a count is needed because two callers ask
whether one specific stream is up: msm_dp_display_disable() uses it to
stay idempotent, and msm_dp_display_disable_helper() uses it to tell
whether that stream ever made it through .atomic_enable().

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   |  2 +-
 drivers/gpu/drm/msm/dp/dp_display.c | 56 ++++++++++++++++++++-----------------
 drivers/gpu/drm/msm/dp/dp_display.h |  2 +-
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 8960f015612d..4828b4399aaa 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -284,7 +284,7 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 	 * such cases check for connection status and bail out if not
 	 * connected.
 	 */
-	if (!msm_dp_display->power_on)
+	if (!msm_dp_display->active_stream_mask)
 		goto end;
 
 	audio = msm_dp_audio_get_data(msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0c02c2f81276..0a88df2bc184 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -652,16 +652,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		return -ENOTCONN;
 
-	if (!msm_dp_display->power_on) {
+	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			// TODO: schedule drm_connector_set_link_status_property()
+			return rc;
+		}
 	}
 
 	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
@@ -671,21 +671,19 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots)
 {
-	int rc = 0;
+	int rc;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
-	if (msm_dp_display->power_on) {
-		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
-		return 0;
-	}
 
 	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active,
 				   slots);
-	if (!rc)
-		msm_dp_display->power_on = true;
+	if (rc)
+		return rc;
 
-	return rc;
+	msm_dp_display->active_stream_mask |= BIT(msm_dp_panel->stream_id);
+
+	return 0;
 }
 
 static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
@@ -732,9 +730,11 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	if (!msm_dp_display->power_on)
+	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return 0;
 
+	msm_dp_display->active_stream_mask &= ~BIT(msm_dp_panel->stream_id);
+
 	msm_dp_panel_disable_vsc_sdp(msm_dp_panel);
 
 	msm_dp_ctrl_off_pixel_clk(dp->ctrl, msm_dp_panel->stream_id);
@@ -851,10 +851,10 @@ void msm_dp_snapshot(struct msm_disp_state *disp_state, struct msm_dp *dp)
 	 * if we are reading registers we need the link clocks to be on
 	 * however till DP cable is connected this will not happen as we
 	 * do not know the resolution to power up with. Hence check the
-	 * power_on status before dumping DP registers to avoid crash due
+	 * active stream state before dumping DP registers to avoid crash due
 	 * to unclocked access
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_disp_snapshot_add_block(disp_state, msm_dp_display->ahb_len,
@@ -1514,16 +1514,17 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
-	 * case - the mainlink was never brought up and ->power_on stayed false.
-	 * Driving the PUSH_IDLE pattern into a controller that was never
-	 * enabled times out, and .atomic_post_disable() then drops the
-	 * controller's runtime-PM reference without tearing the PHY back down,
-	 * because msm_dp_display_disable() returns early on !power_on.  On
+	 * case - the mainlink was never brought up and the stream was never
+	 * marked active in ->active_stream_mask.  Driving the PUSH_IDLE pattern
+	 * into a controller that was never enabled times out, and
+	 * .atomic_post_disable() then drops the controller's runtime-PM
+	 * reference without tearing the PHY back down, because
+	 * msm_dp_display_disable() returns early for an inactive stream.  On
 	 * glymur (Snapdragon X2 Elite) that combination is answered by a
 	 * TrustZone-level SOCCP/ADSP force-stop and a silent SoC reset.
 	 * There is nothing to push idle, so leave it alone.
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_dp_ctrl_push_vcpf(msm_dp_display->ctrl, msm_dp_display->panel);
@@ -1535,6 +1536,11 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	if (msm_dp_display->active_stream_mask) {
+		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
+		return;
+	}
+
 	/* dongle is still connected but sinks are disconnected */
 	if (dp->link->sink_count == 0)
 		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
@@ -1547,8 +1553,6 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 	else
 		msm_dp_display_host_phy_exit(dp);
 
-	msm_dp_display->power_on = false;
-
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
 	drm_dbg_dp(dp->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 472429d09200..b163954deafc 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -18,7 +18,7 @@ struct msm_dp {
 	struct drm_bridge *next_bridge;
 	struct drm_bridge *bridge;
 	bool audio_enabled;
-	bool power_on;
+	u32 active_stream_mask;
 	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;

-- 
2.43.0

