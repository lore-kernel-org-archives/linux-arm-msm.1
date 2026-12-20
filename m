Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773928;
	b=PKEFAt59u+9dPB7tOhQKSytt/C1OjUtX+Vydo1dvUERVyF8aPkcjiwJ2rrebZXD5GUFa
	 YmJUULNntcN6524FPppsdoSXIflUuM72j8Z2q4xoI8rhuwJ010CyXERYlkoo0YyeJmrw6
	 cIDlE3dN2z5MKWASNMCz0HDiy1bKC9u47MRhGN+FJkOoKXVNupmx6dncpdfcrGOURK+Ai
	 bB4I9gLUXnLmw5CNwNe/DxAzJE0FWSVfG3Y6aqe7IahDVzFx3FWfPmqHnvE3eH7YTrXDp
	 1wg+OyVBRle7fCQ2+CQbv0wrZ2IdyMvLe/tIcVkHM1yqgPV/wSu2a+0lWGwdZZTcWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=;
	b=ZbcMCieXdmI5oqrwNpK3eGoI+5ZuamtRdYNVsZ9R75NaP56j6RWMzFAVidNID+pqxiYy
	 iy/BgzSa25715DBKNaalgMoQrUn89tQUSaoYxuK5+tLb9eF+YAeZ0asrCObqV7Bg9BtU6
	 dOlDVGvChNSmlJtWNa9ygh5Mswa+hjBdMWprnEUywk+yeOcpVggQCaXkkJHcE23wCgqqg
	 8+cBUlnM49oakZ9ULw6aKuoQjwjmWa1o+3F7g1sfJW51QaW0MmH5OIEgFiZrUPN6sV7fz
	 CdE1/bV90Fr5Y0iCBW9qfIJZ5kgea+iM3f0Fep7s6m41d1lklB/JBOxFABzf5HFQmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHYDB9Nk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg+vKIGd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80453606A339
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80453606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHYDB9Nk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jg+vKIGd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9oqKC4140359
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=; b=pHYDB9Nk5nZuHf5F
	rNFseYvqkGLV7Y/puTb1RqQqrQDrDmMrCe4Si0fm45yodVhYCzcn8funQOV2x+PL
	GWdCcQZnJYseS9E2TNWKXQH9Eb7069qa3jLkfNUt5D53w/PazVcgylXfHSYItSR1
	D8jeiKEf5xAzybXuNo2cqpwHpMnoeMv+xfmLVMdxlJ+lEqCiudUG98TnzBSiDVTm
	IgIhVSWu2U7L9HDUATGoxcZFtLwn+K8OTl2yxoWBex3caO+6z8qe6dh7fE6SWkbz
	OlBDIX47VrlpHwqwLdKRlT8Hb6UC0Az6hVXlzvXSYM2l4Nsosli3VeoA82AmpbVY
	FRde3Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeuj92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so5116247a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773926; x=1798378726; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=;
        b=Jg+vKIGdAaIOJXJQ85IjEFcZAXD3aHHQ3exfjU86ndrJV6MNjYxcluuR5XWLQM0DYW
         a6c84JX+RG+DbNxhOEExstxyY36s31poXN+Fd+7yoMa25FSr6rTNsszSfEhaBYRFU8yY
         b17EqXIl2YAdNIAtGuWD5GdsDEES5Tp+F1TeB1C+L/Trad74ZrMvVOvO7o9t9R/2mWNQ
         9+VA61HkNXWV0aMO5NISBD+tL/XE7FA7jRtOSgvLGXL+tB8XhmZWpIReWbjNiIFFXtCn
         Nv5LNZ2Ls9GsizA+nPG0KBVhpHt4jhNGNg26/+ubSgQzE9J7nXGUE2jVLTAZeHFRF/ik
         /9/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773926; x=1798378726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=;
        b=Hp1ZioHoypTArCIc35y7XQniXB6iCY6alSOAvPCu/gepgEpdfaQyrePsHYYlD9yeDR
         BUAkfxqzKQYaDS6evgd8QtxZJAPjFGaNpZ+zVqJpqacN4NySPCCFwOvYxS0esJcP0vlN
         0DFtaBcz0R3PbzCl/Xz8p6c/Cww2gT4LBZH0MtwxLLb+izAag94wUMPIDRBTzWdI7RsG
         Y0IdYZkeyArNp9CeLTC8aws1h97O+Y4yBY4aiJzyYGMQ+WxnbLZjuM0rxu2n+aXU6h9o
         gy1wqwztqrRviN3AAp8HW6uzlSZruXZMqJJHz9prpY3ooBGyfS3PouDr2Sacs4V+2Gww
         /3vg==
X-Forwarded-Encrypted: i=1; AL+hErFZBCIt+48Ax/yOIIznRp6+TlrLlwBMR5Gk2QqzzAnBC6z2uwBJkcKzgzyXyBCrX0efASNNVwtK0wgwC7eX@vger.kernel.org
X-Gm-Message-State: AB4q+uEzyPYnT295e3BIJiRGvA+koP8Cd1ExX9VXTAeY6qVpAwFhXcWD
	6mVih4QEgPTkxhOlmLV8AhfGTtOBIsu1YH4Qs5LTrFI9uSy41GCa6trJA8O0MNISs57aRUkrcyF
	Gw8K4ACcq0BQ1eR2aMCCIF1M5B60L67ZGsvlDeab8v2/PVp6Hr0jDYTmQMVKZ9feKD5Ed
X-Gm-Gg: AZFdTZeJEcGE+/0Khmsz6fk0KzY/4d/AqPDs0RVoEbBmVEs9LBAqWlmvIWVebua8OVL
	U36XxuIz+i2/1VTY+cXq2tiio7zIq4rA71RWjborQw7BXeVUJiZVRzrd3gnKNFFJrCztGiKnL0h
	HW15vrGb1QNZ1Um4KHDTb2oRfFRcRec1gqgkc2Se+xC5CkiPBUK8Pm6mvRB6thHzorptWMJy+Q1
	zGSjTaCVd6G5MZ1vY26/4bRgECImBOqau1b6dDfP9wGLMrsfS5reJdkyxwtVUSiLQhxaC/Gv0B5
	eznNW0HiG1xySOCuec+ebSDmDXFhvnGIIim6fceQEXO/kTTlrJL/uhrO4YN5zCFLOl8hO714gGw
	9E3waSltmjkXI6nujLNrm8xYEYohfh2yQdakoX/da4NFFYI0jCavZzloMwsufj0K501SvZn+yGf
	Fn8G9scyuQjN8HsYqVPqIp
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b9b6925baamr3388587a91.49.1797773925915;
        Sun, 20 Dec 2026 05:38:45 -0800 (PST)
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b9b6925baamr3388557a91.49.1797773925326;
        Sun, 20 Dec 2026 05:38:45 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:45 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:15 +0530
Subject: [PATCH v2 04/15] drm/msm/dp: calculate DSC candidates within
 source and sink limits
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-4-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=12869;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=XImeW5cAegmz6zUNyW1hQz5nXGn1Uyp6QZWtknhc6xw=;
 b=mbRg9xclTyVnwTe6TwZQv9uNryqVH57ufAqJV5QxNQbo5uDzY8QpH853U3zFnd4XYtvszsre/
 Vv2a+bpx6pKCrDURc2smoUetFfn5gt93LVp9/YhX+rW4ZTZbpMm9DGG
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: ahfXlCpBSt9vF-F9MHK9QNtPopAkpEIr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXxPYrlBdhYdhn
 0eCUARDHy4Bj0vlRdavFaUcx2lOYpJtLksZcfowQxFbXKpHdAqncT6WDzCvgCVZUnhEzt1Ah9fU
 M07u3JaJgkZUdQitZX+6CneEQJP0VJ0x6bOSH03nc0NjXNcI3HcVlh+X9N82eXnhra1NIDndOGF
 QRAArKvOhkAgJYt/NI/3xrztCmGTOkqkGJHXHchPy/UHckaE68Vh+yed4jsSHtNYoCgSB6UbLG/
 vSBNpkfVEkzaQ70C398y/7S/xwlSBrWU5MkGyxpPhDRtu9InZgbwrSarLSUZCclcNsNiBnE1c8/
 mZwE0lcfVs9TSxbXDlWCPXg3DCd+XeBlvIQseLrQRxN+lmTBnMELmjhWIdkIvjkWRDbGMKvxKCU
 dqvuUo8PeiNic7KObpIoW5K5upDf7MWhjyiVHnQG9CWpxYnetDhi7qba1RusnXcsjStFRZ5H+TH
 jRKl9/f31rdDkLU0qsQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da66 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=1GUEMtpwfFK-qUypj5gA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: ahfXlCpBSt9vF-F9MHK9QNtPopAkpEIr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXyMGbuootGqes
 XsItlNbQHkCLTfLF5DWyTZ3otWvqmudqiYCfOBdSLhei7ffLDTW+bff/XyHbtt5Efh26BYGKIpJ
 a4/j2wOI8CDXXZa5LRD9o5DbYqxWr+Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

When FEC is enabled, its overhead has to be considered while checking
whether a DSC mode fits the available DP link bandwidth.

Add DP DSC helpers that build an RGB DSC configuration from the cached
sink DSC DPCD block and source encoder limits. Validate the sink input
depth, slice width, slice throughput, supported slice count and available
link bandwidth before marking the mode as DSC-enabled.

Store the selected DSC configuration and transport accounting in the
caller-owned display mode so later patches can reuse the same values for
MST payload calculation, TU programming and hardware setup.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig       |   1 +
 drivers/gpu/drm/msm/Makefile      |   1 +
 drivers/gpu/drm/msm/dp/dp_dsc.c   | 240 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h   |  31 +++++
 drivers/gpu/drm/msm/dp/dp_panel.c |   1 +
 drivers/gpu/drm/msm/dp/dp_panel.h |  11 ++
 6 files changed, 285 insertions(+)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index ed1c4775d1e9..65b49aeca6e4 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -122,6 +122,7 @@ config DRM_MSM_DP
 	select RATIONAL
 	select DRM_DISPLAY_DP_AUX_BUS
 	select DRM_DISPLAY_DP_HELPER
+	select DRM_DISPLAY_DSC_HELPER
 	default y
 	help
 	  Compile in support for DP driver in MSM DRM driver. DP external
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index b394a7ccebd4..cc14c5a47fb9 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -146,6 +146,7 @@ msm-display-$(CONFIG_DRM_MSM_DP)+= dp/dp_aux.o \
 	dp/dp_debug.o \
 	dp/dp_display.o \
 	dp/dp_drm.o \
+	dp/dp_dsc.o \
 	dp/dp_link.o \
 	dp/dp_panel.o \
 	dp/dp_audio.o \
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.c b/drivers/gpu/drm/msm/dp/dp_dsc.c
new file mode 100644
index 000000000000..c6355c95e842
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.c
@@ -0,0 +1,240 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved. */
+
+#include <linux/gcd.h>
+#include <drm/display/drm_dsc_helper.h>
+
+#include "dp_dsc.h"
+
+#define MSM_DP_DSC_TGT_BPP	8
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes)
+{
+	/* Each slice ends with lane padding and one EOC symbol per lane. */
+	return (roundup(dsc->slice_chunk_size, lanes) + lanes) * dsc->slice_count;
+}
+
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes)
+{
+	if (mode->dsc_enabled)
+		return DIV_ROUND_UP(msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * 16,
+				    mode->drm_mode.hdisplay);
+
+	return (mode->bpp << 4) / (mode->out_fmt_is_yuv_420 ? 2 : 1);
+}
+
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes)
+{
+	u64 required, available;
+
+	if (!rate || !is_lane_count_valid(lanes) || mode->drm_mode.hdisplay <= 0)
+		return false;
+
+	required = (u64)mode->drm_mode.clock *
+		   msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * MSM_DP_FEC_PAYLOAD_DEN;
+	available = (u64)rate * lanes * 8 * mode->drm_mode.hdisplay * MSM_DP_FEC_PAYLOAD_NUM;
+
+	return required <= available;
+}
+
+static bool msm_dp_dsc_bpc_supported(const u8 *dpcd, u8 bpc)
+{
+	u8 bpcs[3];
+	int i, count;
+
+	count = drm_dp_dsc_sink_supported_input_bpcs(dpcd, bpcs);
+	for (i = 0; i < count; i++)
+		if (bpcs[i] == bpc)
+			return true;
+
+	return false;
+}
+
+static bool msm_dp_dsc_source_supported(const struct msm_dp_dsc_caps *caps,
+					const struct msm_dp_panel *panel,
+					const struct msm_dp_display_mode *mode)
+{
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+
+	if (!caps->num_encoders || panel->stream_id > DP_STREAM_1 ||
+	    mode->out_fmt_is_yuv_420)
+		return false;
+
+	/* DP wide-bus halves every horizontal timing value. */
+	return !((drm_mode->hdisplay | drm_mode->hsync_start |
+		  drm_mode->hsync_end | drm_mode->htotal) & 1);
+}
+
+static bool msm_dp_dsc_sink_supported(const struct msm_dp_panel *panel, u8 bpc)
+{
+	const u8 *dpcd = panel->dsc_dpcd;
+
+	return drm_dp_sink_supports_dsc(dpcd) &&
+	       drm_dp_sink_supports_fec(panel->fec_capability) &&
+	       drm_dp_dsc_sink_supports_format(dpcd, DP_DSC_RGB) &&
+	       (bpc == 8 || bpc == 10) &&
+	       msm_dp_dsc_bpc_supported(dpcd, bpc);
+}
+
+static int msm_dp_dsc_pick_slices(const u8 *dpcd,
+				  const struct msm_dp_dsc_caps *caps,
+				  struct msm_dp_display_mode *mode)
+{
+	static const u8 counts[] = { 1, 2, 4 };
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+	u32 mask = drm_dp_dsc_sink_slice_count_mask(dpcd, false);
+	u32 max_width = drm_dp_dsc_sink_max_slice_width(dpcd);
+	unsigned int count, encoders, slice_width, slice_clock;
+	int throughput, i;
+
+	throughput = drm_dp_dsc_sink_max_slice_throughput(dpcd, drm_mode->clock, true);
+	if (!max_width || throughput <= 0 || !caps->max_input_width)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(counts); i++) {
+		count = counts[i];
+		if (!(mask & drm_dp_dsc_slice_count_to_mask(count)) ||
+		    drm_mode->hdisplay % count)
+			continue;
+
+		slice_width = drm_mode->hdisplay / count;
+		slice_clock = DIV_ROUND_UP(drm_mode->clock, count);
+		if (slice_width > max_width || slice_clock > throughput)
+			continue;
+
+		/*
+		 * Hardware can feed at most two soft slices per hard encoder.
+		 * A wide mode can also need more encoders to stay within the
+		 * per-encoder input-width limit.
+		 */
+		encoders = max_t(unsigned int, DIV_ROUND_UP(count, 2),
+				 DIV_ROUND_UP(drm_mode->hdisplay,
+					      caps->max_input_width));
+		if (encoders > min_t(unsigned int, caps->num_encoders, 2) ||
+		    count % encoders || drm_mode->hdisplay % encoders)
+			continue;
+
+		mode->dsc.slice_count = count;
+		mode->dsc.slice_width = slice_width;
+		mode->dsc_num_encoders = encoders;
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static u16 msm_dp_dsc_slice_height(u16 height)
+{
+	u16 slice_height;
+
+	/* Prefer the DSC 1.2 recommendation, then an even divisor of the frame. */
+	if (!(height % 108))
+		return 108;
+	for (slice_height = min_t(u16, height, 16) & ~1; slice_height >= 2;
+	     slice_height -= 2)
+		if (!(height % slice_height))
+			return slice_height;
+
+	return 0;
+}
+
+static void msm_dp_dsc_dto(struct msm_dp_display_mode *mode)
+{
+	u32 bpp = mode->dsc.bits_per_pixel >> 4;
+	u32 divisor = gcd(bpp, 24);
+	u32 source_clocks = mode->drm_mode.hdisplay / 2;
+	u32 produced_acks, missing_acks, tail_clocks, residual_clocks;
+
+	mode->dsc_bytes_per_line = mode->dsc.slice_chunk_size * mode->dsc.slice_count;
+	mode->dsc_pclk_per_line = DIV_ROUND_UP(mode->dsc_bytes_per_line, 6);
+	mode->dsc_dto_n = bpp / divisor;
+	mode->dsc_dto_d = 24 / divisor;
+
+	/*
+	 * Restart the DTO at a complete group boundary. Credit the residual
+	 * source clocks only after simulating the remaining acknowledgements.
+	 */
+	produced_acks = (source_clocks / mode->dsc_dto_d) * mode->dsc_dto_n;
+	if (produced_acks >= mode->dsc_pclk_per_line)
+		return;
+
+	missing_acks = mode->dsc_pclk_per_line - produced_acks;
+	tail_clocks = ((missing_acks - 1) * mode->dsc_dto_d / mode->dsc_dto_n) + 1;
+	residual_clocks = source_clocks % mode->dsc_dto_d;
+	if (tail_clocks > residual_clocks)
+		mode->dsc_extra_pclk = tail_clocks - residual_clocks;
+}
+
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp)
+{
+	struct drm_dsc_config *dsc = &mode->dsc;
+	const u8 *dpcd = panel->dsc_dpcd;
+	u8 bpc = mode->bpp / 3;
+	u8 rev = dpcd[DP_DSC_REV - DP_DSC_SUPPORT];
+	int ret;
+
+	mode->dsc_enabled = false;
+	mode->dsc_extra_pclk = 0;
+	memset(dsc, 0, sizeof(*dsc));
+
+	if (!msm_dp_dsc_source_supported(caps, panel, mode))
+		return -EOPNOTSUPP;
+	if (!msm_dp_dsc_sink_supported(panel, bpc))
+		return -EOPNOTSUPP;
+
+	dsc->dsc_version_major = (rev & DP_DSC_MAJOR_MASK) >> DP_DSC_MAJOR_SHIFT;
+	dsc->dsc_version_minor = min_t(u8, (rev & DP_DSC_MINOR_MASK) >> DP_DSC_MINOR_SHIFT, 2);
+	if (dsc->dsc_version_major != 1 || !dsc->dsc_version_minor)
+		return -EOPNOTSUPP;
+
+	dsc->bits_per_component = bpc;
+	dsc->pic_width = mode->drm_mode.hdisplay;
+	dsc->pic_height = mode->drm_mode.vdisplay;
+	dsc->slice_height = msm_dp_dsc_slice_height(dsc->pic_height);
+	dsc->line_buf_depth = min_t(u8, drm_dp_dsc_sink_line_buf_depth(dpcd), bpc + 1);
+	if (!dsc->slice_height || !dsc->line_buf_depth)
+		return -EINVAL;
+
+	ret = msm_dp_dsc_pick_slices(dpcd, caps, mode);
+	if (ret)
+		return ret;
+
+	dsc->block_pred_enable = dpcd[DP_DSC_BLK_PREDICTION_SUPPORT - DP_DSC_SUPPORT] &
+		DP_DSC_BLK_PREDICTION_IS_SUPPORTED;
+	dsc->convert_rgb = true;
+	dsc->rc_model_size = DSC_RC_MODEL_SIZE_CONST;
+
+	if (max_bpp < MSM_DP_DSC_TGT_BPP)
+		return -ENOSPC;
+
+	dsc->bits_per_pixel = MSM_DP_DSC_TGT_BPP << 4;
+	drm_dsc_set_const_params(dsc);
+	drm_dsc_set_rc_buf_thresh(dsc);
+	ret = drm_dsc_setup_rc_params(dsc, dsc->dsc_version_minor >= 2 ?
+				    DRM_DSC_1_2_444 : DRM_DSC_1_1_PRE_SCR);
+	if (ret)
+		return ret;
+
+	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
+	ret = drm_dsc_compute_rc_parameters(dsc);
+	if (ret)
+		return ret;
+
+	if (!msm_dp_dsc_fits_link(mode, panel->link_info.rate, panel->link_info.num_lanes))
+		return -ENOSPC;
+
+	msm_dp_dsc_dto(mode);
+	mode->dsc_enabled = true;
+
+	return 0;
+}
+
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode)
+{
+	return msm_dp_dsc_prepare_bpp(panel, caps, mode, 15);
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.h b/drivers/gpu/drm/msm/dp/dp_dsc.h
new file mode 100644
index 000000000000..6e5defb4ab3f
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.h
@@ -0,0 +1,31 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DP_DSC_H_
+#define _DP_DSC_H_
+
+#include "dp_panel.h"
+
+/* The TU calculation reserves 2.4% of link symbols for FEC. */
+#define MSM_DP_FEC_PAYLOAD_NUM 976
+#define MSM_DP_FEC_PAYLOAD_DEN 1000
+
+/* DP 1.4a FEC payload fraction for MST payload and rate-governor budgets. */
+#define MSM_DP_MST_FEC_PAYLOAD_NUM 97582
+#define MSM_DP_MST_FEC_PAYLOAD_DEN 100000
+
+struct msm_dp_dsc_caps {
+	u8 num_encoders;
+	u16 max_input_width;
+};
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes);
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes);
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes);
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode);
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp);
+
+#endif /* _DP_DSC_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bc8f12f8fb09..883521229e76 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -321,6 +321,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 	if (drm_dp_enhanced_frame_cap(dpcd))
 		link_info->capabilities |= DP_LINK_CAP_ENHANCED_FRAMING;
 
+	msm_dp_panel->link_info = *link_info;
 	msm_dp_panel_read_psr_cap(panel);
 
 	return rc;
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 38b08a157565..f26e989ced3a 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -7,6 +7,7 @@
 #define _DP_PANEL_H_
 
 #include <drm/drm_modes.h>
+#include <drm/display/drm_dsc.h>
 #include <drm/msm_drm.h>
 
 #include "dp_aux.h"
@@ -20,6 +21,15 @@ struct msm_dp_display_mode {
 	u32 h_active_low;
 	u32 v_active_low;
 	bool out_fmt_is_yuv_420;
+	bool dsc_enabled;
+	struct drm_dsc_config dsc;
+	/* DP transport uses six compressed bytes per wide-bus pixel clock. */
+	u32 dsc_bytes_per_line;
+	u32 dsc_pclk_per_line;
+	u32 dsc_extra_pclk;
+	u8 dsc_dto_n;
+	u8 dsc_dto_d;
+	u8 dsc_num_encoders;
 };
 
 struct msm_dp_panel_psr {
@@ -50,6 +60,7 @@ struct msm_dp_panel {
 	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
+	struct msm_dp_link_info link_info;
 	struct msm_dp_display_mode msm_dp_mode;
 	struct msm_dp_panel_psr psr_cap;
 	bool video_test;

-- 
2.34.1

