Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728044;
	b=2AT8w+doYA2tp7Y94xtxH1E0YhiNUIjTMuBlajA9xIkY8wtkqYPrqvVk6zwy118iVxIc
	 nfhzC2eT4ssGEcd/EZomL5AbNwvshTirqLcH/CgocQ0u32PMAmci7UA4raNu8JHCM30At
	 ayispxnGr75S15oH4n+J0I+Y/JLPYmcFHFNH7sNaG/qH7LzEBN+B3U9vLbEBBb8b/tStF
	 D9BeDQzNuap/yUGO6CdRoehvNpiVbI4YTyxTQdbjqGu6n4/GBQMcCk24pjLrJzqO0K7tY
	 YrF9R1XbMoAM5R5IJTwrJ+0KJcVpW+T4W0JRiCDXGGcnIGYXPikovDpyl+m6b4igPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
	b=HGdkve434kNnufz7hHzDZ51p6u/81NKVNhBX3fQWF1nktjKh4z8QMkZZyQXiQpIyPhXa
	 yi4UlQOmitG2VnWnZIcD2k1w0U0U58hD6fwpcpbrYp1gKOl68OjbHILqXBgY+GlooeEHA
	 QT73HeoqqjC3D3UJuBI43AK1U1EcVTVw0hZ+arvFC2yMSaVOiDzJiPbGUsbPmwi4Ojufm
	 KoSPTzEAm2gOcqsgHhtlMbzVVBz689PuOdHxnQuENTU93ltc1ATq7/Q3rYJp1Jz5IAOtN
	 LFfJ7N3H8TgsP/9rHSR3ziUB7DkXOYZgBBLHQU72v0L33+UiNJclJfWvPBfWBwPSDXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIPF88Oj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Idu2pIXI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457EB606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIPF88Oj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Idu2pIXI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886mmk1745464
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=; b=PIPF88OjnwUNGqNF
	Blu7gfBehpdO5QIRXWYPQNQPWh1IYP3xXpX73aVrcWQuzCUhmgkxW7+oAwOem8qe
	zm+VO+LhsrdKMQe6wPS4WZGKLkKnDrsD5h1SEGHiyTuobhG8CxnHTPS6v1u1xEfh
	3O4xhtFyRsamovt9pJbT+ZNYG9lDFboBZUXQeLufIRKgRlM1tIOSnnTHkh1xygeR
	8uzgMechPG2XRNNhifK0G1wTUZ8hR8HTz68AbUUm4J3dJ2TzFLu4O1r/9fXxBqV5
	Qt2yDCtYHz3Gn6cGXihewmiCzhAPldfpNOjMd1priQbJ8Y0YxYGJI1RXPCwONSse
	WbVfyg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erm6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94961511b61so734277985a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728042; x=1797332842; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
        b=Idu2pIXIJgSBshfdNFHDNQ+FfhNX/29nfmYpJSIDqso+EcoddtvmC12mjtugnBEopT
         3pLbLbytGzZqmnMYafUNPAjgpOnRqGepBTxzhS5XFpYvImADxie27vjzbvWvo34nav1p
         Np3Z2f+gtshExyjifGD3P3PPK9wfQqOjgqZNwtC7ns0YLnDkKIhb7z9lFsRK6yikm+C/
         Vldt8uhSdeEkPaEkBkWXcjKAbbUDL7SPAN/j+9Iag9f/lz6uHlEOdUIDO95wdgKWCWLC
         uORheS2gLqjfG5BM3hPya9yZFMYPJIS6IDuPZZONPI59HX9myBhq/IknIm+AYhNCIDv9
         XwXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728042; x=1797332842;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJc9Znn4G8x+Zoi7aNRKBndnFMBRWJ1aN9587mIEFoM=;
        b=qC2r8m0hRhZceDDR1fVCPWiSEyQ2KK70qWcQavSM32XP1If3GK3h6tL1BERrXoI4k4
         ZEr/UWL8kYSx23kd5fhhA7+vLMmI2KvxvOkw3IqAPortF9M/8s6C0cjj7hlnUoaZij2V
         iGvIl9+1diBaeQjajA/wcH0wGlCIeVI6wbvKPAJd5/8dVrbAiyGiwkA8N0SvSHpjnxpA
         2Iz+ukx9V2bD9ehD5Y+gD3Dd6bdDc+UFXBoELbjcYmYRXf1DfRlWizw2P2FDG9BlvX9s
         DInYTKsSZOqvkZpzEwe7/5eVVxZyM3tq2l6nNjrkupQ2DW8Gdihp5NkCVdQa0bfxqK7s
         n9fA==
X-Gm-Message-State: APuU4Z8OWySl8qiDJaPwpXCohOJC7kn6fAXc48GVvqPhaTJSI0iJe1Wx
	pEG0YQCHhJEqvcuyu3x6tJma8/p8SLLzK1FRdc9iEGKhdskNQxeFqozIf2xjp8ZLkl480HeGjsV
	mtenZlCz7o06nv//Bzu4MDbvbae//EZg/dE6pTvCz8mgLV59h+paShXzL4qk1dK+9IPoD
X-Gm-Gg: AZFdTZcWGnpmH/tQHNahLDZHpoZAiHvcGUiZWuIdL6JJaST3nDewpBfbN8j9C4L7SC/
	VCzDua0IBCZKq0tI4GlXxP+Qm7ETBX3sEhD9jG83floXcwop+wm38hYZez466mbpW4QETS+rcdp
	mFjamuWutElU51At/3JY3Ke90irbkqxSfW9uwpOTd+WpX8BSe/BVrbLYlwP1+qjhYNgmmdDANjy
	idFyuTncS0uyGMsBxYCNzSwjEuL8PyPOevNDTmP/4PHHcNgACHDlKooPuX3DDSqT2NMKbVK2bRt
	fyW2Zl96bL4dfRDYKTPkUHjrecGH0MkmLUIZ8rQ9r9Ry6D/LUE4sTrhO4DG244Hno+NNqTdYO14
	hPcsRfIwAwAj4CVo7yge3Snl8lkzoq7X8R1eOLVR5lwOXYEU3i6Wk7U9kwJeg2O1YphrNR/lZC3
	fUNxYTtPEzqK3TVM8xB+zDbedtBbMOZZLeA1SK
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id af79cd13be357-94a82e068a4mr2035731985a.74.1796728042551;
        Tue, 08 Dec 2026 03:07:22 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:949:648c:a5f2 with SMTP id af79cd13be357-94a82e068a4mr2035728185a.74.1796728042026;
        Tue, 08 Dec 2026 03:07:22 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:21 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:43 +0800
Subject: [PATCH v10 19/31] drm/bridge_connector: suppress hotplug for
 IRQ_HPD without status changes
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
Message-Id: <20261208-msm-dp-mst-v10-19-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2989;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=eDLJtH1w6hz1gmXRkIP7n099kzuAoscS45FTpGZN+yE=;
 b=P1Xv9yfhKuUifq/MAJTQH0/MLatDLrvJ41daqFIPfj3OK64iqfYFZvQ238iHANTWfYVhxG3+T
 3RDwvo56yl0A/4ufIAcgLD8L5myboLoEAkCHajQePaO3VrwxjttMyy4
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: OLEmL184CmUFkhUHuowrwCnrNWt91PjU
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e4eb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XU51oE-CMt0mn-qX91oA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8m/sCScdBqDr
 CzOUjD3kcARLz8oEB8Opy7oU55OvQPlGnjIESEpirqCD+31sd+969l1aEGH5NLVI8n25f5klrBz
 cPX088hS75MGprhWpgiJtE2xgJChXgQ=
X-Proofpoint-ORIG-GUID: OLEmL184CmUFkhUHuowrwCnrNWt91PjU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7N89fQQdxQDp
 T8ix8/cIA41KD4o84ap54I+Sls5yZfvrzpRaRXG/pE5vZUGiDJBHaJsK9VN582SnOKxrBKFMjdA
 vbdV1zKgJ/CHRuULoI7Zep/cU4knZ6+QSoVgNWLWDz+y4sFb/jUtyJ4VXBkkTeLcsNz772cmhU4
 dnshKePZ1GksE/KH+at7t1qBhKwLBsKrKOGiMf6rhQQSYRXgN76LU8YvSj5TxknPkIirxTSRUsI
 rFBC4Y02BHH/yg6rU3cJbO5B4ms59RtWsQrOQA/C49Jp+IIbB90JICzyKmcfMU576Et9K17KIUo
 gwt6e/vefz2YYp3p/rTcRRflPcEoGyQz/ph470t4pQkJiU57MLql507haXsP5sDyAtjQMcBXJsi
 9OG41CNoYcJ6rNxd15alAii9Oa90FNII9n8OuoEtJpBQIgAY9Mpnyb8KuGDSp3rR04Y+i1bXXzE
 Nm4aM6hwEgpnYNXY+4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

DP IRQ_HPD does not necessarily indicate a display connection change.
It can also signal link status changes or pending MST messages, which
need bridge-side handling but do not necessarily require userspace to
reprobe the connector.

Currently, the HPD handler sends a hotplug event for every notification,
without distinguishing ordinary HPD from IRQ_HPD. This causes IRQ_HPD
notifications with no connection change to trigger unnecessary connector
reprobes.

However, filtering out all IRQ_HPD notifications would also discard
hotplug events for downstream display connection changes on a DP branch,
where upstream HPD can remain asserted. The decision therefore needs to
use the actual connector status after handling the notification, rather
than the raw HPD status reported by the event.

Pass the event to the bridge chain first, then call the bridge .detect()
callback to update connector->status. Fall back to the reported status
when no .detect() callback is available. For IRQ_HPD, send a hotplug event
only when the connector status changes, suppressing IRQ-only notifications
while preserving notifications for downstream connection changes.

Keep hotplug events unconditional for ordinary HPD notifications. An
earlier detect may already have updated the connection status before
subsequent plug handling reads the EDID, so a reprobe is still needed.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index c3db2fcc829a..ae76cc17f407 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -160,15 +160,25 @@ static void drm_bridge_connector_handle_hpd(struct drm_bridge_connector *drm_bri
 					    enum drm_connector_dp_event event)
 {
 	struct drm_connector *connector = &drm_bridge_connector->base;
+	struct drm_bridge *detect = drm_bridge_connector->bridge_detect;
 	struct drm_device *dev = connector->dev;
+	enum drm_connector_status old_status, new_status;
+	bool level_hpd;
+	bool changed;
 
-	mutex_lock(&dev->mode_config.mutex);
-	connector->status = status;
-	mutex_unlock(&dev->mode_config.mutex);
+	level_hpd = event == DRM_CONNECTOR_NO_EXTRA_STATUS;
 
 	drm_bridge_connector_hpd_notify(connector, status, event);
 
-	drm_kms_helper_connector_hotplug_event(connector);
+	mutex_lock(&dev->mode_config.mutex);
+	old_status = connector->status;
+	new_status = detect ? detect->funcs->detect(detect, connector) : status;
+	connector->status = new_status;
+	changed = new_status != old_status;
+	mutex_unlock(&dev->mode_config.mutex);
+
+	if (changed || level_hpd)
+		drm_kms_helper_connector_hotplug_event(connector);
 }
 
 static void drm_bridge_connector_hpd_cb(void *cb_data,

-- 
2.43.0

