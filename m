Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313953;
	b=N6vIdYQTFBYbYTfbREA/KhiQNpjS+OKR/0GNllACsiPSrh/dF+8PdhxH5JUDQdHAuSXP
	 YsMcH0dJdLMnO8N6FYtCcv4wHu+WkhXBf0o8xj26B8ICmdRzV0YRGeD2pqzFJByLEZpVL
	 CoChfGeCEI6pDPpUfpHqh7aHKPwPf4H9OsjJjt5QJjNtd4S0jmuCOQSD+nBi2jCzSa3IY
	 sM1ih7qEPxXVuWete27XVBuaYLiDkI1+e3HhcTkRaVhnTuXCnrseuRmtlM83Hh6NmpDsN
	 hpImtna3yKcaz9qC6CbNwR/q3HTLCrRq6g00HOVcYl89uhJnjJgTc2xSGDOU2SczpOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
	b=r0hFGstZLsQoKoPp3sA2OKeHtewDlNjE+6BSR6Srf8/n2JRfRVLJdBd7KqbVBwvWke4Z
	 FaNty9zNODike7ViQdln5XKlRPE9WZU3PSBxdvMdUUK4z3fBS6P5K9Q5+EIQDcRlq/EIg
	 QXwFCARPHfiYZV/qSxNy1HMpG0hx35x9tGTM0efc/0PTnaOwz4A4Bz3JpCbz9iEASc2lH
	 sFAOHHP5kStQb5hdgnmm53MI0cvZVIKelkZMWLDTc1PhqItOh/nS2Ig2QKYToW5QzjoDE
	 7M5YcFH0bt+WaebA47E4iEpmZ+++cjwUzio6EKuYYS+lcfaE1g4P1P+zQmY1yrpCuDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7N0Y9Jf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qsz8d07V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB4606A322
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DB4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7N0Y9Jf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qsz8d07V
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuXID663918
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=; b=c7N0Y9JfUk7TxE5S
	WmLj/KZHCJ0mMK6/puvlD4+GDN+U0qMwvdDzkrhhe/0DCTuRA9GExZkon6Ztozu6
	ZHWshZY7DhcyW7+4oZkAxJzLCZuQxhgigOMAByfIY0i2xM1QFzjTqKXFZj+58t2I
	0vOLd7wshVJijV+J4uS+9ywpaWzrfodnLhWRMta+IdZdhPGc/auo4mOZNE0wSbGr
	eiqCRY+JEHaGLDQ9HGEFTBEYZf05byWMCcFSc5KTks98LeGt9VD4hpBzroAaw8iN
	xJNe8NqNOcB3gyzoGNKKXkOfQfPuGiuzcBVMP7MXK2PcUFWWWYKo9odWGQUjVJow
	r9/w7g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfh690-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:12 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f77ed2aefcso42608945ad.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313952; x=1798918752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=Qsz8d07VvI0FIz0ZpUrp/UV8G0DWpCMf/TAHBnm9EIOKDhBH3UhqTBR76WqVfn9uUn
         DrLGBVBFT3aJT7pT7AERB+kXh/qGq18paBIAUHmFC7A9UxXI7qm4AjJ5A0yPpZnPPP75
         W90b28vYHJmavmJjXNyLBSGMnr3bnoWs3EuyQ6njaIcxW1FDZy8l7bDrwfgrN30isk+9
         uDbm4m5jL5At0hePrOd0lupqsjhnfuv3p3qusi4oHFeFn3//ZQ2rV/ilyHnAbFLq7i8/
         keSECAbuOCcnrWOhzCgM+dZGtj38o2wRPjfWoyPTmChNMAMtne8k8OItTRnoSdEYyUgC
         9gyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313952; x=1798918752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=ZI9kOEx/BJDvCMyYRmvjPtPmwvTWnk551D2iPiW2FGaRaIpoGgJ/tqAKSlKROjjSil
         NPE+HCzn0uEl/ZB4GJ4V50cUb9ROZbYCccyP8nLzgTgF6mvdlJb/qgGWoQE5g/8oOOw8
         keGJa+G+EAsdPpPpJYOVW28JAaVf0oFX1eALfQZUrC0vS25T9wTi3g5A0HtIPgatK50A
         H9lu9ehbRgFrvNwszJgMI11f4lSBFd8TQwSjmiMU0txdzg2x51xmi2pM8uFxOrV2oCvu
         jeze8Fi+wyfeGYZfbhwdeHLK8nYCLDKVQXWCwy8qwY1TeJwjjQE6UfMwWl1SDVe05VIz
         bLOw==
X-Gm-Message-State: AB4q+uEVlEhXCBpIWuMVVI7Wbgjucd6GGnPTgxoBNXjRQNo0gcJ76rgR
	A12YLC7SbxXQNOXBVgchyyz6CwiSBW57Ft9rFhqK7xNCghuqt8byqrtdNeZYEIec1OjWq2QFSrD
	z090uh925+PoWKPc+v3MrOMoFWsaGHUQSGXNLUPeFkaZxV21yIn4ZC/twlem+o+htY/qZ
X-Gm-Gg: AZFdTZfsfGWC1qOB47Y0JHWdUwontkP5wPSH+84g/x42PqNddAIaKIPmRB01Y2U8GOV
	dDF/TX/gu25eseOIt1UzQDeXtr0Rg2WrzFwWRAmS3kiJ9hhKznrzmBC6hcLJqELExKlehCPBpKX
	Wl8BTRJT8YUmE7NifGn2hndCQ+ODAscNEk4uE1Ug+7PbB/OLCpYDyr+FDYK84QVyhQPrONTKhlO
	5DAsk0UeCebKSbNVBIoDZfomuXyDrpMR3PT+5j1E1yYvi13P0ssws9nfKQyEYbeuqDNHbneZbVu
	ZBENeJPzpAlG7c2rjvQc041QxFT6XbX1DPexRz/qdLDZOucryvun2uaVOFeGOPZdmj3C2A5mgYc
	igxFT1ZHVausRFK6IsJXqfDBKUkwCqwyfOrKwPbQvrr/dKyHmk7R+lb7X6pNNdqblynUuzzXkeO
	PLt4GL/KSTu05dAvTyN44=
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr155970485ad.58.1798313951426;
        Sat, 26 Dec 2026 11:39:11 -0800 (PST)
X-Received: by 2002:a17:903:3783:b0:2f7:77fc:1794 with SMTP id d9443c01a7336-2f777fc1796mr155970195ad.58.1798313950638;
        Sat, 26 Dec 2026 11:39:10 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:10 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:51 +0530
Subject: [PATCH v7 3/5] mmc: sdhci-msm: Add Device tree parsing logic for
 DLL settings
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
Message-Id: <20261227-sdhci_dll_presets-v7-3-d1dce62f3ddd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=3576;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=iWWFEnBE771QaHlnMVAhfZw1Ov9k5CfG8jTYG+0kEjc=;
 b=R7hZP9POptvkGXiuLZghsQUbivO7dOnPc9/xKUjujiW68wYtVpJR2iQxsIShu8JR63r6V3jOb
 gdP4qjdbyR/C7qlJZApIQ9ENsbm5baIJk5JSDi2mOAp4e4Ovq1UWkkZ
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX4QDgIOZ4LF87
 RUB3vtOtHebknpuXHPeTNmRYl/CsS2jvCXbkZtpZ9Md19nXVljdLfj8MHmtYsNxxuYnTD7DFWrt
 /zskGPF2uC2rt19zj+O8mJmN8ovjp96fgEfI3mlEixtlbO62aSqc0PtTUOr2px1SUD4wpePxUKs
 Qjt45T2Qa9cNAX+edpGYBh+xcIwsbMytY6IKYAkiDfjQKDWBrqc5bFKM6I6/EeIHULXyl09a6xJ
 WN7aob4GZz+w1WLhgfLjfpV+9QZX2ftmDhBjnET3qddQjMElqqcj5SaX6c7IiLCtp7eSqBCMk5f
 oNNbPf37mj3zcuoYHO8sUanBnxzl2U1rldPPhaDuuDHx/xc+sLiT2Qpa3cPp8evUcvUk4PsgM+J
 XfWN9ORrKrCHGvmpAZ7ZBJFgQ+I8o0lb6Rhqbk6dBum+vbyfvBgT94lCHqOxI+YI1yyt6TEB6h5
 /0y7LjpjSRFtFMg37Vg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b3017e0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=at_1g-YjuaRH0cmTjh4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: ctVVRG1K-5P-GGl68twIe4KzbTs1xmPq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX9hcxFy8k7qWG
 bWfybM4fFVzT0UnZRByOxK9aPumsAuWce3SvuG+Gq+ET/B2qCADJq32XWt0SWfpoIA+YDJ/r3d/
 hNEVEmkf6I2RfclAdK0UbiTeC78BEew=
X-Proofpoint-ORIG-GUID: ctVVRG1K-5P-GGl68twIe4KzbTs1xmPq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Sachin Gupta <quic_sachgupt@quicinc.com>

SDHC instances with the newer (artanis) DLL need five DLL related
registers, DLL_CONFIG, DLL_CONFIG_2, DLL_CONFIG_3, DLL_USER_CTRL and
DDR_CONFIG, to be programmed with board and instance specific values,
separately for HS400 and HS200 modes. Programming only the single
qcom,dll-config and qcom,ddr-config values results in non-optimal data
sampling on such instances, and CRC errors are seen in HS200 and HS400
modes.

There is no hardware register that identifies the DLL type, so the
presence of the qcom,dll-presets property is used to determine it.

Parse qcom,dll-presets during probe into per-mode DLL settings and mark
the host as having the artanis DLL when all ten values are present. Fail
the probe if the property is present but malformed. The parsed values are
used to program the DLL in a follow-up patch. Hosts without the property
keep using the existing qcom,dll-config and qcom,ddr-config values, so
older targets are not affected.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 364786d95661..3e7bca263516 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -277,6 +277,15 @@ struct sdhci_msm_variant_info {
 	const struct sdhci_msm_offset *offset;
 };
 
+/* DLL registers which needs be programmed with dll-presets. */
+struct sdhci_msm_dll {
+	u32 dll_config;
+	u32 dll_config_2;
+	u32 dll_config_3;
+	u32 dll_usr_ctl;
+	u32 ddr_config;
+};
+
 struct sdhci_msm_host {
 	struct platform_device *pdev;
 	void __iomem *core_mem;	/* MSM SDCC mapped address */
@@ -285,6 +294,7 @@ struct sdhci_msm_host {
 	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
 	/* core, iface, cal and sleep clocks */
 	struct clk_bulk_data bulk_clks[4];
+	struct sdhci_msm_dll dll[2];
 #ifdef CONFIG_MMC_CRYPTO
 	struct qcom_ice *ice;
 #endif
@@ -314,6 +324,7 @@ struct sdhci_msm_host {
 	u32 ddr_config;
 	bool vqmmc_enabled;
 	bool non_cqe_ice_init_done;
+	bool artanis_dll;
 };
 
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
@@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev, struct sdhci_host *host)
 	return ret;
 }
 
+#define DLL_SIZE 10
+static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_msm_host *msm_host)
+{
+	u32 *dll_table = &msm_host->dll[0].dll_config;
+	int ret;
+
+	msm_host->artanis_dll = false;
+
+	ret = of_property_read_variable_u32_array(dev->of_node,
+						  "qcom,dll-presets",
+						  dll_table, DLL_SIZE, DLL_SIZE);
+	if (ret == DLL_SIZE)
+		msm_host->artanis_dll = true;
+
+	return ret;
+}
+
 static int sdhci_msm_probe(struct platform_device *pdev)
 {
 	struct sdhci_host *host;
@@ -2700,6 +2728,13 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 
 	msm_host->saved_tuning_phase = INVALID_TUNING_PHASE;
 
+	/* Parse optional DLL presets from DT */
+	ret = sdhci_msm_dt_parse_dll_info(&pdev->dev, msm_host);
+	if (ret == -ENODATA || ret == -EOVERFLOW) {
+		dev_err(&pdev->dev, "Bad DLL in dt (%d)\n", ret);
+		return ret;
+	}
+
 	ret = sdhci_msm_gcc_reset(&pdev->dev, host);
 	if (ret)
 		return ret;

-- 
2.34.1

