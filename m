Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095735;
	b=30djedp9jEKm2pfiKvKFQeNrLUTqUi7FPV6mjYEaSioufdks+PJQrzFebG6+Nz68c2Nc
	 +DFaBqnIXHFubjkWZRqk6cVo4c1Ipa2wGGSjRZC9qZUqSB7fU0aFUMB6CGUpbiyPtikWL
	 uUmBnKcuhVBmlDp2gaUj7P2PfDzcSjoRg70eT5pcKt07buSc012gpSBFxyAvVWOMFcoJX
	 LPgjc9yPAiavoWa9F8I0tYvXIKlV9FnQMLRqM6WQBOW/1GG1ebweGWtcTMN+fFzX/cqyD
	 S9vzN0G6LcoRBhGrd639lE5hHNDeZ8/2a3wKC0Vr4gsARxrIFI8CLIx/i5yvvTlTGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
	b=rZxTam3CbPSIRDIeUpmXip07eLNgLdDr/UM7Y807wuXoyJlcaxMvqr5H6rxIgTJaiVQJ
	 CCuIrw62LvMkK5EURzxPhTkru+GB9RSc6aqSE1w7fPSpp4qvjhqroqPoxWq4qe1eNwbyT
	 t7xXVAlgETO4DefhxYfvAnfplBDfTRF057EaI734DT1zEX02Ef8ht+uYWh7qqGqBPvppQ
	 Iy9o/tu/gxtQG0N29QlKil5r54I73WYy8zlwauqGyM2893dCcskde4YLRFwK9okwAAjs8
	 V6Fyd+dDv4DVLWkvvOCgaqn9ZLz+sONBE20DqlzA5AjQhgDlMWUXlMkkdyW2X1ir58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e/U+VeGu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMrcatcD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E51606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 03:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e/U+VeGu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMrcatcD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L6u93941629
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 03:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=; b=e/U+VeGupbB8zFC+
	2wg/ijtosuTxoCbIgRyw9ZIbJ0d5hThdE5BAIv2Coo5lJom8vsY6/DZrDEIJPgMu
	Zo9EfE57avQ+b+W3B/TCXYA3cbTGdwmV1ghFuHkuZcVY9FQhUgoyhIi7+XBR1JO3
	OM6FPVGBoAHZ1XRGIOQM3yb6CNgVsU7jJ+3bKUSFULLKZqTM67KxDa46gcaOd/JR
	lJ4tdJubnZmgJnq0r+KGN/ylmjAG3qTWNqUYE8A430wDJNqwzSDgtqngy7mahNFj
	kzJAlouzKDssME6UgjHifNnAGmeI7kXZmgHs33jmb+eOqrqYGcFRfPawI/vgAiCW
	Ft9CVA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfvdw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 03:28:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso144748341cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 19:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095733; x=1796700533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
        b=bMrcatcD8lejCMPDPKsoNTQiqR/LIv3I1wdYtjySK7TlzxdWkn6MNd4W9gzyRauL1X
         7Eql0Z1mwCyXjSQ/YW3c9Bf8pnOWvq9dqdibreD6UAh6Ks2aESwd9Og32TOTS3N1eqvG
         CgkdmPB8WZ6bIr8dY9sch9avjfBFCy663Df0JDJ5KmDyJH8VFay205pW5K51ZtfVKy9T
         X/L0oQE/7S1eNOXcyuzN2+JGrGa30guCEIgmlJ/3gfaJ3ovI3/vCcWwNYOTcvuahkpo0
         9+pENXdELEc3sWy7nNLbVGCxWXqGUxD2o7bzv9+dztWCqBE6KBjPqTK8tyRGJ792NYyP
         B8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095733; x=1796700533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
        b=vIjdYbHJusB6zcpNSpVT7hkLh+oM5/4TD/pIzT3uUhiA2uj1rx3DPgEPieatDdNb5C
         cTSgsxou/dpittn+7C/F5/SiTSdPVsPeT0f7dS+Jh8ju294NSTrjyfDguyRwGp8/8UeY
         b/q8gmQDV43dCu/soDgElh5sCRd+EH8VTZtunWc3iC/xoQvQQDPi1KU1GCyu3k+o2E7D
         qeFt622F59lKkV2ebqV6F6xnd38koQKd6PjJyqn+A+V+YeoR2/OP7juldpsaCGcBziyp
         3In48CZKlehv86m7RMDOjd2gPNuaiFWGnzSRyennkagmnvmXC7vj4HGLAReOtX+s7hFQ
         e+uw==
X-Gm-Message-State: APuU4Z9DwCB7I0iKRYBb5cS8PiDU2P5CfG/htyPyLRxlqQ27+5kaMNAe
	mOvZK5swFYXQpZqh3dkKlssiICwARM2cJTQQO3PPT3+iDpQ66g6GG3vFuwybh4Uz0kYm8ZnHpG1
	5G2Lf6nkZI6b8wPLXZ+znazXZGi7rvy/uSR+kIpvY9wCfxqAHg9EB81Uh1CO4SX8qJBID
X-Gm-Gg: AZFdTZevt/Hj2tNMAekJYEZ43v/jzgaQmtle/lDM66cFdrTYDMSZHxXzTdplVkMdglF
	eAOjWuCAIF9nGD/ujFd4683rUp3Hik+RaeZDUkegPX202eVnDCuSmoM1xErq+T+Q0njHvcP76Wr
	VyFO8YC/LwJQg5n/nhZybYry+t/KmCTt0ZTM50RXqGv63DMXNr067nKqS4BW0TzfUexajSNFkPI
	r3N7rNBPs0AfILKGDnotgc5NFJ8lXnKisJ2+PCpdqFx7Uftm5ry/91eowtksM4WrDeYgvfuy6ys
	/l8lLRKZwMsHF4R95UtzRB7up+unyTfc61SWGLwo1lDlHGgWhKOJ7jco5we1ikKsvbUwU4fJzi9
	oX7kfIvnrCe15+GGrHFRDyaFqe2YdkYC9SywsgFlJi7wJI5gOKxSl40YjX8p+3RWufwOJ/bNcxf
	sLu/9Xsw18VGbTrBewQB108TjMXKS+1Od4vpalONil
X-Received: by 2002:a05:620a:1b85:b0:93b:fde4:4923 with SMTP id af79cd13be357-949bab54ac2mr6495043885a.63.1796095733274;
        Mon, 30 Nov 2026 19:28:53 -0800 (PST)
X-Received: by 2002:a05:620a:1b85:b0:93b:fde4:4923 with SMTP id af79cd13be357-949bab54ac2mr6495041285a.63.1796095732862;
        Mon, 30 Nov 2026 19:28:52 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:09 +0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add
 DT overlay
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
Message-Id: <20261201-hamoa_evk-v3-3-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=3219;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=QhxnCSre+M4pgJFwe0PFkFBnQTbIMCgwU9A+YNUXsr4=;
 b=6zqJVCXdeZ41xkX5TcaHsR5dq8o4xwxEFmp0Yr2mxcFitbT9bagFBXnSCrGNGK/PL5W/rueAn
 Mcf93dtyUvlBDL/ehbXaQogAM9+3YYGRNTUiGRBNacwNBhVtBe44Gs1
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX5anpbZObOBvt
 VHnS5h90IffOdb54QObrjlr6Uge635/oArKNXI+AUATcteCapCR5PwAZkoz77AEQUU2Xne7efkr
 RHv3dKGLxf/hkTXpfWKXcQLIEK7Vv6E=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0e3ef6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mAyPl-DPwURhq-uS1GcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: F7hom0bFCiiu0zGXcgwfHdZk0R_TSiGu
X-Proofpoint-GUID: F7hom0bFCiiu0zGXcgwfHdZk0R_TSiGu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX598Gu91LtF44
 ohkmS8aLc25DMmKDCIrIVJmsKC9+ir6HCeYzAORP1w9Qk7VEDSdF3FUgRo4OlAMNtQuMhfLmrzq
 epwIfkpD6TWkrG/vW5jCoqt7Ff8lZ8k3GVjzKBtvwE0FwljnrW/2UURJTfY1v8U1eISPbbm+AcK
 //jTw5XeNc1SKwhdTvVimDsyzpzbSMFWN3vqSQrBd2pI+P+HO8mz4gBJc/IT5mZ7PnzW6dgyfSV
 8BZbyWl2AE/GU+QB6blJC8RaNAi9KOU7asiaGHTJgUnLO0xUIFvpWj38H3nalKKS9ciKBW/gEre
 NO2pRZbYr9u37gNEIdonZF9DLZu0sW1Zahk+mEMuXUNc4Bn8O8OP/Khke76UIt1pMq3JJ0V1nz3
 dJViDHuQMRMXXn9VeVyHlc7HfIwcTFhQa+5TUnSbUsAFGC1anIxHzNRdqiMgYTpMgbD1RrUa7w6
 +/3QZucEejfqLMw/ozA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010013

Enable IMX577 via CCI0 on Hamoa IoT EVK.

The Hamoa IoT EVK board does not include a camera sensor by default.
Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
clocked from MCLK1 and powered from the CAM1 3.3V supply.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d0d9292bd48e5da54d9938ec92deb..42de869a7ae2434398c71fe65a54cac84b5c7bc4 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -33,6 +33,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
 
+hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
+
 hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..f490e4cb2e6d422d3d2b42b4a6c532ef5cd418f6
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy1_in_port {
+	camss_csiphy1_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy1_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 110 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam1_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		avdd-supply = <&vreg_cam1_3p3>;
+		dovdd-supply = <&vreg_l4m_1p8>;
+
+		port {
+			imx577_ep: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy1_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy1 {
+	vdda-0p9-supply = <&vreg_l2c_0p8>;
+	vdda-1p2-supply = <&vreg_l1c_1p2>;
+
+	status = "okay";
+};
+
+&csiphy1_in_port {
+	csiphy1_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&imx577_ep>;
+	};
+};
+
+&csiphy1_out_port {
+	csiphy1_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy1_ep>;
+	};
+};

-- 
2.34.1

