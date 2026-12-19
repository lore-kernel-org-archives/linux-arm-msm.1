Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655122;
	b=WuNC7q5pIJoHMbc1FdxowA5mGdSHH0l1D2msDe7O9vGw0CobzuUavodC+CQYeTN13HJF
	 CuWqqANPRwTXsKnIdKMrz+QPetNaOZ1Zdr8qQQjdSKbcjKoIxA1U49IRVT2mFOj5jA8xf
	 /EV2AD8DJDClWohEJD4W0mwHTuhqfJkewIB6jYcElpuu7cFD7rdlZzLyxkPjnXC8Gmlyj
	 ffwH95VKeW50Bc1mohxfEYj4sTpO9x/9qDT8DoLrLfMz1BcYFucSWXiQSkTEV8OHuGHNY
	 WtIexhDfdXOZazKFje9uRcfdLMzXQ8ahaqM972ngh/1WiSW6ZuOypNDCmlqHtPX/t4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
	b=wQLS9ZIU+GSKDIKlovmeZ8cgn9Qj2pfYh9SrEOcddeaNOW5wVmsJmGCCS9mJ4KAsCdQR
	 feyd4V13+ruyQa7kj/pbBF48AgzAMvAiND0PtYezwjRo3s6MuHRmwoRSMjiFERA+bJXaG
	 o7mguQSEWHdo5naRw3tgl++dJmHdxVjC0WHusV63SOCKmG706i3Wo/b7Wy6Ivvnnk8hh+
	 mQKRoOFEgpwZB/UT4r4XCwwTE+iP+MgV78Lf8MjzoLrferdulmkq2ZCPJm+aQpFotYKJ5
	 daV6ELAyCxqgeC/Zxea3lPRu//8pJdsxLUDAG2ob6wIrConwXOwH0im2RiHHFn82XlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1D8606A333
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1D8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SRhQOkh6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1SomHgs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jjsZ3228495
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=; b=SRhQOkh6cpZzw5Wx
	Jhz1PnkQoQS+AftI1sHTVSpwVzhrk6BU3rwfpcGKgJ6esmjRXYU+j590jua4NBHC
	AflFFTU8XzWMRd/0ZMtXhgF0aDJcyJxyUsIQNPwitJeUciSyXMS/y4WlmPtW23KH
	4WEv44LRR+ev38r/DtDm/2Vk6NI3ZTNtyAWaPCkFD0ZMHnymq6jzHz13XyfqsHME
	XLZKnaP5RtPyyxn9gPIlS9fv2MQuKjKXhB9CxBOoFBttlphIboOwBKWVpt4baTTw
	7Nk7GoEtpBMnD+KGcBomPq6auiskKErASXy7fz7MHuoCkE4208BJ4bwPMPd0Ki1A
	prUYwg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g2ys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:38:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so368136eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655120; x=1798259920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=Y1SomHgsDrGxaM2f7ycmAQeNLvA66QjPJjH1Oqst+Tae73nJjhyBRHxO1+dyaVzmDT
         avK9nht0Jyx4ysM0NJP7ibowATZS40Wnt3AkjSmRP+ylbxXPqGhZqwrm5SvAbL3ru/7+
         uwn5dBhP8iUuId4kkL5hZJBtw8Km9n4+BJnRQNbOR7UpP/69wZgmPS83Fv5E6J5aWMYe
         8eh2u9t5ENPesOBStwqWpQ4+rrze+XXsly1sjqy7P3bMVA1Qh4f/w0vbofICXfQb/XMS
         XyLphPu0D5Q6mEr6RiGZrKFjsftfgWvjCHVpAOVUgnmjI7HTWM6vE1mRoYbxTbUo5rXQ
         mH2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655120; x=1798259920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QkkUZ6lFDxdTvDw39foG7YrKoJPoSDefojc7WEG9ls=;
        b=m1n4FOZfSachletuKpEOTB0miS7a1DdzC8Da3x+mn2XdhxkMgm6FCAm2qSXZS8V4MC
         2p6ADlfcBDEM8L6hmFKzplZqSV0VJNIb9Puj7qw600H2fJOq2j/VPABFBV/BeTVvloPJ
         ntMcRTdi8uCbSt72IPa2RSB2ffp5M3DNMWEiJQEDUgPVs3cf1oqCj6mPlle5IC1mgxlt
         tmh9wgAaYfWe+EixoCLuQCV324Gvk3ptq4yRxy4vVfLQYG5NwfrixA3rTBZhl3pRNJ5i
         GkeGRlsxOlgOs2GjvSUBGgbBRtTh68LWe8kI5u7qqSKCYrak8sDJcZo1Qaj9dn7yK6+t
         a9Fw==
X-Gm-Message-State: AB4q+uF5pMFQ1dYn1W07dUPUMTP/qqgowmKhZ8ei0ZfDFgcYaHswkoO6
	Q5zE+JIvXNBLJLk5ZSXyj9iiGWJGP5U1qznKaJ5Y7IkCdUP36e7xJ7WIA9ajPfFLf3BWW+SZCH+
	6XqD7lH01bZWCYnq5MEtz2G8BzAEWHOOtEk6wfKYxa2sfShp3gowHj3ASfi0mv7lK+N71
X-Gm-Gg: AZFdTZfDdYWxmw2vbjsiZJ3aQDoXpe0YVIZA+UHbkx+XJFq8DONJTDRzm5oBdPGjxfy
	k+S4eIvaSI+8SfFfN11LSGdQ18EJYwhqF8OK2xiO++9yhrHuBS886HPWrJn5FrmKkYc2kjMscY/
	o3f0Y9echr/FNh1tQJ95WtA5fDV6qtZ/m6Ey8TsnaN0hlPRhzMRgeT3MtbJnj5OQQhBsRjsC10N
	wnA417gRn1YbLNtzYBho3UMukFU/0KMzds13x0C0tOANGENuEuR4m6coXMprMmTi9Ojd/T179Al
	622rveRr292oazH+XLhsLkQAe6EtSubdtbDx1LtunU8bVf8aTqKCA17SToVtwHTzkWirqgJ+eoL
	n2PkK3yPU5MqhWRurUZRB7ATUv4W2nIEi+asXwuyw8WyZitmAG5ZGG8ZvTipcRqeuPScLlVjMDg
	WHrqZQ68e5ItA56qCxAMfjN9YPOIbiUjYUW9U/tD7n/VVi+TuRA4AURn3n02d3u1C2yrVoT7H1X
	bX8M3Ujb30eKqTw
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143697eec.13.1797655119424;
        Fri, 18 Dec 2026 20:38:39 -0800 (PST)
X-Received: by 2002:a05:7300:f692:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a9a042643mr1143647eec.13.1797655118781;
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:38 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:12 +0530
Subject: [PATCH v10 02/12] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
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
Message-Id: <20261219-08-dts-v10-2-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: HEAEfQeSCcaQz7rnFQnhRE2IHrWiNyo3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX/2NKcb8lpTuz
 7Q+gbfj4+j4Wmbk4KL3BAHookJ0P+Yid66LHQyJwWkf5hiDzLLqBJ9q6tLueAIf6FXfcKNw5MyM
 Flt4Q4RL78+btqcB1B7yXt00on1gPo8=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a50 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sBhH8NEu279NYU_71NoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: HEAEfQeSCcaQz7rnFQnhRE2IHrWiNyo3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX47bVmfqqKhMl
 kysEfFXNvLFmcaBDZuhqXz9Kuu151hfMBMqccaCLWUK6DLlN3IPI13Yubd/Mm/5r/pp0Mbsj9Li
 ltlNMpUbaJvJEgjivm5J2Y0x3NbZvLO/+1KLytSVY4fKQS7cJ355JbkTbk/nE01tiRa6o0Yk4JD
 X4/hQ3lFbedKfO21WHAq/2I+8w5Griuut+lvstMaLmZX9k5hQ1qB5/bYc2qVZypPFFjpX/s/6hL
 EswSmqXjmsr/CLAKzqiqE3KdZEWSn2qhgsH65e6E1P9o+qNyksIzYtp9FJq0a8annm2VwEqImLQ
 CG38b3MrBEgREMhfFjBO42ZzYp7RFFc3XQdB48/vsWG/1QP1LBPeKQfYmNemLD4JVmF0LYN/RNs
 mPqtGfv0ssAoDFHO2l9x/ir/1TAkVwWbruWmc3ns/1Yy0o0sBIPSUpXmhdgotYPm89EkDO3mrlr
 zRoGzb6twHAz6InE1KA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

RDP504 has USB, PCIe and SPI NAND devices populated. EMMC and NAND
share the GPIOs. The board has to be reworked to change from EMMC
to NAND variant. Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
and include it in variant specific DTS file.

Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 231 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  86 +-------
 2 files changed, 235 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
new file mode 100644
index 000000000000..d8b6a8e412d7
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include "ipq5210.dtsi"
+
+/ {
+	aliases {
+		serial0 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial0";
+	};
+
+	vreg_misc_0p925: regulator-usb-0p925 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdd_core_usb";
+		regulator-min-microvolt = <925000>;
+		regulator-max-microvolt = <925000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_1p8: regulator-usb-1p8 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "vdda_1p8_usb";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_misc_3p3: regulator-usb-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "usb_hs_vdda_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&pcie0 {
+	pinctrl-0 = <&pcie0_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie0_phy {
+	status = "okay";
+};
+
+&pcie0_port0 {
+	reset-gpios = <&tlmm 32 GPIO_ACTIVE_LOW>;
+};
+
+&pcie1 {
+	pinctrl-0 = <&pcie1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie1_phy {
+	status = "okay";
+};
+
+&pcie1_port0 {
+	reset-gpios = <&tlmm 29 GPIO_ACTIVE_LOW>;
+};
+
+&qpic_nand {
+	pinctrl-0 = <&qpic_snand_default_state>;
+	pinctrl-names = "default";
+
+	flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		nand-ecc-engine = <&qpic_nand>;
+		nand-ecc-strength = <4>;
+		nand-ecc-step-size = <512>;
+	};
+};
+
+&qusb_phy_0 {
+	vdd-supply = <&vreg_misc_0p925>;
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-dpdm-supply = <&vreg_misc_3p3>;
+
+	status = "okay";
+};
+
+/*
+ * The bootstrap pins for the board select the XO clock frequency that
+ * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
+ * enables the right dividers, to ensure the reference clock output
+ * from WiFi to the CMN PLL is 48 MHz.
+ */
+&ref_48mhz_clk {
+	clock-div = <1>;
+	clock-mult = <1>;
+};
+
+&sdhc {
+	max-frequency = <192000000>;
+	bus-width = <4>;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	pinctrl-0 = <&sdhc_default_state>;
+	pinctrl-names = "default";
+};
+
+&sleep_clk {
+	clock-frequency = <32000>;
+};
+
+&ssphy_0 {
+	vdda-pll-supply = <&vreg_misc_1p8>;
+	vdda-phy-supply = <&vreg_misc_0p925>;
+
+	status = "okay";
+};
+
+&tlmm {
+	pcie1_default_state: pcie1-default-state {
+		pins = "gpio29";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	pcie0_default_state: pcie0-default-state {
+		pins = "gpio32";
+		function = "gpio";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	qpic_snand_default_state: qpic-snand-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "qspi_data";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		cs-pins {
+			pins = "gpio4";
+			function = "qspi_cs_n";
+			drive-strength = <8>;
+			bias-disable;
+		};
+
+		clock-pins {
+			pins = "gpio5";
+			function = "qspi_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+
+	qup_uart1_default_state: qup-uart1-default-state {
+		pins = "gpio38", "gpio39";
+		function = "qup_se1";
+		drive-strength = <6>;
+		bias-pull-down;
+	};
+
+	sdhc_default_state: sdhc-default-state {
+		data-pins {
+			pins = "gpio0", "gpio1", "gpio2", "gpio3";
+			function = "sdc_data";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		cmd-pins {
+			pins = "gpio4";
+			function = "sdc_cmd";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		clk-pins {
+			pins = "gpio5";
+			function = "sdc_clk";
+			drive-strength = <8>;
+			bias-disable;
+		};
+	};
+};
+
+&uart1 {
+	pinctrl-0 = <&qup_uart1_default_state>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&usb3 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+/*
+ * The frequency of xo_board is fixed to 24 MHz, which is routed
+ * from WiFi output clock 48 MHz divided by 2.
+ */
+&xo_board {
+	clock-div = <2>;
+	clock-mult = <1>;
+};
+
+&xo_clk {
+	clock-frequency = <48000000>;
+};
diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
index 519307c6b61e..7e5d46776219 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
@@ -5,95 +5,17 @@
 
 /dts-v1/;
 
-#include "ipq5210.dtsi"
+#include "ipq5210-rdp504-common.dtsi"
 
 / {
-	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504";
+	model = "Qualcomm Technologies, Inc. IPQ5210 RDP504 (eMMC)";
 	compatible = "qcom,ipq5210-rdp504", "qcom,ipq5210";
-
-	aliases {
-		serial0 = &uart1;
-	};
-
-	chosen {
-		stdout-path = "serial0";
-	};
 };
 
-/*
- * The bootstrap pins for the board select the XO clock frequency that
- * supports 48 MHz, 96 MHz or 192 MHz. This setting automatically
- * enables the right dividers, to ensure the reference clock output
- * from WiFi to the CMN PLL is 48 MHz.
- */
-&ref_48mhz_clk {
-	clock-div = <1>;
-	clock-mult = <1>;
+&qpic_bam {
+	status = "disabled";
 };
 
 &sdhc {
-	max-frequency = <192000000>;
-	bus-width = <4>;
-	mmc-ddr-1_8v;
-	mmc-hs200-1_8v;
-	pinctrl-0 = <&sdhc_default_state>;
-	pinctrl-names = "default";
-
 	status = "okay";
 };
-
-&sleep_clk {
-	clock-frequency = <32000>;
-};
-
-&tlmm {
-	qup_uart1_default_state: qup-uart1-default-state {
-		pins = "gpio38", "gpio39";
-		function = "qup_se1";
-		drive-strength = <6>;
-		bias-pull-down;
-	};
-
-	sdhc_default_state: sdhc-default-state {
-		clk-pins {
-			pins = "gpio5";
-			function = "sdc_clk";
-			drive-strength = <8>;
-			bias-disable;
-		};
-
-		cmd-pins {
-			pins = "gpio4";
-			function = "sdc_cmd";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-
-		data-pins {
-			pins = "gpio0", "gpio1", "gpio2", "gpio3";
-			function = "sdc_data";
-			drive-strength = <8>;
-			bias-pull-up;
-		};
-	};
-};
-
-&uart1 {
-	pinctrl-0 = <&qup_uart1_default_state>;
-	pinctrl-names = "default";
-
-	status = "okay";
-};
-
-/*
- * The frequency of xo_board is fixed to 24 MHz, which is routed
- * from WiFi output clock 48 MHz divided by 2.
- */
-&xo_board {
-	clock-div = <2>;
-	clock-mult = <1>;
-};
-
-&xo_clk {
-	clock-frequency = <48000000>;
-};

-- 
2.34.1

