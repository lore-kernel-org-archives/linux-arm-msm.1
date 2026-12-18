Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576068;
	b=sZx2rGOIVlpqrZjl56eLRQVtZb/Lsv5CKQDrV4Iv7FGAUp/irOdi2UcNCtyh1C3wrXvQ
	 YcApP7++cekEtBg5YSNrU92bakjLCEp0J1udfl4H2FKizy0Sh9Ay017nuyhOTXo5BBI4h
	 Si8eKH4OFWlCXLQAgj7x9yj6Abmz7zH0pUyI7THh58fpejo0FAlSVJq1XPmkxTnKqJy2o
	 Y5Mg1vLg4qEzfWMIz6ATkV4OJBrD1q8HY8RncB7AuJVh0ymQyVbBqDe3QHB+s9QpmX9LS
	 hOHYwoTSuxpUn6mSH0PtHY2ev04tgyw09sw/zRtmCF9sgY5Fbfyty7oxt8PIPt85dXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
	b=4eS+bCJWN39pFXxseoEPA4qm9TbaKidHCW+6C3Ges0VMrNeJtrxdvKq9IlQ59AXG3ci/
	 sOdtCCOlOAbigrsgbzcYiizZo1IwXq6Lfu8S/w3vdrSqVufekRWIIq088p+pspa1wv5K2
	 9cydGo66fjK2cI0RqHnpLDzQkKwQUQD/Rtun8kQOWm65Ygs2S4J9tsvULBe01q+C681lI
	 TZcqTbUIMyod7WZ/i1FZD4Ue8VmN6vEPR+Cgzc+spm/is3UEMyJnNn0usIuyCu6rq14Zp
	 9H+/IcLEXcCmb01Gy8MqQ9mFolpYIev88kZYtMrQAfwQAmTxgXAQWtzKBcCo+6lf7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V+8/n54q";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070F2606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070F2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhA1SAR7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V+8/n54q
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bYfS3234072
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=; b=fhA1SAR77bM2zjNh
	iYSV5FteLreha5oaCNUvH7uNKmht70qBSAM3I1XoIgECQsCPuJZ/TCZnZTnf9FMD
	MRIds+YLsLptRyCsCcOghptV8NN79NUyj4Db8+V+wEkw06r7MnZ89lFISNsJH+n/
	nXMZ57opnqv2XmzsxNKVcKGYzqkuLBAE5l2HXnuHjxprgcs02I0B0Oqw3vE5F3z+
	zQ23XmrAbP3CdfWNrdD4/86jnny6adHuf4CR6QX3FVMSgAwYzRsJQF4MIKChGGRW
	SFYc0aaFc6e2Q5Tqx6zaX1efvfQ10JWVg6gMqay5FJR1mHM6SN1xTiBD4OwnpNGm
	ZrRVZw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90ucny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:41:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1241241a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576067; x=1798180867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=V+8/n54qAzCGWXdeJ+58uHfTpCotfyKutVcCldvvHW1a8fIk1jYH+9OtgeIV76HR4h
         a7sJaJZj+6OK3iCCpTRhW89Vwc/7uvhmvT1aVjepKvBL93olvujQzGxA1IMejfzs/k9G
         WVoHPdBHST6N7FNudJWGhaYHQRQYgQ+orMGgbjXaaH/3gNCqz+dUBgweGiwYYDkzi8qp
         SQLyvU46iX8zKnx7q1tCtO/eSDA3lP3j+jNFBmovF+JQVb2W6MZcBS0Ai6ZnHNAiZi3J
         ZqI+buWiyYTqTCQz/uTHaNVQuCjjruDBm0qijyhyPNZFFTSnsuyQchyemzoUd1iP5FKE
         s4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576067; x=1798180867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O23UswUFyFonxWatm6N15tCm5Vjl3euDkQiLDjqyYG0=;
        b=pcdM93+jJpGE40MEEfTfhOqikF892XYe3eZfb7vNkEnQEZOQK+rmXzm5ywKHFyYuu8
         eiKeSz9dCgmFUHScpfBzYHdoFPBUNAFT2IJVz2iZkJF3tLVIFptTidXNxIbIAckO4HGj
         9CPFLemaDrS9QzzsSrLtXn5yKz+IHse0meKySFixfdAPMKXmnBBdda4v3hy1cYJkxpXH
         oMkd+WshZAGUtTRnllUFMqFBbFl5D4RkTuYYX9Yewm459elgVnmuhjazIk+tHXYctSyz
         S8RLbf7G1ox8drLdEIoZVQXMbX1oMTUNG2PlPf9FvfIl5J7lwhzYTiKr5tdq3OQx4pyc
         gDSw==
X-Gm-Message-State: AB4q+uHnMqEfrPUReI6tmc8W8I9T7jktismTgrYh8BfIQzu2iNh+qn2w
	GT81u3yvqh7eCtQF+9oPSSw4iQRHB2Y7iq5qhczKSYilokkBIdq72hlA9PmMGz3DD6U0uHnsJHn
	YQ6K+EJZDPEBtiIozW4VHVmutybdElq1xhwj8FQGGU+J7malLek68X0MwaH9TgQqntsiD
X-Gm-Gg: AZFdTZetgFF+xx74sOgHJQ713v5+OrGedTKgePfG5+FqUyi5qGN4QKfYim6eK9PAURk
	Q0tk93IsLXi5zIdc8CE5Rkofz3mDubiB6uMmZQ3EuzReeEPEjnzjvpEP0QQsqFTTz0Exkf14qJK
	OkUOkeuIIZu8PHG8PW9aI7ZfBxaYukKVC4DMulAZttEJxg+0Fp+FG9TNLGw7oNM1FVcLExEzzKR
	/p6hrOzZcCbv3GknakcFbpXh7YsYfYOIWEIw4iXDlJMf+ghZR5BDmEwyhmTAGNVlWXyDrmZUbMI
	pVsViMnFDpJaBPKp0u4hcc1v+ssVYq8vCyDZp11Y2U0WFmi0W2IGnlTlzFd1i+rk+UXDn0Qeuy6
	bj7xxK4hRkWrHqWAUOGJLrOQ3r8jPc8R0osc153wk/pMRdjb85UnumjKCtQExOnoRhO3WBf5ZFB
	8voQk/UnHb/eEf3Tw=
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293221a91.19.1797576066359;
        Thu, 17 Dec 2026 22:41:06 -0800 (PST)
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id 98e67ed59e1d1-3b9701f7364mr3293193a91.19.1797576065815;
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:41:05 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:10:32 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: monaco-arduino-monza-camera-imx577:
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
Message-Id: <20261218-monza_sensor-v1-2-b2bc4891c1fc@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=3749;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=SLTRyX6XsCazuCD36jNK5HJl0dltfLXwApfJCGb254g=;
 b=J1J3wNnlb/Z5qUdV4zfJCBnvWRhICHCP+US3mhJGPRRFg7QwME5+Gnt+kwBdIK83Tdd9uHssx
 k1ycs047QD1C43e8z8tGR4UQve7KwAxdqEfxSZWWxPopKxl3l6M9Xr+
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: qQwRJ-0zrDYN3107ZGM2K5wfrb547242
X-Proofpoint-GUID: qQwRJ-0zrDYN3107ZGM2K5wfrb547242
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX2plCaMFl4I8w
 FTZc3BOt6j1Xe6ZzeSjk2B5omDVbrbVDCwKGxcyQ1MncMeNW5dlQhImVIApTxMXpowcD+X2VCxa
 88+HSqmHlXIcvfeVHQR9hSsYG1Jo/IbyyRlzyaVr5lQoSGSBLp4FvqvLaqRdRMlHqrfmpa2v7Dm
 +8LcMcfpr2YHVHLuOJAyBYgHMVhFD5g4nvO7NuT9usduHBhBR7DUxelgmxe8zo3V5CTwT0Rj9xG
 TWvznRJbwmPEbJWGTnk88dI2PzFewLxgdXBNlcl7ifNELMFFANeSGba7+uRtNuVVvs6wIyzajPd
 FfPN3T/aBcPCV62FmWvNlLjjIdQ0lKHfWKhWWBryvkMIBRwSpATblF6cWy9Qrya5FHkvMGltYN5
 rlaVZ0ytLR6MLUkOyrg+wr+q62CTFDYgcjvjrEID6f7BpBiu8fjMu/R84drfq+x8h5pUNDjiOMJ
 ZfHI87eCZOk/W1St4gA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX7kGYhQm6qiCk
 r5s40tOlisReeHUSRPnji8232U0Nc4zRsVKQUE217KWx47aoF5Jn5fQh5lPCPLJmv6iaYu/6rx0
 hz6JIXkqDORcfJAczZzxhrD/BYnxU3o=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24d583 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 76 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..36f3235649f745dd7e3eb48e5afd1982a4fb7378
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,72 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

