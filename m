Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253063;
	b=2zQx+MfIhClLTsOLtvGPAYBt6apmL4Iyn0OXmJETpMrXLMebArfnJX8K/C85zqYWGkEy
	 6gkKodLmACBxSY40MqcYVE/a/vx5zbQZGlIMF9qkebPxKXm/ihgjYZmIUGRKH28FbrmN3
	 QtzUpeD0WfLtNQIorWVppmsyKGt93bUqx2lTYXeffDLGWdDjfxjr6mBEWVUJANdzAWrLi
	 OmgpC7gN6svgO9M6b2C+yV/BucHer1CN+QHEsUHECJbhrj60oMtBY3cyovg26JnM/7nhU
	 jSiuG0nf8A1FMLoo+EjdM2vEipNx0pBrJ+SE/5AKFjMWq/7dmJ/fPM3pdVIUHyzKZZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253063;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
	b=nYvIlCaxesOhqpbZK4mKko/cNSp1iq2sYr/P/pgLVuNNwv06+jt5Y51quo9GaHo/KMCJ
	 avLzk83zEiCFfv52M+8Oj2gIZv4CaBeIA6iGioTTSB/V9QojthOlESazzBWKqCNDSF0NH
	 86VW8baWHHydzknh7iusWYcrchvOia96Tb/ADdWT+Ycv9Jnx7tUG0CKRMEmlPy66EJ0FM
	 QDC3FAT0evLaFynntDkZhz9KyApVQLSlyek+osgrp2KIff7nuamFdq4iyDYH7U4P6OFPH
	 ghCVUW77NXAR1SlTXXLcMPZBaBwcWN+soR9/wPMXgwlGARbOYDpz98P7JA6T9Q74aRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFNdJtOz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0nw5Xmm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0B7606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFNdJtOz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0nw5Xmm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHRO2802771
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=DeX0uYQzVWUAcXinhAu6G/
	V9F6eDrQeCgN0paG3P8QM=; b=MFNdJtOz4k1zRLhDnz3b+uR0NcwoUrJjVvtz+9
	aLDZvZf/Xe18JrJPLfumyPfwGtEghb1Ym9UWg4/H8KfCbjk50VOHxjsPLhuvSDSX
	Bmowz5rC1wjEPZlG3kM1JKD7+9blKrqUSTDVIePMTJ48D3NyMC3wuYt7+7uVdmiV
	VuO6WpbGvmKdBe/qKSE9eVcpe6GZGXKjAKlhsBliOOpgRzXPHg8AJ8+gkRCKIIBC
	GGciUztgeLmxNvbNs+SWyqt7Z0fONj//qV+40pEjN8GuBUPj6x9oz7geXSsmChcB
	u2DGNPaEhk6ayTfDHHFeNGk71mRsrAAoLrgVfVok9XBiBMYw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpgxn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:57:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2514125a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253060; x=1797857860; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
        b=D0nw5XmmsGKWYxjYI9GUNfw0x8yyVdyL7dDTIoPcfQ6NZ45WT5uTFvfZt2os1gjibd
         qQBq1XCiaoZfmcnpDwuFyL1FlpWWMQXbmFVAMp4o4n1bgIKy12dTUyhXbYwADIc7KTEY
         XUwzeZL4FOC2g7twuNVzVrxu3pHjPPNnAXYDuP+aCbVMLkDnpdAgATKLqgAu9dWRM8f6
         p7I7CdTe7M5QmN9YnSUAU9JNwyDvYRf7P4gN9hpPnREiNIB9PkYtdeICqUr6s6m3Y+Cv
         oxuQBknZOonhmh+8Sl8mga2oGehu1jvWjMcKPm1BvQ4tF2Qih7quzsEGks5djRWJ3ShM
         5JKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253060; x=1797857860;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DeX0uYQzVWUAcXinhAu6G/V9F6eDrQeCgN0paG3P8QM=;
        b=duhxtBudlZhzxLqbdR183gbL1nx8kQzAmxNkpmyTXzBc5focKqAzTezjOUHNV3JYMW
         6n1AKakb6Cf6ib/ZwACbqvA6mmJd9Ftw+iG5xgOKvsDEJUxmSN6D8oUr2kK/u6SyM83b
         0piFgGasfgp/ouxmtNFd2FsphWONX1dYxfBL7j1LxZrzqENq2ODJFZX9kUbmJIQxvThX
         Ww2mqnOpdA4CPv3p2x4ah4iTmrwehXjvsfGNFiizcnzfE4ddG8mjkdBkIauWudjO3Y3Z
         fU5NqoKCPTwy8BfGBykeqLCyC4ciMeTLY+32/5/WLHjRdChqa79ppjGsOACxnqfG5zTQ
         /SAQ==
X-Gm-Message-State: AB4q+uEUNXIlKwtByQMFI6jX5dzDDnjaUuNPNLOOZnGmdSAvRxOTXvW0
	ieFhVumHJYrQUnOEGIY3J3CpMpy646IJ8ThVqD/jG0I6JK3u7VQTRcJ9PRlDneUm3ifosRKV27m
	evxYbZuFQrwVvwGPJi9CGwQAbOxKLp+uhYHX0gXCSHmQDnsjRl/DtFIjmCJuYMxk63tDM
X-Gm-Gg: AZFdTZeCdRtD3Uc7kZrhWk1XWV3gkG/WhkRo+p0SUsPH14Ui+dn5UY0DP7ijV5MjREI
	lyQ9D936xlFDBNPJnAhLgs5VM4uKU04ux60YC7u7lCDcKaXFxkPgw2NyIudQmwgSeUO5Y0FiT34
	vzK2K8Y2iiXRR222Oc0rvPISll8XbzRFIk4dqKXBLya3siu1pJZeiSHRwfgvXqVxt40W3HuRIcS
	IdlizNMz++eIoYT0oqTqdRRUMBkuufm+qEHSLMhmrF63/pkN2uslYYBKzl26Kq/e8nRbKFKYyDb
	sSNT8IvHXn/1yhzHrBDmfZ64fn02uXW/d3fFCmLUG/mhB/noYVUkEighQy27Aea4mBFB8EsOZ06
	/qax0swO+g+qFQGikyr83Ncl02Ggm6b9TEMF+Pj6AYWXUKFtia6T7xDtKFcqBw6vOF2kZnjZFp9
	Cj
X-Received: by 2002:a17:90b:3b4e:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b8e07537f8mr5030328a91.65.1797253059982;
        Mon, 14 Dec 2026 04:57:39 -0800 (PST)
X-Received: by 2002:a17:90b:3b4e:b0:3b5:b11d:c9fe with SMTP id 98e67ed59e1d1-3b8e07537f8mr5030305a91.65.1797253059445;
        Mon, 14 Dec 2026 04:57:39 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2a6fsm3530725b3a.19.2026.12.14.04.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:57:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:27:31 +0530
Subject: [PATCH] arm64: dts: qcom: shikra: Enable GT911 touch on CQS and
 CQM EVKs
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
Message-Id: <20261214-touch-changes-v1-1-40b5d24c88bd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALvnH2sC/yXMQQ5AMBCF4avIrDXRiVS5ilhQg7FAOoikcXfF8
 svL+wMIeSaBKgng6WThdYnQaQJuapeRFPfRgBkajTpX+3q4Sf2bqNJiV1iTG1sgxM/maeDr69X
 Nbzm6mdz+RuC+H/hey/JxAAAA
X-Change-ID: 20261214-touch-changes-982b78646872
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253056; l=4466;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rrOp63oXrRd/Cgt1jkDD/ISdcGGzhQqfi4PsLKmmnCA=;
 b=N80lFbsCkgHwvtR9rtvn/heJe8l2m+tQs59ONxOBJ1kNbPb7aDR6iqu0z6MkwJGvc0BPgEbju
 CNuuyfNi5O4AuW9uex1JuJfFyBNpE81bfYnggv7HHOECjmxnDIWH6Ij
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX+NfY3QR1MxuZ
 23G3bwOkua27pPGtOgES+SDsrBwunSRzxvisZjb/oNFHvfVdG2IYKvbCP3pkINRfMOy0WjF1L+s
 AvbDMNELgXZ56quSf3l1rJRNmCu9jS525xPKfiiH3U8CZzC68V44MvRnv+rSgTs6r99GnCz2BKf
 EUZqZn7KN76dzAKZz2AOANGbOvSYSJokV/h6csPXUOvDfXnOkuNFi+E4q6Whhs1coK7SQLd83Wv
 ojTLh/onZIa2LCCUfzALIAQqiGuISAx92zrKFiG7c3zIkOA+2q/ZEVh9WZE7o3Idk7PKJTAxvTW
 bPNGFdvVr2/urJIzjCjecct1pOX4QMdDL69i0Ph2osLDNEtWPnt12TdzKreFCmxY3eBMDpIUwTM
 6WI/IftjPS68hVp//70dMrOB6BnCqIPdiZdzLh5DPmsZofSCQFlBW/3QVEllNMX8gvvUK7nxqqi
 eabyA0Ao02uYQAF1ztg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1fe7c5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Bm8Rtl2eF__PaQSl8U0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: vFQEVxTDckM3kGi_l7C4zZenDqH1jDzI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX7As/g2GEGchj
 hjnu1IKgSbgEF8zvybSnGv4jfVwwg+H6bR1M0lZCQ0KlmBjQ6OgF7bApeMO+frezp+7vU+LkTes
 rVB8vM3KATF4y3Fab1IYpFs7wYcXryQ=
X-Proofpoint-GUID: vFQEVxTDckM3kGi_l7C4zZenDqH1jDzI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

The Qualcomm Shikra CQS and CQM EVKs boards use a Goodix GT911
touchscreen controller on I2C4 with the DLC0697 DSI panel.

Describe the touchscreen interrupt, reset GPIOs and 3.3V supply, then
enable the touchscreen on both boards. Link the touchscreen to the DSI
panel and set the 1080x1920 touch resolution.

Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
This patch deps on the following patches that are under review:
https://lore.kernel.org/all/20260930-shikra-dt-changes-v5-0-8eaf658a0e38@oss.qualcomm.com/
https://lore.kernel.org/all/20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts  |  9 ++++-
 arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi | 50 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts  |  9 ++++-
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index a39da32d0b63..f3a6ab452f2e 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -61,12 +61,19 @@ &mdss {
 	status = "okay";
 };
 
+&touchscreen {
+	status = "okay";
+	panel = <&panel>;
+	touchscreen-size-x = <1080>;
+	touchscreen-size-y = <1920>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&pm4125_l5>;
 
 	status = "okay";
 
-	panel@0 {
+	panel: panel@0 {
 		compatible = "dlc,dlc0697", "ilitek,ili7807s";
 		reg = <0>;
 
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
index 5668018c9312..eedf99c0cceb 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-som.dtsi
@@ -5,6 +5,7 @@
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
 #include "shikra.dtsi"
@@ -16,6 +17,18 @@ aliases {
 		serial1 = &uart8;
 	};
 
+	vreg_touch_3p3: regulator-touch-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_panel_extavdd";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <233>;
+		pinctrl-0 = <&touch_power_en>;
+		pinctrl-names = "default";
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		label = "gpio-keys";
@@ -134,6 +147,22 @@ vreg_pmu_ch1: ldo4 {
 	};
 };
 
+&i2c4 {
+	status = "okay";
+
+	touchscreen: touchscreen@5d {
+		compatible = "goodix,gt911";
+		reg = <0x5d>;
+		interrupts-extended = <&tlmm 85 IRQ_TYPE_EDGE_FALLING>;
+		irq-gpios = <&tlmm 85 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&tlmm 76 GPIO_ACTIVE_HIGH>;
+		pinctrl-0 = <&touch_int &touch_reset>;
+		pinctrl-names = "default";
+		AVDD28-supply = <&vreg_touch_3p3>;
+		status = "disabled";
+	};
+};
+
 &pm4125_adc {
 	pinctrl-0 = <&pm4125_adc_gpio5_default>, <&pm4125_adc_gpio6_default>;
 	pinctrl-names = "default";
@@ -364,6 +393,27 @@ &tlmm {
 			       <138 1>, /* NFC Secure IO */
 			       <155 11>; /* eMMC Boot */
 
+	touch_power_en: touch-power-en-state {
+		pins = "gpio63";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	touch_reset: touch-reset-state {
+		pins = "gpio76";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	touch_int: touch-int-state {
+		pins = "gpio85";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	sw_ctrl_default: sw-ctrl-default-state {
 		pins = "gpio88";
 		function = "gpio";
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 41e7d972092a..00fd884c5e29 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -61,12 +61,19 @@ &mdss {
 	status = "okay";
 };
 
+&touchscreen {
+	status = "okay";
+	panel = <&panel>;
+	touchscreen-size-x = <1080>;
+	touchscreen-size-y = <1920>;
+};
+
 &mdss_dsi0 {
 	vdda-supply = <&pm4125_l5>;
 
 	status = "okay";
 
-	panel@0 {
+	panel: panel@0 {
 		compatible = "dlc,dlc0697", "ilitek,ili7807s";
 		reg = <0>;
 

---
base-commit: 6532eedcb200a455dd5c8587a036a45bf56aa05d
change-id: 20261214-touch-changes-982b78646872

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

