Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011392;
	b=X0oGlcv8KIJDW6hvf1X2VATnxqzkJlVmPhmNWXjComqNyqLIyxwc1ar7iT5Oo0x5ufEP
	 pjpnlH13eQza7EXLe+t9V6nKHkvEfUXqjrofVcIxq9inZaKeky8Q5+/42gADZCcUdZje8
	 1UGZZ4eJJfZxE5ery6CsaE7ElHZPHGd0GtPqAb1rkgW0smHzQaERzuh3O28momZawGKQV
	 NVLudn0hh2bV9aDPH+7lp4Yuv2gABp7lkBRjNWNeXhhROg4xUkxbMpNXlm5b52f3tBp+4
	 aTJQMfau0L4zkwz/ChUhIkM+eVbyaTPg2PzGn6cnd+sCeoLXtGzoUFkXyJgKzFWfWEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HweQq4DtpR10YWFSorIYdJoceNON+GRrD2a1J+ySHSI=;
	b=s2ANRMmmxxpAWoPaLKAww1DESmNJxnneELaOV16WHrC6xB1WPgfCd1Q/zuJ1+ypbLYDr
	 NcylFi1UKnuZYawOrQXFC0qYAV27CajxygCqcOIEDDT6PWT6ZpdFDwbAzZGuF88eQFMTz
	 qUXKUwCWBz/pimRkEJvY+WV6uGSOWZzqnWZYOfxPa/JNxsEngMyt5aEV3hJ0/YoDI1zwy
	 EHcHBUBN6vk+s1TFZfEBaEZA2PD1drXHd0AtxzSskNSg2lkcEwXmbWOJubM00KJ6faN+/
	 OuVI58zQ2QyWp8gkGXBxznKHBCSTYnoZRwfizbvUEbDVnkVeR4O0dMRQEIojCWrZPgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tx574ffS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VxTV1iZ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E77606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tx574ffS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VxTV1iZ0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7IGnD2088196
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:36:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HweQq4DtpR10YWFSorIYdJ
	oceNON+GRrD2a1J+ySHSI=; b=Tx574ffSBs4S0dfwfVqHzGAT1kJ3UB2WGMKi18
	rIgN7+VshitQO7hIVsVt0jimVDJrJGDsB/LotO1X4U0cCcVE894D4sppHJDaNzye
	T8ERq41VqyW2cXAsMBvhmuTVan8K5NYrIuTtCsLihaBr149zo6r8Qx2IKU7eflgO
	3u6PV3SKwC+rBWq9IpjeAroN2wRWw0KMPxN6kCtq5JNTTmcYpXZpGJMzz471p2f1
	idW5+LTRiH+mkJ1Q0dPa0y8wPJgSclG8dOb86GDl6Pl45+UgJ1jAODJwng8qEcQ7
	xHjQgCwH7FImgHCpraRxBMKnr6iyTbJrSqYDS9LqkcNGrqEg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st81q7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 07:36:30 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9247ec54d55so29027326d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798011390; x=1798616190; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HweQq4DtpR10YWFSorIYdJoceNON+GRrD2a1J+ySHSI=;
        b=VxTV1iZ0hQyLIBcuolotQcddnBLgq+TDpWKtJTMmHnPonYmtk4WqJVpY11kEHkDEsA
         6/fV+GdOUrahzTeUE+/RnpL2QOzFtHCyqB3DU9JvffdiyQpornawzTh+49BqqxCJlypR
         fsPQdKcMnGKACzdvhGSZ/5OJBkzTpv3zl4gCATVAs/1Y75UP20Ill8+BITR3dyCAhv6c
         9sWeQoU1w8x03s+AF3c33H9mv+H5YPanADtpbQCDiJuC23kgsF6i31oNA0VJ6xaWGorw
         DVqkFXBmZXzqefGdDItflq3e9eTH3E7eEn0At7QfjIhcRb5TrLWag18EWV6n9CKgWBNg
         TH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011390; x=1798616190;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HweQq4DtpR10YWFSorIYdJoceNON+GRrD2a1J+ySHSI=;
        b=EFOYboheFIVh/nq6mEr/HZlQOkUf8y63esT1gWY8PbBeM6KGiX+lsSMBFm1CordD+2
         c1HmLjd0o28qBELu5QHHV7vR4LNNR7NC+6NtWWGWnKtUJu4dJahiPdHYmy/opKJ8HlxW
         q+A5LmQYj0LxdzRtVsRnX9hmVkAPitFKmQ2PYPy6IgjkC/PNOABwn6h/x6KWDOlrVRJ4
         iKROMtfMwlVlaB9mhKZgYcNMRpX+R7NCsMXGBNYGZZMaLZAXl4TGV1p3ZUEpK5A5CIYt
         8t91yG+BOd8AN+NeMk/9B/MrTnFCZ/B92Wn9YWpInZ8IIomsJb3nu3LtrsHI96SOV8Xo
         SbVQ==
X-Gm-Message-State: AB4q+uFgBiEcYmsAWJ8CtMSwUcMoonj7TBkDzXnPPxbP0RvboykqU+aH
	wBDpRuvv8TjOkwPpQlAZ1wk4ohSx46CtsE8374ste8q5Py/1o/T3CoBYtw4FAAIx+ccx6WwLTjH
	ISWenanTfkxGDRYOnHkTIBSWKP739+n12l+rmZJOsTo5bI7naYFK/kHePbrhfdGMfaAqH
X-Gm-Gg: AZFdTZev1KaBeJZdyzgYXdaKS9mqdfVkNNQcDI5/cnlqy566wMoAdlYOJhkqYlf8itT
	/KibuL13YqKHvtCtAs7DILfAxvddcAd9mSewhNfSV1R9oPDOf3o7M9O+UbmzqpbKe6pny+0xLVL
	zAuMAViKn+jrkdh+re0Y3wB8TtIPbWBh+pQN0CAvxyhtQa0rpo21RyW3kEaEQH70GLy4E/PwWTs
	j+LB2z8jh/lW3GxopqgjvKZRopRllZDa88Oa2gd2IHkkcv9jil5OwSMQKmtUHsalatIyWjIB+8Z
	+N+ACmhOu77RT80TlUnoM9z1VBQz4wWjPlQ9p2hI6TCWM07PjSy4WIgQvMIZX3SP0qklKTzxMCl
	W1zLJFruwV4b4PziER+OBMVH2goWZWwq+ZLuxXoFvTbu4c55Kt+XRftfLFcidHsGy08bSrJLgJy
	4rgTcvSQ1m0hKn3U8yfn5TMuXGE8rGo7dwGythJNc7J6wYusQ=
X-Received: by 2002:a05:6214:c25:b0:923:f3e5:2169 with SMTP id 6a1803df08f44-9249fe30759mr88190296d6.25.1798011389837;
        Tue, 22 Dec 2026 23:36:29 -0800 (PST)
X-Received: by 2002:a05:6214:c25:b0:923:f3e5:2169 with SMTP id 6a1803df08f44-9249fe30759mr88190026d6.25.1798011389430;
        Tue, 22 Dec 2026 23:36:29 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef37f30sm99067906d6.33.2026.12.22.23.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:36:29 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:36:21 +0800
Subject: [PATCH] drm/msm/dp: power down the sink before turning off the
 link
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
Message-Id: <20261223-msm-dp-sink-d3-v1-1-c36ed0ea3736@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPR5K2sC/x3MQQqAIBBA0avErBsotYiuEi00pxpCCwciCO+et
 HyL/18QSkwCY/VCopuFz1jQ1hUsu40bIftiUI3qW6U0BgnoLxSOB3qN5BprBmetoQ5KdCVa+fm
 H05zzB6isHq9gAAAA
X-Change-ID: 20261223-msm-dp-sink-d3-eb0a48baa4e5
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798011385; l=2639;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=xrLzpOWePVK0SLAc5HfvIyVIQX4dvbuxk6+EFZQMbDY=;
 b=ITp233j2ZoZYJ56rb86fuDpKcYyICI8xL78MNWHXFqUcRPHt7LsLYfe7w1B4jZ5nt9Nypu39D
 4V4npkgyAYdDl/qORvd3K+s2ryIHl+nXggn0zn6t82COOGaZjp5dkRl
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX4nJLNWCXERTL
 hs8br2V8RBJa+WZD+GMorHPnFDTR3sjj8qT/Ys+/TuSZN16ht5JLo+HjDNximKbTAJTrIJ8/lIN
 DOT6RouXCA+jmKLLzNH1Ir7kATS9jXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyOCBTYWx0ZWRfX6AXXMClAy6Fy
 HXQP0wrCAQwcO/hRJltX5Cy/B7fe+z+C4d1tfL+dilvvFe9P3Q3P3TJNQGrnPMdO+se2ghrfA/w
 K5C0I3BII/maahRA5rXtPbFGPMQueywIRFbXohxOJxP4PAjARn0JLKFR3mjuwBFt3lNJjy5/tIt
 kzaAr2ZR/sUDiQeMxPWU3N3Ie4aTabLeGpy1KE3Ck+RdFqHnDDeDVcXOIWRTkzmiHql3+4IESpq
 5MqPsVei8tI9V/Lc9Wl2rONw4DWYguRWKFfvp2Kp0pRdXGkSFThZslKSOPIavsVEm9ccO79KE48
 0h2wHX5NYZQzfxUoJ3iLeDiP+S3PbOtQcAWcwzQaKa93GDATxMUulZHWCcnqcT07To91Dj5iyYo
 T43xNNtBWl6f9f/YY8ww/Jb5T5l8jacOxYs/g9HfcuXsZZs1O1P8Une0WSRps+TIygqeqhthgXv
 oDNvQRf7VNdcnFXxfRw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b79fe cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=u7rvtbKk3nlCkZqM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Y6intPzJxn1x0heZMkIA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: ax9kBKDQwrrILJ9T-k6P9tLCcLd0G6aN
X-Proofpoint-GUID: ax9kBKDQwrrILJ9T-k6P9tLCcLd0G6aN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230028

When the DP display is disabled the mainlink is turned off while the
sink is left in D0, as DP_SET_POWER_D3 is only written when the sink
count is zero. The sink sees the link go down and raises IRQ_HPD.

On Hamoa and Purwa with an external DP monitor over USB-C, this
IRQ_HPD is delivered through pmic_glink altmode, which is a wakeup
source. If it arrives after the system has entered suspend, including
deep suspend, it wakes the system up again.

Put the sink in D3 before turning off the link whenever it is plugged,
and set it back to D0 before link training. Keep DPCD 1.1 branch
devices with downstream HPD in D0, as they may miss downstream hotplug
while in D3; i915 does the same in downstream_hpd_needs_d0().

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..4c67393bc814 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -645,6 +645,14 @@ static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 	return 0;
 }
 
+static bool msm_dp_display_downstream_hpd_needs_d0(struct msm_dp_display_private *dp)
+{
+	/* DPCD 1.1 branch devices may miss downstream HPD while in D3 */
+	return dp->panel->dpcd[DP_DPCD_REV] == 0x11 &&
+		drm_dp_is_branch(dp->panel->dpcd) &&
+		dp->panel->downstream_ports[0] & DP_DS_PORT_HPD;
+}
+
 int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
 	struct msm_dp_display_private *dp;
@@ -672,6 +680,8 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
 
+		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, false);
+
 		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
 		if (rc) {
 			DRM_ERROR("Failed link training (rc=%d)\n", rc);
@@ -1656,8 +1666,8 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 		return;
 	}
 
-	/* dongle is still connected but sinks are disconnected */
-	if (dp->link->sink_count == 0)
+	/* Power down the sink first, otherwise it reports link loss via IRQ_HPD */
+	if (dp->plugged && !msm_dp_display_downstream_hpd_needs_d0(dp))
 		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-msm-dp-sink-d3-eb0a48baa4e5

Best regards,
-- 
Yongxing Mou <yongxing.mou@oss.qualcomm.com>

