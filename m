Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533432;
	b=kOvZUJjOiwHjSmFK047ZIh2vjdNGCTtDwJK+SmwiwKhFgnMMn74Fl+iHVqUw/vdkWrUN
	 bukwV9qaK4yG0mn4Ddfv86oeBXJ1a1J/3O60hia0q+KK9oiiMyYA8PNqL6uo+2mlLONon
	 5P8ngMdsH4L+w3/kBxdlXxTpUStPEB4QbPPyESVgilmRaKtkewkyNy4ecPuE/0DBket5A
	 TAl8DN93DBnc0DWHLAUR2QXhcRW3yx66zX5T7iXMXoMY+RDiBNObEJ+1STolNBdVGtugy
	 N3p2cFreiP2pGt73agUwzobiXU5EpKr9UMLXyzerb1MXCZ5G4fL+NVIMw1jULlCQTDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
	b=x2N1uTzxZqouktMbIfLt/pgkc1KbywH8JC2VCOJsjS8qjYxD3eu9wvYSPZsD3Xa46pAG
	 3GwJKH2n3sVAnGWvFsAfMzAdfaY42FsK+Mjj3rYuIVVz4MNoyRKmC03FPzyRm1cuLlIZC
	 ScLyKEY4tihw2Z/vUoE1YMl6vNzshuT48HZFlQyvChnn064+m2vpCDSLXciIaizhYNcyN
	 8NFmwDSreI9flN4IB18KSqgCCCnNxJpH1/XWHp6TLdQDlS2cQ/OYwGGnCzE5wfEERyuRp
	 FdOvmsKJ08K55XpO95rPzElReLOJJa9nmFGA3fQ27T+RKFJJsCtNQLDyJZBLz1jKA4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A80606C9B2
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A80606C9B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AIKVM+mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nuy3WLjT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8VcR3155472
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=s8WBHW5rLAE
	AkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=; b=AIKVM+mcIGxDI7f3DnLn4ifGVd6
	iuZEFM0uQ1ZguuBqxzJUwZKfAPRH/rIAporDe410qAhCQCzgTMbc/lhuAChyR5xV
	HrLhznXJ0fB/+8PH7jJ7Et8d7IuuYKg3anRqNRxwFWF/MRo9Ak3woF7jVefqJkDT
	YoEWZBdaJCxuILRsS/yyc0WM6b/5dovpEVeUpjzHFE5TsxuyuCy98gHFChimrpZL
	QiA5syqN8XUFjRAKSYOcBzHJcDiiNu12IpVOzE1OSOvftTNziNT4Vyb3Jx+taatD
	WES2HPmZ4CqU5lQDSGWd6Ba9OfgySFxwGTcfEsCPAL0CY1wFn1EIAU+g+qA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cm82u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:30 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0a5868265so10713695ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533430; x=1798138230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=Nuy3WLjTknYspxMPiUaMPXiQ+DVZv/aIYreG7GZN/DJVWApcEyUzaoN2aWWCYp3zfV
         X7TDfDJf60Nhu5rj5nMgfoany+ILoHJgcp2xAL7UN7IvD6by86kiiGQnJMxqaV2jZH+X
         1ak9S3XE5FQhE/GArl0UXRB8HpV7X2rJBYGoOfIq8AGp1eHcrUXwCqCq10FUZbObBDui
         BwMwuQj990XeD2THjC7G5luLfWPoRIsay12pU23CwS6fNOQxK4Qbuhz818QpekTibHri
         oXxsbiYkgR6OFuBtzxohgrEGMbMoTX5vNCeJw9sHpfvJbFuH0lFA9wtLF1IkacE9/EUf
         BInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533430; x=1798138230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s8WBHW5rLAEAkP75QHu1TYlHXFYQcpI6YzugMa6XXRg=;
        b=I7iscErCNVWTKwxsy6uIRWKUHFyj+uvMDbReZOopIhqe8rPymeDLMBtZbpGwiV/LwD
         xNLdNNjNAcLPUQ+fMgyy658pl3c2RU9Q0S/XRzQXpEKA0ieAREKGMQ88xvoldn452GL5
         kzVz5zf+rBbjSSlLO3CGZbBdtSHTDi2Hov55v+SDbFWfdlNhl3YPYhZ5Q/V/aEPQdUFX
         wFpr9pmAoFuZqKRpMLREGO5Vbynq6HSKVa7Ud2PbvuyGam4j4OhEUHrrZ8GRdwblnrcY
         SwsteSWqySZfrPfH4zS4JtTN2//uq/6Zike0k9hm8N1C17pdiAl6F2HoWflG0UZbGj3Z
         JyDA==
X-Forwarded-Encrypted: i=1; AL+hErHk4z6HOAM8eOuHya3WiDiEOX2GBxfqFFzHbN9B0OheXrnaQ/o1VZON1gUYazTqC0QDwIFTBGNOBIo/yLxo@vger.kernel.org
X-Gm-Message-State: AB4q+uH2phAV7YTxCXrEdrhwwIoZuKzepDQCkzEX54cymUuQR8W2j8tn
	0no4yg6wbalWowUaDZ3HHjarNXUzdsjO92/qm1c9xsLOKEMbHgzgSBHB+SCUoUzSbCyf8Op/soZ
	E6ISV8JjJrr69kP2kgDHDQm4fLWNJER3WgwZXKUKnd9ZYEk2KL204xs3fYfZNmV3DW+cB
X-Gm-Gg: AZFdTZdlb1tnIooxmqPApGg83fv/NAPn1Zpl15hZVKwuDSbpwTsTA/3DF3e6Xk5P9VT
	5rC6Babg6OAfTWU7M7ZugFr+gFrxwPIu8U8/B2tvvhpq3xXwWFeBodR27JeRq4BQy+GD7YpbpV1
	CzsALeRzsMChoUeECflxgfGZk/+BN9lf1Gys4N9om3rhHXvoMVUSGNdeqY2Ajzq9eSKVkv5ZzA4
	VxdLPZ6J2htMKbx5BcEGn5Yn1XUJJvoLZzFefZLMAuDffx8+RGT4AzgIDH7aBcuv0YBxs5c0sIF
	Wdi9uVALfm53sFXTl67lbBz9DP0oJ2v3VfVX1o3gBz2ypqKE8F9U9v60kK2KTX2vnQqGG1yImBZ
	25HcvlJrVBVbegAwJp0VH6mS44BODIcnG0/z4+AdVWivzvkF4gNh9w3KN1Q3YMXvDwNnBzdzL3c
	f7ln+bhAqf4hnF
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17072175ad.71.1797533430153;
        Thu, 17 Dec 2026 10:50:30 -0800 (PST)
X-Received: by 2002:a17:903:238d:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f548dc0a33mr17071975ad.71.1797533429672;
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:29 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 34/36] arm64: dts: qcom: glymur: Add AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:22 +0530
Message-ID: <20261217184700.2460913-35-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX2btx2pdUAbYj
 caCNkiCr20L7ZuNWCKU0CsrgAusLoJmXR+B8iCVEd22zH5VYQAeU6X82Seb8l4wtUGmN6e6RpXJ
 QHtgmgR4J/7L/jTuAhEXg8Pmsce2kaY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5Qdmzqs5NI5h
 nH1KalZoSsLNFdGB2F6pSQyhXSoBShMh2YSQeuSI2Y2YOwEoU+Ay3wLX8nOPu/WlZBd4weGTJZN
 ScqUQcr6W/t37y7lGKMw+DL6BBMPu4hw1K3tseBtYU4ZetyS9rtNCl58NnFMFcWlt+3exjbTYXp
 KBstlCEoxUEvqBr/gBPuulZ1xEEgk/U0aInY5MvhGf7whj6FmjjS/VCN7lP0DABlPKmNfhHk23W
 oEda/tJURmy4dni7M32SZeED1ZCtyys639ya04ttkwOWOpX0AnboACne/LpbkSDaxCdyBG1HetG
 gwHaxh6QaAi2aLd582jbJ6NdWOIZaHqTIJUTWi2CeTKqGPY24ynhXPY2w6COUgi5PiKzNk6/rgI
 l7LFAlsHC5xAduWYRrKr8x8HnB48OTeOI2yYl6VL4Nt9KxLWPXZWxsoUAh1Zqp6R194CFJOHhj2
 wGA8QOK3GCyR4YqWcdw==
X-Proofpoint-ORIG-GUID: D9iJ5Q3BMweHALN44KLXwF_sFYcEVdCF
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b242ef6 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=LBiv2gRunz1BCRsQhoIA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: D9iJ5Q3BMweHALN44KLXwF_sFYcEVdCF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

Add the AV1E hardware AV1 encoder node with its clocks, resets, power
domains, interconnects, OPP table and the firmware stream. It is
disabled; boards enable it with their signed firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 93 ++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index da7548e6f1c5..c84f1a5a8a77 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,glymur-av1ecc.h>
 #include <dt-bindings/clock/qcom,glymur-camcc.h>
 #include <dt-bindings/clock/qcom,glymur-dispcc.h>
 #include <dt-bindings/clock/qcom,glymur-evacc.h>
@@ -8146,6 +8147,98 @@ apps_smmu: iommu@15000000 {
 			dma-coherent;
 		};
 
+		av1e: video-codec@15200000 {
+			compatible = "qcom,glymur-av1e";
+			reg = <0x0 0x15200000 0x0 0xc200>,
+			      <0x0 0x15240000 0x0 0x4000>,
+			      <0x0 0x15300000 0x0 0x100000>;
+			reg-names = "top-noc",
+				    "ubwc-rd",
+				    "ps";
+
+			clocks = <&gcc GCC_AV1E_AXI_CLK>,
+				 <&gcc GCC_QMIP_AV1E_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_AHB_CLK>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_APB_CLK>;
+			clock-names = "axi",
+				      "qmip-ahb",
+				      "iface",
+				      "core",
+				      "core-axi",
+				      "noc-xo",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-ahb",
+				      "core-apb";
+
+			interconnects = <&hsc_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_AV1_ENC_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_AV1_ENC QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cpu-cfg",
+					     "video-mem";
+
+			interrupts = <GIC_SPI 739 IRQ_TYPE_LEVEL_HIGH>;
+
+			iommus = <&apps_smmu 0x1880 0x0>;
+
+			memory-region = <&av1_encoder_mem>;
+
+			operating-points-v2 = <&av1e_opp_table>;
+
+			power-domains = <&av1ecc AV1E_CC_CORE_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "core",
+					     "mmcx",
+					     "mxc";
+
+			resets = <&av1ecc AV1E_CC_AV1E_CORE_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_GDSC_NOC_AHB_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_CORE_AXI_CLK_ARES>,
+				 <&av1ecc AV1E_CC_AV1E_NOC_XO_CLK_ARES>;
+			reset-names = "core",
+				      "core-axi",
+				      "gdsc-noc-ahb",
+				      "noc-core-axi",
+				      "noc-xo";
+
+			status = "disabled";
+
+			av1e_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000 300000000 300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>,
+							<&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000 400000000 400000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-600000000 {
+					opp-hz = /bits/ 64 <600000000 600000000 600000000>;
+					required-opps = <&rpmhpd_opp_turbo>,
+							<&rpmhpd_opp_turbo>;
+				};
+			};
+
+			video-firmware {
+				iommus = <&apps_smmu 0x1882 0x0>;
+			};
+		};
+
 		av1ecc: clock-controller@15220000 {
 			compatible = "qcom,glymur-av1ecc";
 			reg = <0x0 0x15220000 0x0 0x14000>;
-- 
2.43.0

