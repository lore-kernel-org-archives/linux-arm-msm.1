Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725487;
	b=gWlwaRhcFFyosKh6zvZaOFwaCcbkh5MYHqKu7yopaLhHztE2tT+2qPSWf0vBPJpWZlwL
	 xa9C7oTV1Xe6asizxKlwlP2Gn0SwErAA01knmZ9nG74HMWNS4zbATdSkJUYF4E7ccazlf
	 WfCAPnA3RnhZPQrmsmBxe3ey+MV//6ap1/dFLIZBP+eFlPtNqXyCAIzfs7D/9EXLR4t5g
	 qpRZ+0KabKOD/2sBXvCOpvfElyIZnDITdh64wWNOSw+76rD8jgBDQtWM5rCcfZ9srp2Ts
	 cCL7GUR/xWxvJhIE77+mHwXJ43K/B45LvhHSXHEGRI/D9EP/yzrJPuejNr+1NSzURtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
	b=EUkgKToE9vmekXtm6qJF1fpZp5a/qZOMGIofXYqD8Q1gNcoVjHjezZjk69RoQCtpP75D
	 SsDE1yQcI4R0Q44wrhIIT8Ed0hU3C+g9YNvFHdEZI9tofwEMZxrYU5Cz+UujVZs6xjrEp
	 17PQUM8NJP/U8Yba4izxkXa3FrKLfbFr2hG6blu/dK1nCZaRc41AfU/yikQbDCsaskeQd
	 Q1OmCDADiCi5TpwfhvZRPmDUtFiYaly66QVFps7DlvnSB17UklcCj5SlzEwi4CPPC3BjX
	 t23l932s6jWmUtXt4yhcd0sIpmz3BD+s+oc2ZwwtLKFr5d/9aSYsy4QoXuWQNy81zjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jn/sg+6k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3267606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3267606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jn/sg+6k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G12G226115
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=; b=jn/sg+6kT2j3wIdb
	oohpBxm5O0IdFQOr1JD1gf2OZWu6CN4XRWgbjhv0APu4MuExgjX4WfGKK/kuWqaG
	AZwD++K6KEI3Rsp+FvLfsG4nYBBkcULXlsAJFkr7w9Mu7HL9HSAFBrdFRgTqciCx
	I9hqykSMUHNKO1aVt4WpNPlASqaksF4WDpLCdL90bHRB//odM6QikbnS9GvuR0Lu
	8qOoPGIgMtM/0QNeneIpZAHqzyIyvcsJnLCmuaMGh7qEhKHAGnnlg5adC2VUamDR
	7DhaF7fnIK7NLVJXBCtP1NTwCfCm0p83oHaIF0sxs6OpSUEwFb6Zn9eFUWKTnhfa
	GWd4wg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygey6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e1950a0dso84458276d6.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725485; x=1797330285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=Vqdd3jzlMOiFhPM9tlBx2Mj9ZnAh6S2gt2DlLSaJFYLt/pnhPcAcfFdEdVSlu/ZEUw
         YXxXArAs9F961U0wzGaqX2WsNNDshgOYBc3h9pv1Qc/9VglDvJ/Xx2SqtOaUrWZUWI3V
         1xQoZRyLsTYwgjkQtdkQSxUfHP0WRcrXrIitF0NAh6WyzA1yszmQ6hUIStTj2W2nrroQ
         I/noOGLd0bFmO1zjJ6mOn4glFGCdjnZ7S5BPyHxD/z4nCNHJMDHP5rds617PRXMLCoRA
         BnpJPto+uHXpzJ0HCAOG5+mE30CX68Mg2A7PPx8uo8VrDPLXJ2FWY42qwCl30PFmeUoo
         NY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725485; x=1797330285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=fgdbYowv90LV6RnGdxDdnykMl0tel6F/PnVx0jc/IVUF3Xh8++jd6nj38b8EiVlgEY
         X0GVEqTsp57BU8HYXPn/hd7DGIbUuGjRG/DC/2BlaZwVhzxXUUbkCvzi79DWnvYjyNvM
         k6Ad+wDpxD2FnZa8gMqJ6NasYvor2Do7JuCBHp+WZXkqwG+aJd7+iVhX0Rq7Q9oKQPj8
         C9GVgi4k9V2vddUQ9zkBS63agJl25+2Z0rNkZdtq4IxGPMhH4R5yK5lEOLN7XvAP3xzJ
         lV3OhotX+L0PPGl1jK/PP0lR7aMpt7pJzadzaNNsFjjMlyCUlMwSy5qVhuCjCvS5YZHL
         t06g==
X-Gm-Message-State: AB4q+uGJI42O+1PK2Nqjv7VAKRzFMlNKlT0yHyVsB31dQ9dPpFtE186V
	9M5vP3KhxseazVXqTqvBokEB+bPlJzstwv8MrCWTEe4iEuZjr+Du17MRXc05Rdt7/BGTFhjvlwI
	Ml2t01qUw8cSFI9Xmzp6K7KecjvxNGptFP0+WaFyAlzHEuA08geyEwEhCACtr93G4NhlLEvlIZd
	ICXrY=
X-Gm-Gg: AZFdTZd2WjlldGh8VKkqFKLKu1Iwm7dpByRmDdMGYXgxBCqJ52HFqncWmcV7awevVZW
	t64/gKT46uf/YuCp5p6eYxqgCf4dQrFP41sDCd6dTKE99mwXhseOFc9FDCtB9t9pE/urQcwy7LT
	sqlpu1u2azIuRdAUiUOavocq3WcehQT/vsR5jILS8r9mmth8T8ptDxVQ0+S/cTjgQwth/4vXrsZ
	WjpcuXJ17z15EzCY78N6vYMM/f9mkytAP6fK+38bruDQPTLkx9h4Rj8l+cH1DsIrvKSB5dovNPW
	L36uXJPMvIIM0YV6FZ/vuyYOU6xnputBgnQr9/I7PUHGMBP9fgdgXKgtsDPP7OPdvqkchw3dbD5
	D6vKxs2dlX7n0AVV22W2pcSqenB2qzjtlPd5yFnGs4eo81cyqWgTOPKmKKdJEJXjYcOkRyKxC9z
	MuPwYT0ElUgYSziqbKjgHcZxHfWuMcx1Mgv5X9pfQfBw==
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701886d6.35.1796725485068;
        Tue, 08 Dec 2026 02:24:45 -0800 (PST)
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701726d6.35.1796725484587;
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:56 +0800
Subject: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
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
Message-Id: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3247;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ucWQbAMKRhk9pmMOMc67d+bH7Ayi6rVzIUzy9TPGi7w=;
 b=xdWTfCJ2Hg+4SOQ8yyf0UrX1O6qk1y4W8ZZVb31cnouqEwKs8EkjcveibQD5pW/3V9HGSMLvt
 MnyX0Zxk7EqAisV13O8BjOGlu3xgFBfaKbfFUlJptS5I+uQnqfA3Ck2
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzRjF57aQsnys
 lEi6V0wvtwx2jutkAYA3MszIRlTDSLE+Bd/MYlvoufHItFK+nwm8896d3shj04mvbxWbEThlH8a
 Bok6MhF7pKYstRMnJM3W05x3NRaeNzrQ2mqR2azuba/bnO0CPjmHc/etY6XTrY/2lp0ZVFRq/W9
 R3MEv0hYuz63LE/R/ccXY98yC7OWbyJcnRnaOeAn7zF3x2MVbiFCR3DVJH0m+aE3z9ZFDN2o17J
 a2FJiStwN7DxksmiY1yaO2ZYstyY2vHFyLkLszIccv9q0sXq0IIi5v7M7+gwMDkctYam5vvWy1u
 BQwxGQCPPTAoRdp43SOQqOeFKtlJzU972zvCHTZCvjyGwlwrM0VzGaVeD/UrO60YOzIsgERZHzF
 rXQ0o5BFljElRPmm+73wjfQPomqXjTEgNhHLjcpuwXZhyZUAkcysyK2DBBzf/rH4+Gh8FfWSuiC
 AEPu4HBDZB7RczLJ5HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX2f8IGnK+vmOE
 7XtlkotuPdf4/mAy/P+Ao/mk+Q+pWN8dXWKn3kmKhX8Q/TXeQ70d7ry490tSwJtjH1/rsCnkkq+
 63hcuPyLNqefGiyB3jFtqmr9yDXtX6w=
X-Proofpoint-GUID: rlNqVAuM47y5gv4ozseF9XmTBlqJi06A
X-Proofpoint-ORIG-GUID: rlNqVAuM47y5gv4ozseF9XmTBlqJi06A
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17daee cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mAyPl-DPwURhq-uS1GcA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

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
index 9072da5c38485a70239c41bb9499dc505907361d..d2ca8e9ecd5d834b0d37a6585783e18205b5736e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -34,6 +34,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
 
+hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
+
 hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..25ca2b208e49501533cff00f0d44505cf8e92fa2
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
+		pinctrl-0 = <&cam_mclk1_default>, <&cam_reset1_default>;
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
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <600000000>;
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

