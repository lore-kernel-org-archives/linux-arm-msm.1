Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728070;
	b=ij0LFh8G9OxOUJxVEtvgL+pCvbP5TqnFPfwOyZvwps/YJvM4RMz5XL4VCbiBXoj2C1/4
	 P2GRRtDUSJrIh1abjvgXoWu1hhQTQ1FM0/gnmzx+hW8c49M+yWi8Z26fVngIogztKbi6n
	 w31BpVs/k+E3A/JbCE9IgYlcOFzxmmxuz2D0Yu+BqGzpJgzr9JydDAI3X2CF6KKKVtZt+
	 E7ASH+ikzh0sXZL5MB8VfRQFEidYchkQ7osTuYpHAYhYHj3v4GzdTiNh2e/ojW6WDlMEz
	 KzxaAGKKxLqJot4ojQ5SNf2aUKKbV9/cyiQYblmOQ8nRvGxPYYUbhffn4ipXGWVR1SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
	b=n0rHYy3AAjNoT/FiIFwzVBfx+9Lm/Cc6Sp3QJiP4vQCH2aL5iSxu8zHdCkHM1j0jQQKE
	 qS7U5vjXhxik4pD3f+KzcaCPjYtw0MjAXZovu7qZ1rBdGn0mi821HltgI3/eqIMZqMJPp
	 iMI7Y5Jq5OVeqU9GPwCcLj0JtZvTVmcPVcjG4Iit/8ivfwlN3qbqjRW4gV2lsnBMadBEN
	 rjs7lYE/vFU8JCOyZiGesFF5cmDo9lezta0a8HNS5MVQ488kEw2Sru4cvXwZX3MWhGnc/
	 bCYXB5gLzLmVCXt9EgeQOaQmrf6Cec/OjVgHxEmyN1gPnr6KAutCTFoNkpIgAIUpxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzu9T1v0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irNM2N5v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20DD606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzu9T1v0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irNM2N5v
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Au6qO956176
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=; b=Rzu9T1v0KTHzCmhb
	7hiF2dTEAN5tu7CA+SFtGifYmDWDZ+kI75ljt4gY1JVcSvAuFoZwYxo2A7WGvcQ6
	xLFFyoOyfir2xVLMMyWrKywaabCB4kx78FSJ2ZxbuL8oSbaCJebRhVtGydDob3dM
	l7QP5Oz6/Y2t2Y5LJqXxsOiLQjyJoLykYbDb0fe5KXJZS5fcVOActu3L8mI3GnIQ
	xhDHfit1hqVQn5nwO/jh67dpctPmMLOcaeGTyNGjruOHSR0jYzSz1kaPsUSTaltz
	ws0xJf4u6q3Cjl5zmlAPupaG2ysJpBrPo3VRTm/s2MGDX9r0S+az4ZKkiGt/fDVW
	I4T9Dw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctt32-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2c0e6653so113690885a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728068; x=1797332868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
        b=irNM2N5vld1MDzD/P/bqqPldavSX4FJvu5kmsZMT+0wd6I1Sh+/wV88XhBahsxOfxD
         akhza8cm2+NqAUxccQUaFAzDguKDubmlAwzpkmh4NC4fSkQh6KDjXV7ju9+v8ckeMBLN
         4BsESuCe9KNEGHTIwggAviiJcPLFEfRtVh/01dF90I/aE/Xq+NkrwgtkUU0gWWBuqre+
         KyOfR1ha84YZqsZYOxpMWtDNCKRKR5x3h8pPcMx1nOKpDiHKjkjz1s2Ty0DcuH82smEj
         iPQC6/4y6g6Ye5Wm2XqdzgojOJG/LxLDmrZU+nULkezghu36+Vnfs7OMkkONpsFwI471
         wAzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728068; x=1797332868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
        b=l1sAONbe7xpWZRTIF7rtg0ABaYbaBr0pxPgMLgS+S+Ydem10PmokPd/ew7JNuoyETd
         C7g9ySiZIvMzhgh/ihUjKdao2HorEftobRkGbzssHKJ9wu2GxGk6WzeE9+5S7DN9huuo
         a/K8wcAufigamOmWQEIZX1Wc5s/wRdc5M0KyOE+eEh9kIYvDTxVZdm9mXrhEwjjhUM+y
         quz/iOQS9ZMK6dPykbvAe84Pqtct+1Zei6EaAMQEb60gXlos3XUMAWNG16NcHUpj7e73
         +XfbTaNSMgMDvN342+yoYlFLmCxWiPzUDFy3qouNKe6HduAzcVe8yR7h+JEWqKL5x5lZ
         ROww==
X-Gm-Message-State: APuU4Z/QJUZzPhFQyLliZ+E2ic9fg152IA9bycc+/WftNMwjWNE4RmlK
	dE+kW2RY3ZvkhBPLvtppEKo4lqmju7LoN17sc0p2pbZkjs6cTTixHES+cbhLxPs7QWqXocEpwEi
	CshgO+UJZwBE9WQ5j5BH98KF4Rk8dlJg4P9UJb48e0YwyzQWulbXeMnL62bvL7PQp+zZ1
X-Gm-Gg: AZFdTZeafv9CYRsz8NIg44axbmRANMb+CivXpubUQnzUZ4yKvyLnCPPCvRFzpayh20k
	yx/fe+sEo3CMrdsCVpa6GsizoE81D4qpHrB2PwF/2JYJZQsBs18Yh/KD+M0yk84umk8JOIuAjGR
	x3zz3kk+ImAJqFqPDPqJdZrcywCjZuBWGrxekLR3CRbk2IM0LzwNqehTIGOB68WISkNw1MVslyz
	SLs2f/jusYfyJtawompoZfJcwbHBsz/Cq9+BMCeiJK0d7U586WlzHq8PsQDG4USmZbSM6tXgs00
	yvvncmqXxo0dPW3LKfcg+WDeIWOUZ6f5tPKvrURc2NslZXS2/iAxg4+WF+aNO1RRBRClRsOfH49
	nDuMzWgn7jpuBMOmaHCgiGSxFXcSkLwM18yzUeOCehFMIB+3eUIOoAuGX+Tj0RsiBv8U0Gb4a37
	6WgIhdSupG2E9kAy281vHe760cEFKrc9lmbzDG
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id af79cd13be357-94a8269907dmr1964309885a.1.1796728068198;
        Tue, 08 Dec 2026 03:07:48 -0800 (PST)
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id af79cd13be357-94a8269907dmr1964304585a.1.1796728067555;
        Tue, 08 Dec 2026 03:07:47 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:47 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:48 +0800
Subject: [PATCH v10 24/31] drm/msm/dp: enable MST on capable sinks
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
Message-Id: <20261208-msm-dp-mst-v10-24-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6803;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=YbDxOcHL3XLMXF9fdgcvPIrj3VIkkbzhQ8J1OI5akOg=;
 b=dJs0nOScWPHAaVbv56LHjZdDoe0CYhJdCldUB8yOb2HMltl51hd9L6VwCzps20J8BnQO71Otx
 2qoeZjc0vdXB8pZ2DHlCzNJSkTwhA4dXi4YMDaDjJaaJq31chUKhsaJ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e504 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7j1SYuFnmNb8ZMggdUIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: DAVHbf7bm_UBXvMTgQ26irwuRQgaS7Xj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxhJyg5/8cNT9
 iBWJQAFmp4SvHIGFYBL1cVM5dq8kMxWYABnkV/ZyAcenQhBMwIv7NaqcWPZS2AaKpFTdmMITRwU
 BprFmJUbvLEkl7sqJ0Doc3Zdo0AVRC1YCqbjJCPbJaGBbjy52QrKEBJSW1z/5IvWUI6NHdFs672
 V2dCwW7UvxDZTWMyryMD4bRMVLiN1P5TMlU6uS3ctK2dC/sSNOcFcky7m8UZclcZhWo9caO6Iol
 M6ISlHeaK0lMOEOlQ4LmnjLebLrmgTgC1Zym3s+21QOoW2gTHbupdQzzR6jP94CmPf222xVQ8Aa
 ygcwNHXf9R99wxZHIZJ03hfELSwNYNfb08khOqB+eh2bsNDu23bCYMzKse7rCFhZ6ALAo58APDr
 BI/TaZguzZBaQnjlgVw/DZdb/FBe8G3ES0D4NBRNRYQ7d/dSOLVokrc/+O6ppKHo5rkLNY2uebe
 +HUnGsJutzhIH+IM5qQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9fsD47lPajmK
 uHYy1vx+0M3e8y6PG9Dr/VJc2sg/fCl+48H1x0HijvbEn+SYFUBJUBe8r0vYQdNVDgtpjUhMKfB
 MOzLrZykr9H0ja5wOy3wM6LyW2SGjgU=
X-Proofpoint-GUID: DAVHbf7bm_UBXvMTgQ26irwuRQgaS7Xj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

MST topology discovery requires the sink to operate in MST mode.
Enable MST on sinks that advertise MST capability and are connected
to a DP controller for which the MST manager was registered with more
than one stream.

Once MST is enabled, downstream sink discovery and EDID retrieval are
handled through the MST topology rather than the primary DP connector.
Activate the MST topology manager on connect and disable it on
disconnect to track the sink topology lifecycle.

While MST is active the branch device can still send sideband messages,
such as CONNECTION_STATUS_NOTIFY, after the last stream is disabled.
Reading them needs AUX, so re-initialise the PHY instead of shutting it
down when the link is torn down, as is already done when the sink
count drops to zero.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 59 +++++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 15 ++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  1 +
 3 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7357f20ada69..e99d18ceff44 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -14,6 +14,7 @@
 #include <linux/string_choices.h>
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
+#include <drm/display/drm_dp_mst_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_panel.h>
 
@@ -270,10 +271,37 @@ static int msm_dp_display_lttpr_init(struct msm_dp_display_private *dp, u8 *dpcd
 	return lttpr_count;
 }
 
+static void msm_dp_display_mst_enable(struct msm_dp_display_private *dp)
+{
+	struct msm_dp *msm_dp = &dp->msm_dp_display;
+	int ret;
+
+	/* Clear any pre-existing MST state before enabling MST. */
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL, 0);
+	if (ret < 0) {
+		DRM_ERROR("failed to clear DP_MSTM_CTRL, ret=%d\n", ret);
+		return;
+	}
+
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL,
+				     DP_MST_EN | DP_UP_REQ_EN | DP_UPSTREAM_IS_SRC);
+	if (ret < 0) {
+		DRM_ERROR("sink MST enablement failed\n");
+		return;
+	}
+
+	msm_dp->mst_active = true;
+
+	ret = msm_dp_mst_display_set_mgr_state(msm_dp, true);
+	if (ret < 0)
+		msm_dp->mst_active = false;
+}
+
 static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 {
 	struct drm_connector *connector = dp->msm_dp_display.connector;
 	const struct drm_display_info *info = &connector->display_info;
+	enum drm_dp_mst_mode mst_mode = DRM_DP_SST;
 	int rc = 0;
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	const struct drm_edid *drm_edid = NULL;
@@ -288,14 +316,19 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
+	if (msm_dp_mst_get_max_streams(&dp->msm_dp_display) > 1)
+		mst_mode = drm_dp_read_mst_cap(dp->aux, dp->panel->dpcd);
+
+	if (mst_mode != DRM_DP_MST) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
 
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -317,6 +350,9 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	 */
 	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
 
+	if (mst_mode == DRM_DP_MST)
+		msm_dp_display_mst_enable(dp);
+
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
 end:
@@ -489,7 +525,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
 	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
 
 	/*
@@ -502,6 +538,11 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
@@ -1689,7 +1730,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || msm_dp_display->mst_active)
 		/* re-init the PHY so that we can listen to Dongle disconnect */
 		msm_dp_ctrl_reinit_phy(dp->ctrl);
 	else
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index d0cb9f943408..0347a9456d62 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -383,6 +383,21 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	int rc;
+
+	rc = drm_dp_mst_topology_mgr_set_mst(&mst->mst_mgr, state);
+	if (rc < 0) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to set topology mgr state to %d rc:%d\n", state, rc);
+	}
+
+	drm_dbg_kms(dp_display->drm_dev, "[MST] set_mgr_state state:%d\n", state);
+	return rc;
+}
+
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display)
 {
 	int rc;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 7de3544ea89a..4f2848c34fde 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -12,6 +12,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state);
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 

-- 
2.43.0

