Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313959;
	b=iuJu3jxX7oqawqRwKuTy9E2zrVGhGqk0VdLCsW+40lPkT+LOY1bUgZDg4BuCAYFDmsk/
	 T8qL+QsVFCwT7U9Dber/0/+npBDL7Hh70zpSzG7JwIvgAfI9NpKAK5aN+CjtL0+K1Xiqj
	 hiEaWNi3at4kU1O30YhZBa9oK/uZ+yFjvi/hxcRI+cjx6LDfzZxltpr6uhUMKY51yZUE6
	 Z3gBn2qG/ifTN/Aa7bW7lJIFvFC8DjN5difJnIeW2O+sfZ4dq7SPsdXkz+m6ojoJgOFHT
	 nk3FJTIJXJxQzcVi1PDFHDOVWxyXxtYAqR0rO8s6ITsgkKA8I6aF5rpqSlQQrYjtwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YJXi3IQrc20dW7iB+IqRtLC6VsKyLrZ4Bb5K/+RWDx0=;
	b=3+tV/WQ2sMOjCezsVw3h5kmG+CxBrhaHh+TRnnafMHRQ627Tp2Gi1Gus9mshq6UxSbxL
	 pSH6K7FbergEakln+iBBmbm1esUfHeLKGAGjLaANSuyZda5YqYpXMNio8RqE4SnDimVfv
	 W/pplltZwt0NURv1mwcFoACRpowWpZiBqddzOSpDmKD0wsJK+nFaq+BTvEdOMSVsje+gZ
	 ZhrlR4UrhvYOjgf+RLxhDysRuJQC8rJWCICAMgVvOD19945Uk3OKvgY1OgOaJy87hOtLc
	 GtcwfOr2jcwGdhbg0PFNqBw7YPVDMjMEnMoDW374IcjHdqRPTedik2LbtGU/wY4dljg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTmjJUF3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NELtfBFo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2293606A320
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2293606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTmjJUF3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NELtfBFo
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuBFx1926358
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YJXi3IQrc20dW7iB+IqRtLC6VsKyLrZ4Bb5K/+RWDx0=; b=UTmjJUF3femYM9zo
	ow0t1BxKM0ZwhPekrltTE7SuhxwK20E1i3Hnb0AIhWgAGiouaV4K7AjK/P4RM6Kf
	rBHo3pZD990J3bsAmIize8p+fWGYnPfkyXkkW0NQx3ZuY9Ywg2g5sq43lMVTczo1
	j13NKxg70ciAI99N1rF4oD2YsZtcm8a4AHKIyDmKyVHc+zSDdwN+2Cl1w103vNJD
	CpYmPXCAeNyAVjpkrrwuBvNH/78NoN0/zMmqlySunyXSR6qrEhSOSAyhqMg5h1t7
	9Ouc+aDRzQaq7TFqczNMKAh2lU4MLkHkprD8thb4hJu6fwJs+UXMZF8f0cr/+gJ7
	e1XT1w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0s783-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:17 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7779e3249so40060255ad.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313956; x=1798918756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJXi3IQrc20dW7iB+IqRtLC6VsKyLrZ4Bb5K/+RWDx0=;
        b=NELtfBFoeP8YN99CzeD9r0UDEUyIhagqiBS5oOrT6qwU2bER1a+xYxlWj/f09CiuAn
         Bj9+ksPO2ERE7TYl6/6Z/OWjkaI58xw++prY4KwUOsDHVC2inSPidVFK7m4QznA0MMqC
         GgR41VjsjPWKWvoCy7l4+N0dZPqn71a8+L+/qdLi0FkPBfa6kcmYPFmxKJSxm9hpVBFY
         qpXMtXlh7R/ANDRFA6Udk/D+K5hREq0/QQfVB4jFcLl8xTWBoi5hQCrlinEN/TvG+/3D
         zjkj/UBzAMPC7b8WDf6awwtOGlvQW88hVMaFFcWfu37ogHfip2mWOU4Z/XtsleEQJP2h
         l0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313956; x=1798918756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJXi3IQrc20dW7iB+IqRtLC6VsKyLrZ4Bb5K/+RWDx0=;
        b=J78x9wvUHK6wmqjGD8vEJZhfSAFAYyYFatcaEHC/DXhwBK3hiiaJe0+JxYtaTyhAQR
         /ovyRkv42CNJSkvCYWNGqWjYfQ9fepSKGlDFd3KylZ0jdLueejd4pyDH1XaR+dMsN+jp
         JK5hrLqjOUktlaIjHFqNeNdNTu80iHUo2QWmC/k/bluv/rwK/W8u/43mW7jdNoL50Ati
         7fZd/6ZQ1Do0kdy+ob8CoV7nXJNh1Wbto7XkHwsPg60SOFidxKuNzGTF05hkyQnk5F/M
         0Y91Ccbd7L0oN2nY6fc/ynovHbuUFsQRUet9b+yh0qIoFPyz6K/hUjoHC/CuFfpLSRen
         5PMQ==
X-Gm-Message-State: AB4q+uHlLZWCFIz9JVeXVLJPKGqnDvocYb7Synt0K+aYaE2WQtfynIMj
	SFSBZDdlO4e8Kw2/O7UQXh4FAPCxA0ahbEiwa6HP3PU3GQ6asWGhIvl7T71eamineD21EbTnXTj
	IA/9w2HA6ECnxCr5rNf6UMoZHvFPI7iv8wt2Zc5RtbInbVQ9/P6Fsrpa9eeKp4A/9dZs0
X-Gm-Gg: AZFdTZc74cKw+Jw36a+cgK0oGhr6+vx1paBeKpHJYCKXlA8FdIYW/tdJ7qSX8FfSjDp
	it3V9fc7oJ2JzmGaG5sU4xdQ81qLBP3QO/B3X6kqM9I1Z2pKDj2OuDklBfZuLaxKS+whzvDZvfK
	VEKpJ536fPXATRIv/5BlBL8/0rPMA2q/j5ua3mcmsTaBlPZ4WXHHsZ+aeHL7rL47L468evbGiQ2
	lZdRXT3YJxtLXOfzrVV2S1K2Ip2HE+mxtOkw80Wy+iptwEqB2Y0LF4Rys99ALxIoFGG+V0PHK/R
	iiLaU3P0uJwseys5Bq6/mLq0hG/mipGmeyevFPQTo4k1bACsRj142+aSH5F3DKx22qDqhBirmC7
	qeD8Hmxq0iliw5THQrF5elx97FtqWeq5VDCteKnq58tYHS6ZOuaEtcqRSfrVcQdUeRG31A/TZQo
	9jNsoEfGjexINVPEuGp5Y=
X-Received: by 2002:a17:903:2306:b0:2f3:c705:6b18 with SMTP id d9443c01a7336-2f7723dc383mr128340155ad.63.1798313956333;
        Sat, 26 Dec 2026 11:39:16 -0800 (PST)
X-Received: by 2002:a17:903:2306:b0:2f3:c705:6b18 with SMTP id d9443c01a7336-2f7723dc383mr128339995ad.63.1798313955808;
        Sat, 26 Dec 2026 11:39:15 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:15 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:52 +0530
Subject: [PATCH v7 4/5] mmc: sdhci-msm: Rectify DLL programming sequence
 for SDCC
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
Message-Id: <20261227-sdhci_dll_presets-v7-4-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=11790;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=GOkrp168fF0tk4VHuyfCUoDH9sOsVh8QTRbDMxyTL2k=;
 b=mCvsmPyU81x3eB0180Hs3l8a0fRUPPIpqhaj+olSm/A4B7TKgVXpMwO5eXLHmrkdhiB5Pfqec
 PgooEVgL2afBEeOjOlLTUEB06Gm6P+PUWnzjUlFXbr6oMKJ4vrO/Rjk
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b3017e5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=yECPhA8ybK6tUTfFxL8A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXy2MQfrEuXDDl
 bG9tUzPb36rh58wWGsg9WkD0fkHZrIv4mMhxNUPcBslDyTqyKMGePmVjtI0xudq9L16vcmtB4f5
 1yPWFH0395Jpj8OKcjknZkbjDieCYfPTz+9SvlCpBHF1qLoKeiJd1GY1MyiFFENyMoPF270ubLi
 ErYDMBSlrv5dz7u0K1OgXR/R57ZyNMH7L6AD8lRfXBBXXlUfVo1hQABJlPg5i0S2nZWsgqTrTME
 isXw07r4TXe9XGqnTAU+zR+KQIxjECWSCW330JelWnVMeC9QkLQXrm5XsGuye2T9cVF1zDI5h5G
 5W7fRGEYhIV41+sp9raQJKcbLOYKKpveYIGVWOny19kRD6ay66fjKjo/7Z92Dlxd1bbqqYBNEQX
 z/GrHPRKIBbqDvNLs9yPdWuZ9ObjL1QaUzBt0ZdDkwMqCTIVbkNU9qKq5QsuJx5rufDO3xaFARc
 fv3UxOEM7FVV//hMVwQ==
X-Proofpoint-GUID: SJTBASzxU4TapR2_7i7yiYCz0pPHbB3A
X-Proofpoint-ORIG-GUID: SJTBASzxU4TapR2_7i7yiYCz0pPHbB3A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX2UP7SRWk3vKw
 +8RkhPeO7M7WMdM7FRAM/hDEVbu88VYYZhb+LRy0EvV71imLyQHplQ3moUFQ8d5aAauCwdQ1VYX
 SAtFgWrOrlAaaaqJ+cyD+b1V5GiUaew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Sachin Gupta <quic_sachgupt@quicinc.com>

SDHC instances with the newer (artanis) DLL need a different DLL
programming sequence than the one implemented in msm_init_cm_dll(). In
addition to DLL_CONFIG and DDR_CONFIG, the DLL_CONFIG_3 and
DLL_USER_CTRL registers have to be programmed, and all of them need
board and instance specific values that differ between HS400 and HS200
modes. With the existing sequence, data sampling on such instances is
not optimal and CRC errors are seen during data transfers in HS400 and
HS200 modes:

  mmc0: cqhci: error IRQ status: 0x00000000 cmd error -84 data error 0

This is not specific to a single SoC. The artanis DLL is used by the
SDC2 (SD card) instance on SM8650 and SM8750, and by the SDC1 instance
on other SoCs where it is supported, and all future targets with the
artanis DLL have to use this sequence. QDU1000 is the first target that
is enabled with it.

Add the DLL programming sequence from the latest hardware programming
guide and use it, with the per-mode presets parsed from the
qcom,dll-presets property, on hosts that have the artanis DLL. The
reference clock for the DLL_CONFIG_2 MCLK frequency is taken from the XO
clock, as done in msm_init_cm_dll(). Hosts without the property keep
using msm_init_cm_dll(), so existing targets are not affected.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 213 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 205 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 3e7bca263516..fa90dd3d5c99 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -28,6 +28,7 @@
 #define CORE_VERSION_MAJOR_SHIFT	28
 #define CORE_VERSION_MAJOR_MASK		(0xf << CORE_VERSION_MAJOR_SHIFT)
 #define CORE_VERSION_MINOR_MASK		0xff
+#define SDHCI_MSM_MIN_V_7FF		0x6e
 
 #define CORE_MCI_GENERICS		0x70
 #define SWITCHABLE_SIGNALING_VOLTAGE	BIT(29)
@@ -119,7 +120,7 @@
 #define CORE_PWRSAVE_DLL	BIT(3)
 
 #define DDR_CONFIG_POR_VAL	0x80040873
-
+#define DLL_CONFIG_3_POR_VAL	0x10
 
 #define INVALID_TUNING_PHASE	-1
 #define SDHCI_MSM_MIN_CLOCK	400000
@@ -327,6 +328,11 @@ struct sdhci_msm_host {
 	bool artanis_dll;
 };
 
+enum mode {
+	HS400_DLL_PRESET, // equivalent to SDR104 mode for DLL.
+	HS200_DLL_PRESET, // equivalent to SDR50 mode for DLL.
+};
+
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -813,6 +819,176 @@ static int msm_init_cm_dll(struct sdhci_host *host)
 	return 0;
 }
 
+/* Initialize the DLL (Programmable Delay Line) */
+static int sdhci_msm_dll_init(struct sdhci_host *host, enum mode index)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+	const struct sdhci_msm_offset *msm_offset = msm_host->offset;
+	struct mmc_host *mmc = host->mmc;
+	u32 ddr_cfg_offset, core_vendor_spec, config;
+	void __iomem *ioaddr = host->ioaddr;
+	unsigned long flags, dll_clock, xo_clk = 0;
+	int rc = 0;
+	u32 dll_lock;
+
+	if (msm_host->use_14lpp_dll_reset && !IS_ERR_OR_NULL(msm_host->xo_clk))
+		xo_clk = clk_get_rate(msm_host->xo_clk);
+
+	dll_clock = host->mmc->actual_clock;
+	spin_lock_irqsave(&host->lock, flags);
+
+	core_vendor_spec = readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
+
+	/*
+	 * Always disable PWRSAVE during the DLL power
+	 * up regardless of its current setting.
+	 */
+	core_vendor_spec &= ~CORE_CLK_PWRSAVE;
+	writel_relaxed(core_vendor_spec, ioaddr + msm_offset->core_vendor_spec);
+
+	if (msm_host->use_14lpp_dll_reset) {
+		/* Disable CK_OUT */
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+		config &= ~CORE_CK_OUT_EN;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+		/* Disable the DLL clock */
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config |= CORE_DLL_CLOCK_DISABLE;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+	}
+
+	/*
+	 * Write 1 to DLL_RST bit of DLL_CONFIG register
+	 * and Write 1 to DLL_PDN bit of DLL_CONFIG register.
+	 */
+	config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+	config |= (CORE_DLL_RST | CORE_DLL_PDN);
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Configure DLL_CONFIG_3 and USER_CTRL
+	 * (Only applicable for 7FF projects).
+	 */
+	if (msm_host->core_minor >= SDHCI_MSM_MIN_V_7FF) {
+		writel_relaxed(msm_host->dll[index].dll_config_3,
+			       ioaddr + msm_offset->core_dll_config_3);
+		writel_relaxed(msm_host->dll[index].dll_usr_ctl,
+			       ioaddr + msm_offset->core_dll_usr_ctl);
+	}
+
+	/*
+	 * Set DDR_CONFIG since step 7 is setting TEST_CTRL that can be skipped.
+	 */
+	ddr_cfg_offset = msm_host->updated_ddr_cfg ? msm_offset->core_ddr_config
+					: msm_offset->core_ddr_config_old;
+
+	config = msm_host->dll[index].ddr_config;
+	writel_relaxed(config, ioaddr + ddr_cfg_offset);
+
+	/* Set DLL_CONFIG_2 */
+	if (msm_host->use_14lpp_dll_reset && !IS_ERR_OR_NULL(msm_host->xo_clk)) {
+		u32 mclk_freq;
+		int cycle_cnt;
+
+		cycle_cnt = readl_relaxed(ioaddr +
+				msm_offset->core_dll_config_2)
+				& CORE_FLL_CYCLE_CNT ? 8 : 4;
+
+		mclk_freq = DIV_ROUND_CLOSEST_ULL(dll_clock * cycle_cnt, xo_clk);
+
+		if (dll_clock < 100000000) {
+			dev_err(mmc_dev(mmc), "Non standard clk freq =%lu\n",
+				dll_clock);
+			rc = -EINVAL;
+			goto out;
+		}
+
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config = (config & ~GENMASK(17, 10)) |
+				FIELD_PREP(GENMASK(17, 10), mclk_freq);
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+
+		/* wait for 5us before enabling DLL clock */
+		udelay(5);
+	}
+
+	config = msm_host->dll[index].dll_config;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Wait for 52us */
+	spin_unlock_irqrestore(&host->lock, flags);
+	usleep_range(60, 70);
+	spin_lock_irqsave(&host->lock, flags);
+
+	/*
+	 * Write 0 to DLL_RST bit of DLL_CONFIG register
+	 * and Write 0 to DLL_PDN bit of DLL_CONFIG register.
+	 */
+	config &= ~CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	config &= ~CORE_DLL_PDN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+	/* Write 1 to DLL_RST bit of DLL_CONFIG register */
+	config |= CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Write 0 to DLL_RST bit of DLL_CONFIG register */
+	config &= ~CORE_DLL_RST;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/* Set CORE_DLL_CLOCK_DISABLE to 0 */
+	if (msm_host->use_14lpp_dll_reset) {
+		config = readl_relaxed(ioaddr + msm_offset->core_dll_config_2);
+		config &= ~CORE_DLL_CLOCK_DISABLE;
+		writel_relaxed(config, ioaddr + msm_offset->core_dll_config_2);
+	}
+
+	/* Set DLL_EN bit to 1. */
+	config = readl_relaxed(ioaddr + msm_offset->core_dll_config);
+	config |= CORE_DLL_EN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Wait for 8000 input clock. Here we calculate the
+	 * delay from fixed clock freq 192MHz, which turns out 42us.
+	 */
+	spin_unlock_irqrestore(&host->lock, flags);
+	usleep_range(50, 60);
+	spin_lock_irqsave(&host->lock, flags);
+
+	/* Set CK_OUT_EN bit to 1. */
+	config |= CORE_CK_OUT_EN;
+	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
+
+	/*
+	 * Wait until DLL_LOCK bit of DLL_STATUS register
+	 * becomes '1'.
+	 */
+	rc = readl_relaxed_poll_timeout(ioaddr +
+					msm_offset->core_dll_status,
+					dll_lock,
+					dll_lock & CORE_DLL_LOCK,
+					10,
+					100);
+	if (rc == -ETIMEDOUT)
+		dev_err(mmc_dev(mmc), "Unable to get DLL_LOCK, dll_status: 0x%08x\n",
+			dll_lock);
+
+out:
+	if (core_vendor_spec & CORE_CLK_PWRSAVE) {
+		/* Reenable PWRSAVE as needed */
+		config = readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
+		config |= CORE_CLK_PWRSAVE;
+		writel_relaxed(config, ioaddr + msm_offset->core_vendor_spec);
+	}
+
+	spin_unlock_irqrestore(&host->lock, flags);
+	return rc;
+}
+
 static void msm_hc_select_default(struct sdhci_host *host)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -935,6 +1111,21 @@ static void sdhci_msm_hc_select_mode(struct sdhci_host *host)
 		msm_hc_select_default(host);
 }
 
+static int sdhci_msm_initialize_dll(struct sdhci_host *host)
+{
+	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
+	struct sdhci_msm_host *msm_host = sdhci_pltfm_priv(pltfm_host);
+
+	if (!msm_host->artanis_dll)
+		return msm_init_cm_dll(host);
+
+	if (host->mmc->ios.timing == MMC_TIMING_UHS_SDR104 ||
+	    host->mmc->ios.timing == MMC_TIMING_MMC_HS400)
+		return sdhci_msm_dll_init(host, HS400_DLL_PRESET);
+
+	return sdhci_msm_dll_init(host, HS200_DLL_PRESET);
+}
+
 static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 {
 	struct sdhci_pltfm_host *pltfm_host = sdhci_priv(host);
@@ -950,7 +1141,7 @@ static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 	 * Retuning in HS400 (DDR mode) will fail, just reset the
 	 * tuning block and restore the saved tuning phase.
 	 */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
 	if (ret)
 		goto out;
 
@@ -1038,7 +1229,7 @@ static int sdhci_msm_cdclp533_calibration(struct sdhci_host *host)
 	return ret;
 }
 
-static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host)
+static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host, enum mode index)
 {
 	struct mmc_host *mmc = host->mmc;
 	u32 dll_status, config, ddr_cfg_offset;
@@ -1061,7 +1252,11 @@ static int sdhci_msm_cm_dll_sdc4_calibration(struct sdhci_host *host)
 		ddr_cfg_offset = msm_offset->core_ddr_config;
 	else
 		ddr_cfg_offset = msm_offset->core_ddr_config_old;
-	writel_relaxed(msm_host->ddr_config, host->ioaddr + ddr_cfg_offset);
+
+	if (msm_host->artanis_dll)
+		writel_relaxed(msm_host->dll[index].ddr_config, host->ioaddr + ddr_cfg_offset);
+	else
+		writel_relaxed(msm_host->ddr_config, host->ioaddr + ddr_cfg_offset);
 
 	if (mmc->ios.enhanced_strobe) {
 		config = readl_relaxed(host->ioaddr +
@@ -1130,7 +1325,8 @@ static int sdhci_msm_hs400_dll_calibration(struct sdhci_host *host)
 	 * Retuning in HS400 (DDR mode) will fail, just reset the
 	 * tuning block and restore the saved tuning phase.
 	 */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
+
 	if (ret)
 		goto out;
 
@@ -1150,7 +1346,7 @@ static int sdhci_msm_hs400_dll_calibration(struct sdhci_host *host)
 	if (msm_host->use_cdclp533)
 		ret = sdhci_msm_cdclp533_calibration(host);
 	else
-		ret = sdhci_msm_cm_dll_sdc4_calibration(host);
+		ret = sdhci_msm_cm_dll_sdc4_calibration(host, HS400_DLL_PRESET);
 out:
 	pr_debug("%s: %s: Exit, ret %d\n", mmc_hostname(host->mmc),
 		 __func__, ret);
@@ -1193,7 +1389,8 @@ static int sdhci_msm_restore_sdr_dll_config(struct sdhci_host *host)
 		return 0;
 
 	/* Reset the tuning block */
-	ret = msm_init_cm_dll(host);
+	ret = sdhci_msm_initialize_dll(host);
+
 	if (ret)
 		return ret;
 
@@ -1272,7 +1469,7 @@ static int sdhci_msm_execute_tuning(struct mmc_host *mmc, u32 opcode)
 
 retry:
 	/* First of all reset the tuning block */
-	rc = msm_init_cm_dll(host);
+	rc = sdhci_msm_initialize_dll(host);
 	if (rc)
 		return rc;
 

-- 
2.34.1

