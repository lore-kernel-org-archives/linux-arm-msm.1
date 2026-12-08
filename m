Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728013;
	b=tcnTE/yOGaSxmwmh67/+jI2qoE2Z2nEHbcxcWrmqmTAEBGZdgZ+BWlW60KrRRJobkn41
	 QlUNWCUeyz5CvINMa1oUIdg3AYXyL3HQL7pbbUBHGGuvHN9/g6cwVCuUKE0/gHlfz9w8S
	 8PkWDeFYIeJCrEQ2bTlx8xzjQigFkAgMG2NKrT96ekNMfRAC75ClNIoL5fLBN78w0pz8H
	 PdZgKauORU0I7Crmmgc3BZ0BhP4Vw4llbMTzMac4AO7l89Am9FO0AUq86CJqN1U226zhQ
	 Y7wGEDIsyNzrR5hZw/xGiew6zHOuKG6D5sr7W3NiFqq71uN5AOHOiNGEV/cv0MDiIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
	b=Wvlgcw3OxWOqXhqW7ZcLlzXalMqdzUaxayvGZcGRo/hf/nFQiGM7dbcmU7wlwKt+f9fO
	 3z04b2nIifz5px6VvZ8u5Ifyi9pGCPT8b5eLpJTUkGB1bW2jUROAPXs/ykHOATXTjbVjK
	 uTbwcTpy8abg7lAvR/3BocH9uFjdsq4+uDifECozw1Pm8j8kF77Tmv/+ryFhejYwOAqI2
	 yEZvhuJpZ3viU0zg461+ogNVWPFEeNgsBlrIW/I80Rb+o+yLYzdLYnQzX1WACVhesSyfC
	 1x/YiMAg29G9vqhVPJ3BvrrDhmBlzZGZgn5vc9MOhZ9nFZpnRNoSe2ekcEYbcei5Ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROUI4AKO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bH+bl6Vm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6940D606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6940D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROUI4AKO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bH+bl6Vm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86BIkq4098356
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=; b=ROUI4AKOK4wDleMM
	ioJNbUS4dTWJl/H2U1jJVe5pL5o6kWibhxjKQbKsuJCtl/6P6hsM3pC4apLOmjyc
	qjMn0W2IjxBftwwc6gDT1XqyllI0ZaJlbBC1TIJP2uoDphBFmQXfgbQDRpJaDnfv
	f95QJyL/hl7zQljf/aIi2r0OBttWxdM2kSLL47RQzdieLR8ce1Lwkzn0MJvtar+E
	2V550kGRBB8xTwxsbi2K0NcBeDaUgWKQVJZgi2KlXB+fmb6BDwTDykAGpSbMd11j
	BOz/wxrrrSAGvp0IFVC5JPp3dY3uZRAjf2QLPg6QPz7sAq+G0+iwu9hPlCsf9V6u
	Q8K8qQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:06:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso131053985a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728012; x=1797332812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
        b=bH+bl6VmMr4pPkeQSNIsIlN2z0h+K2Wg05eyq931xjRq4sI1STfXEomsAbkDdy5ruX
         7fYmd0Eu1vZiSa/wlJkED9UB7I+Y4VLoCrTDe7W7orpfy3zX9Ly3vd5azcz3xQIFdbeU
         A3MEoSuWXZGcEQML6Isq9hnT7hL0cmHqswzRca2mGGjgOMsQD3joSscQB+cdb2i5ToTq
         /mo94RsrGZsRQyW1y5UvjVl5+0frBkDnJhAdafyO8k4aSrel+KR2hzDs3TgCeHm9/b/S
         VxRtkOKv/XwnuQjxWkAp4WcMNX+NKSjp8VAIwQOyHWxD6Nrq6pEETTm6Z7Qw6aTYnGxJ
         srHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728012; x=1797332812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
        b=buePjOjLQTZDdOSBjAMndsN9Lap/y19Re5V2DydjmqJ+BFN8r4v5rtabGm6xJNl8u/
         RiPxAKixQQ5zks/RDs0vZAJN1N1HgtPySiTZo9A58X76uDK6MRpkpwnbwDgYW2tmb7nS
         ybnT4gYYTL1uprI7tVjMHyvsCqtp2+W3N8IchsamPVJLNyPlbRCkXMGninGqi9N9oIwt
         RDJJK5IMB1VNRFbjjzGHXNcvjImlHjtyIFYKhd0cVa/A5c/7eFc4oghc2PITidG6Bkjf
         uZQIasXICQ1H7glozl9Op3YlNnUtRmpqxDsygFtpKX0k1W7Hkd6PkAe4RlI6zPKp5yaN
         TXVw==
X-Gm-Message-State: APuU4Z/9qkCM5X2ppLUOBOq8GVk35pfXlh5utjhjph651GO/SmiINTD8
	f3I9pXoLVGNuVdEe7h0GYEnI7e48vierIHogfhi6iKKbAN9hd0X+FbKUprVhsOaovJzYEfCdmZS
	2L/J8hWhzMMwATKKYarFxLq72b3CI/Oc82DJFGO0D1JZKJUYqT50ArggT2UPfIIQdfw7+
X-Gm-Gg: AZFdTZeP5duNayNNL4Jdp4yNM0UKngHgOtVAAhqEi+a5NaxASFOx9OzapxFTkwB9Dxq
	i9vo3U9MflNweZprfgTCSL3rrHFTf37L4NJj09L+dVhvL1Y4sAuRwyb2thklwi9goJaNzMBEetw
	MAPY67/MqOMUmm9MtCR75x+8VYD5CTPAxF0t3pXZwm+mJolEe7nZuEvDVTtMST226bBG7DbeTTJ
	1kjg834ejZIXcRLxEhtzogLhYRjE9Mas+cWeCknYQ3ykBRrCeCZMG45Q3h0CYjY0Cdqzx4edfHN
	4f81eoual2xXk/2pAE7GRjgcTseSbfW/olc/NuN8DhaiU7v7UENXH4PPgvX+qBEgXHCR1em+88W
	enHzazOsr0/PkAT76xYJpiwS5Ic1aqScfmQZ2XORkLUVkG7czgCKVIU8SbdTTxIb2c74/RScJf9
	lnIHb/6UnK3neJhvyVpFeFu+CS5vTPrr7jaYuS
X-Received: by 2002:a05:620a:4721:b0:944:1291:6cd9 with SMTP id af79cd13be357-94a82e069c7mr2161178285a.68.1796728011687;
        Tue, 08 Dec 2026 03:06:51 -0800 (PST)
X-Received: by 2002:a05:620a:4721:b0:944:1291:6cd9 with SMTP id af79cd13be357-94a82e069c7mr2161173085a.68.1796728010988;
        Tue, 08 Dec 2026 03:06:50 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:50 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:37 +0800
Subject: [PATCH v10 13/31] drm/msm/dp: add MST connector creation and
 topology callbacks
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
Message-Id: <20261208-msm-dp-mst-v10-13-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=11337;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=XvAMUHzSONfKiL3uXei2QmoFxC0nND0JO2PbXWYnM3E=;
 b=26/GONB/02Jk6pgpnOXtprzXdl4ijCd4uo/dKYpqs6RqJ2fc10oYXlVJ3cxl/Z1iBVISLqOez
 CH6VxKil3y0CfI2RFAAfrKVPduUq1D0G8MaS9twZpssN84j9EKdBEyQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: AgW6EbKfFdnqlzvs8Mwbm5rsPS0fJm6J
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4cc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=GJtbOMTFraADIdR_4R4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9rcla5g18zzr
 cRgjhOsXklgaMp7vyZBj0mxMr6ygu74SSMyTRPDZ60PSKhhNBsYhsOwa1oS4qqyZK2Hz39y9xf3
 pbNKOpsVA4VYFdkqdGMeh800lgE9WGw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9mtEf4STCfTd
 eqHIkfXyq0+28wd3J23B/JWxqfbAUt1IyTp287zcwqW7m9eud24QxV7AkbxxK6yDQ0oQ5PniK9A
 1EaceIL4Co5Es8q/dJu/e2RI5J1kS/ebRpwNq8z9dcAEY+MGz35LQLButvopFpeh2J+VrJJOn7D
 pNxJH6ydSBsjBbqC+6O4M01j3nNcOBTHobl4t0oNOYULX3jSooX5YfoYJXqebhjBX05PcwxkEsN
 D09ECIKh5gbxIxADNBvihMtd4isxIAbARHAzJcyM4S5xZPg4zb5hxytPbe7ICs1R/SSqEYOSHGk
 yhuXlqAoMx+2MXfXN/Z31UJo7XRfaaj5pvoWhvOPl9Nb6qsfM4AAUqPRthwYPb67OFzSY600Cs/
 eIQ0jgAepjPP6yanadL+M0t53dJoedsbpSyyQb0+AkT3AEKHrek5005gI6HQNU0fInaj1DhBrN+
 V68xaNEOBLkwflRK+IQ==
X-Proofpoint-ORIG-GUID: AgW6EbKfFdnqlzvs8Mwbm5rsPS0fJm6J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Register the add_connector topology callback with the DRM MST manager
to create DRM connectors dynamically for MST ports as they appear.

Each MST port is represented by a DRM connector. The connectors are
attached to all available MST stream encoders, allowing encoder
assignment to be determined dynamically rather than being permanently
associated with a specific stream.

This enables MST sink ports to be exposed as DRM connectors.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c |   4 +-
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 274 ++++++++++++++++++++++++++++++++++++
 2 files changed, 276 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 62f4e6f22923..7a80695f60f3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -816,7 +816,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 	link_info = &msm_dp_display->panel->link_info;
 
-	is_yuv_420 = drm_mode_is_420_only(&dp->connector->display_info, mode);
+	is_yuv_420 = drm_mode_is_420_only(info, mode);
 
 	/*
 	 * YUV 420 is carried over DP by signalling the colorimetry through a
@@ -833,7 +833,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	if (mode_pclk_khz > DP_MAX_PIXEL_CLK_KHZ)
 		return MODE_CLOCK_HIGH;
 
-	mode_bpp = dp->connector->display_info.bpc * num_components;
+	mode_bpp = info->bpc * num_components;
 	if (!mode_bpp)
 		mode_bpp = default_bpp;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 1d9d216a2934..94f1382b09af 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -7,10 +7,20 @@
 #include <drm/drm_fixed.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/display/drm_dp_mst_helper.h>
+#include <linux/pm_runtime.h>
 
 #include "dp_mst_drm.h"
 #include "dp_panel.h"
 
+#define to_dp_mst_connector(x) \
+		container_of((x), struct msm_dp_mst_connector, connector)
+
+struct msm_dp_mst_connector {
+	struct drm_connector connector;
+	struct drm_dp_mst_port *mst_port;
+	struct msm_dp_mst *dp_mst;
+};
+
 struct msm_dp_mst_encoder {
 	struct drm_encoder *enc;
 	int stream_id;
@@ -25,6 +35,269 @@ struct msm_dp_mst {
 	u32 max_streams;
 };
 
+static void dp_mst_connector_destroy(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+
+	drm_connector_cleanup(connector);
+	drm_dp_mst_put_port_malloc(mst_conn->mst_port);
+	kfree(mst_conn);
+}
+
+static const struct drm_connector_funcs msm_dp_drm_mst_connector_funcs = {
+	.atomic_create_state = drm_atomic_helper_connector_create_state,
+	.destroy = dp_mst_connector_destroy,
+	.fill_modes = drm_helper_probe_single_connector_modes,
+	.atomic_duplicate_state = drm_atomic_helper_connector_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
+};
+
+/* DP MST Connector OPs */
+static int
+msm_dp_mst_connector_detect(struct drm_connector *connector,
+			    struct drm_modeset_acquire_ctx *ctx,
+			    bool force)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp *dp_display = mst->msm_dp;
+	struct device *dev = &dp_display->pdev->dev;
+	enum drm_connector_status status = connector_status_disconnected;
+	int ret;
+
+	if (!dp_display->mst_active)
+		return status;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return status;
+
+	status = drm_dp_mst_detect_port(connector, ctx, &mst->mst_mgr,
+					mst_conn->mst_port);
+
+	pm_runtime_put_autosuspend(dev);
+
+	return status;
+}
+
+static int msm_dp_mst_connector_get_modes(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	const struct drm_edid *drm_edid;
+	int rc;
+
+	drm_edid = drm_dp_mst_edid_read(connector, &mst->mst_mgr, mst_conn->mst_port);
+	drm_edid_connector_update(connector, drm_edid);
+
+	rc = drm_edid_connector_add_modes(connector);
+
+	drm_edid_free(drm_edid);
+
+	return rc;
+}
+
+static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_connector *connector,
+							    const struct drm_display_mode *mode)
+{
+	struct msm_dp_mst_connector *mst_conn;
+	struct drm_dp_mst_port *mst_port;
+	struct msm_dp *dp_display;
+	int required_pbn;
+
+	if (drm_connector_is_unregistered(connector))
+		return MODE_ERROR;
+
+	mst_conn = to_dp_mst_connector(connector);
+	mst_port = mst_conn->mst_port;
+	dp_display = mst_conn->dp_mst->msm_dp;
+
+	/* Use minimum possible bpp (6bpc RGB, 8b10b) to avoid rejecting modes
+	 * that would be feasible at the actual link bpp. mode_valid must not
+	 * depend on negotiated parameters.
+	 */
+	required_pbn = drm_dp_calc_pbn_mode(mode->clock, (6 * 3) << 4);
+
+	if (required_pbn > mst_port->full_pbn) {
+		drm_dbg_dp(dp_display->drm_dev, "mode:%s not supported.\n", mode->name);
+		return MODE_CLOCK_HIGH;
+	}
+
+	return msm_dp_display_mode_valid(dp_display, &connector->display_info, mode);
+}
+
+static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
+					     struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+
+	return drm_dp_atomic_release_time_slots(state, &mst->mst_mgr, mst_conn->mst_port);
+}
+
+static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
+					struct drm_encoder *enc)
+{
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		if (mst->mst_encoders[i].enc == enc)
+			return mst->mst_encoders[i].stream_id;
+	}
+	return -1;
+}
+
+/* Whether @conn is an MST connector of @mst that is enabled in @state. */
+static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
+				    struct msm_dp_mst *mst,
+				    struct drm_atomic_commit *state)
+{
+	struct drm_connector_state *conn_state;
+
+	if (conn->funcs != &msm_dp_drm_mst_connector_funcs ||
+	    to_dp_mst_connector(conn)->dp_mst != mst)
+		return false;
+
+	conn_state = drm_atomic_get_new_connector_state(state, conn) ?: conn->state;
+
+	return conn_state->crtc;
+}
+
+static struct drm_encoder *
+msm_dp_mst_atomic_best_encoder(struct drm_connector *connector, struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst *mst = to_dp_mst_connector(connector)->dp_mst;
+	struct drm_connector_list_iter conn_iter;
+	struct drm_encoder *enc = NULL;
+	struct drm_connector *iter;
+	unsigned long used = 0;
+	int stream;
+
+	/*
+	 * The core calls this twice per check, and relies on seeing the encoder
+	 * change to run steal_encoder(). So decide from the committed encoders
+	 * only, never write the connector state, and make the result depend
+	 * only on which connectors are enabled in @state.
+	 *
+	 * A connector that stays enabled keeps its stream.
+	 */
+	if (connector->state->best_encoder)
+		return connector->state->best_encoder;
+
+	/* Reserve the streams kept by the other connectors that stay enabled. */
+	drm_connector_list_iter_begin(connector->dev, &conn_iter);
+	drm_for_each_connector_iter(iter, &conn_iter) {
+		if (!msm_dp_mst_conn_enabled(iter, mst, state) ||
+		    !iter->state->best_encoder)
+			continue;
+
+		stream = msm_dp_mst_encoder_stream_id(mst, iter->state->best_encoder);
+		if (stream >= 0)
+			__set_bit(stream, &used);
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	/*
+	 * Hand out the remaining streams to the newly enabled connectors in
+	 * connector list order, lowest stream first, until we reach @connector.
+	 */
+	drm_connector_list_iter_begin(connector->dev, &conn_iter);
+	drm_for_each_connector_iter(iter, &conn_iter) {
+		if (!msm_dp_mst_conn_enabled(iter, mst, state) ||
+		    iter->state->best_encoder)
+			continue;
+
+		stream = find_first_zero_bit(&used, mst->max_streams);
+		if (stream >= mst->max_streams)
+			break;
+
+		if (iter == connector) {
+			enc = mst->mst_encoders[stream].enc;
+			break;
+		}
+		__set_bit(stream, &used);
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	return enc;
+}
+
+/* DRM MST callbacks */
+static const struct drm_connector_helper_funcs msm_dp_drm_mst_connector_helper_funcs = {
+	.get_modes =    msm_dp_mst_connector_get_modes,
+	.detect_ctx =   msm_dp_mst_connector_detect,
+	.mode_valid =   msm_dp_mst_connector_mode_valid,
+	.atomic_best_encoder = msm_dp_mst_atomic_best_encoder,
+	.atomic_check = msm_dp_mst_connector_atomic_check,
+};
+
+static struct drm_connector *
+msm_dp_mst_add_connector(struct drm_dp_mst_topology_mgr *mgr,
+			 struct drm_dp_mst_port *port, const char *pathprop)
+{
+	struct msm_dp_mst *mst = container_of(mgr, struct msm_dp_mst, mst_mgr);
+	struct drm_device *dev = mst->msm_dp->drm_dev;
+	struct drm_connector_state *conn_state;
+	struct msm_dp_mst_connector *mst_conn;
+	struct drm_connector *connector;
+	int rc, i;
+
+	mst_conn = kzalloc_obj(*mst_conn);
+	if (!mst_conn)
+		return NULL;
+
+	connector = &mst_conn->connector;
+	rc = drm_connector_dynamic_init(dev, connector,
+					&msm_dp_drm_mst_connector_funcs,
+					DRM_MODE_CONNECTOR_DisplayPort, NULL);
+	if (rc)
+		goto err_free;
+
+	mst_conn->dp_mst = mst;
+
+	drm_connector_helper_add(connector, &msm_dp_drm_mst_connector_helper_funcs);
+
+	conn_state = connector->funcs->atomic_create_state(connector);
+	if (IS_ERR(conn_state)) {
+		rc = PTR_ERR(conn_state);
+		goto err_connector;
+	}
+	connector->state = conn_state;
+
+	/* add all encoders as possible encoders */
+	for (i = 0; i < mst->max_streams; i++) {
+		rc = drm_connector_attach_encoder(connector, mst->mst_encoders[i].enc);
+		if (rc) {
+			drm_err(dev, "[MST] failed to attach encoder:%u to conn:%d rc:%d\n",
+				mst->mst_encoders[i].enc->base.id,
+				connector->base.id, rc);
+			goto err_connector;
+		}
+	}
+
+	mst_conn->mst_port = port;
+	drm_dp_mst_get_port_malloc(port);
+
+	drm_object_attach_property(&connector->base,
+				   dev->mode_config.path_property, 0);
+	drm_connector_set_path_property(connector, pathprop);
+
+	drm_dbg_kms(dev, "[MST] add_connector done conn:%d max_streams:%u\n",
+		    connector->base.id, mst->max_streams);
+
+	return connector;
+
+err_connector:
+	drm_connector_cleanup(connector);
+err_free:
+	kfree(mst_conn);
+	return NULL;
+}
+
+static const struct drm_dp_mst_topology_cbs msm_dp_mst_drm_cbs = {
+	.add_connector = msm_dp_mst_add_connector,
+};
+
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux)
 {
 	struct drm_device *dev = dp_display->drm_dev;
@@ -35,6 +308,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_d
 	if (!mst)
 		return -ENOMEM;
 
+	mst->mst_mgr.cbs = &msm_dp_mst_drm_cbs;
 	mst->msm_dp = dp_display;
 	mst->max_streams = max_streams;
 	mst->dp_aux = drm_aux;

-- 
2.43.0

