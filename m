Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720616;
	b=W0J7+JKo9vb8WYnPs+XFPLQW5ygEGl1be0DAzg0x2CLynMXfZzHGgnbIXmL8A4+Jo5yN
	 gKGEvyJPk8xNftaN1lQl1ux5ws9TrnMB94VvP2LmiDw+GRz7oyG0Lbznl4PxA6otYK0+p
	 VasQy6TOK9owBKagLzm/gzob/QfpZ3TTOqoAurGm75vSSsqFR7sO/Iwjz0Cj/07Yiiugd
	 FNDzYkZ8oMbkhWmJ9dut5liqBJNCFQx9p5u9rokYYQE3b22+XCrAv1MtBF2dT35UEy5nA
	 L6jlA0o5mWxs2cRsSK0po3dEkiI22I7w9SUZjFarRXH7NJlirpR26RazRtzONHbPZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
	b=vNehVF6VmTaU2ekrDDRyuDpwZlS2KiPP7a+mZYpBDorh2hQRvzEGufBytpivmx/P28Df
	 TcHqpOxcn4F/jz6ILqg/2h60rJ/C1e7G4xRBFYHqyY7QDdNenbpMCVroKwcmshIeMy6ft
	 7RonTO5MUYNy1JocnSV7cDVyaE0WdC93cGWwOBA190rIqsFc7JGT0saNG4EwKvCpZx2ZV
	 3y9p4qtX/Vri+AIu4g3nGvjijQJvFntwcztCsVIPuk+1VsuN6oUx8V7hVmWCYYxKycr4C
	 OdYwokn4cY8jl5clFGRiDMknUzAoicB4NZQPNJRU7ArX2IPickwMQZ7XZn3fUHkw4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9O6Crye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKdBKp8W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7089606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7089606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E9O6Crye;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKdBKp8W
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Ge3D135916
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=; b=E9O6CryegNW+LrHS
	xTM83BZMh8XJufrXTOR5gqyZEb2Pz8VHpLMnzQPYoEHmFq+5KKg3xeU1hYCbQdYp
	2FYbhDbqzRjpAZ7aX663QCl72/sh1GvhUiIwjr99orqT/nYf7itQ9e2NYmBJ4brm
	X4USiFUqKSa4GeADGGn5ZnM0qgkWhaNza6z/87mC5d7uRqfG4qqtmIUo84J0RuWT
	jI4TReKmKVJWnvOM2b3asw5R9MVNegDeZX9CnHAwp94FHC8KAaFKo6xL4tUwhJWU
	JGz45ndvSoswawCRLh3XWh+8nVTrh/XU9ZRpQuycVFZddnNsvytLpOild0hu8KPg
	xsE+Tw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee8905qj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:03:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so1121013b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720614; x=1797325414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
        b=HKdBKp8WtT9fLi57sf/XV/zKpWRklyrCgmwOFJbIc1tQPGXuVNmf1D7BQwXD7wdyGP
         2ZnUOzF+2jvHINqzaX5XBU0lNZShu/fQbgaFB26nVaEjHbTDWtfa9rpS+9jLeatHHdRC
         G9OAsYMzou3yjDLs16C3hcH4oYnme2xoxADp1AjIgceSMGbuGntgP7nO267x177z9Leg
         cJ/Bz1FS7AACeHb/W7OejKkwLrf+ixYOFHmnubRHldCkm7SRGzW2dfjCkFpTyrIA/kiU
         YEB4+Aq95RdH1XxBC2m4l2+mjolxn969QXkv1qR0MqABFbHls6J+nAjvE7Ymoc/kz1cD
         OFrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720614; x=1797325414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82USR6AUH0Py/tHHjvwYYtmdjLV/d938qUkr19+CfA0=;
        b=AM/G3S8N6f2IbB9pRhRdPSzT/6q+MOQT3dBYyrcuNf2cqly16VejebNYUQbOAvBN2Q
         DzlWJlRmeAduKL0tykbG5W7iBvrsnfvuEcFqRPfJJhgIH4q1/8BpWqRqHOKnlJRf2gf7
         IHM3DzE8/K5u0PW9aS1FQJN+CyQaUhDObpjugPfO0mB1QEsT0Z2yAV6U1ccv7KWIFNLv
         RMJUlQex5dcYDkbco/j1Sz10FxQnCGyLo/Y2InAbDS5mNbq8mzGX4b4G1emAshACXQsu
         +MeroIAH3cTtt6C36WtuvHDGNX3Yd8Six6tQYv9+OLErVcV7nzhrJKu0ITrDqtSLxcvW
         pQPw==
X-Gm-Message-State: APuU4Z/vqDskjmXroWdopTfPDRH936wnuahkC9jqtkk7kShydRqZSZ9S
	Ln//tgfNxXP9qjWoM1jzud8dZHuwWTLfnrb955pYFbjOW311eZvdYWLwaZu3FE5+TAutHcVX4MY
	Jvg4V88u13WfdQ3SjJrNSCAmiiqC+IwmuismU+9LinzPHjlee/zkzOUg5VUmDBpST6Uyr
X-Gm-Gg: AZFdTZdp57AwDWGtC20CLsiRT3Dz+RJiVcfS4aiqC3bTph7hBssd0dEG1E0VivF35Yi
	A3lNkilQHy0jOBuNuxWutRz34xcKF8ZIC7ADpsyjeacdm87bbU63LDJKb3pVO6RFuTfrcsBXvdM
	OYE2g0E/AZ3dsBzNxylWGP/tbd7muhXs5IDe+O/Vzy+Bjre76A55p908PprcOrqDNcntuLxnFLl
	7YXFLo8mbz7Uhk8S9mMtOJEhFqIpUpbGeEk70EKNGpFuXDi9VI42CcuHuBLRcBVQlTDv5f1tGVM
	xqqzTL1gvzYssJABME2v4IOp08Bmn8fb/2Vaz0j6u4IaYf6yT5dTN7RklEgqf808gLyWwguzkOP
	IcWSxB4Enus254jpxgjERDGCQ7EJDdAaWF0jcJa4doE6HyEE6URo+91AWLjANo4v8POhzmFTgDq
	ESM5y/
X-Received: by 2002:a05:6a00:2e18:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8e39ee68cdfmr1318448b3a.17.1796720613711;
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
X-Received: by 2002:a05:6a00:2e18:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8e39ee68cdfmr1318431b3a.17.1796720613246;
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:03 +0530
Subject: [PATCH v3 5/6] arm64: dts: qcom: glymur-crd: Add ov08x40 RGB
 sensor on CSIPHY4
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
Message-Id: <20261208-glymur_camss_dts-v3-5-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=2509;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=NupVAZkxU0VYmi7gKMs08WAY/5iFkxLSJKrIF9N/VgA=;
 b=ij72f2M296TETafSR01lc1pFGoQbq0cIZUXJ210g0pXGUd34mW2wjPI0KnhAJrAT2zjxWKZbZ
 /UGG6p/9l9lAiCAH/HWO+zp/brhRX5mmKKrCwzTZpBXBJQp38ROwyh7
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: MYgn5S1OjUsG8ve_x3fyIsBBE37UBrSy
X-Proofpoint-ORIG-GUID: MYgn5S1OjUsG8ve_x3fyIsBBE37UBrSy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX3pRFFAgyva9a
 OQ7FAYCCpCcJEwmLL0fOIxM95FNgaV+FZ+jZxCH3k7ktzJniIOqctNj7VD58KT1EY9+gZ0b7SA6
 ru8zucNI8XbqLnxDoxJPgjV4Ey+20xPL4D6jwGE69J+8jP/tcNAkEPg0nnc0vOugd3zOHZvqO1X
 rmKkneYA2Ani3PxQRmk/PqshNScGs0yho3+GDoWCIlS2392SRYFRqz/VgVEDaBLiwBJiKca8Tpk
 60dDsdgdtGSg1Va0n1sbjIfdDrsNz9TEtRDwE5stRhgXDq7xByEQeVWOlgLTD0TtYj8oqs0rSxx
 r3dAIqwvTYFoymE0WgshkRV9ESnYjphTAz1BXZFB5XRpY6Gdgtt0W7uRE2hP1S6zPQzhPgdEH5a
 I0XoR92ZaNWl/5EcFtkfB4SK+rAPKNxp4BpXuY9rP7+9QaUZ53ceRwvX0goGm/9tJQq/boOTwwy
 8zVa8d2xrRWZyv8jV/Q==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17c7e6 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwYdD+5u0hrBS
 gCxTO5hemAYOPe6CYvDxKYI0/N/+rDgirmZZE+2h9EFaT9d1iZmXwJa+Si285mniY175xJCF0Ss
 1A5ylrGirhexPPNaxhJIe4OYx4hgfSw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

Define ov08x40 on cci1_i2c1. The RGB sensor is connected to
CSIPHY4 in four-lane mode.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 63 ++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 9df4fba130e75740e1a7ab003b4c61f29d13ee07..3a582691082f33f133372053d62a5c913a5787e4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
 / {
@@ -407,6 +408,61 @@ vreg_pmu_pcie_1p8: ldo9 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy4_inep {
+	data-lanes = <1 2 3 4>;
+};
+
+&cci1 {
+	pinctrl-0 = <&cci1_1_default>;
+	pinctrl-1 = <&cci1_1_sleep>;
+
+	status = "okay";
+};
+
+&cci1_i2c1 {
+	camera@36 {
+		compatible = "ovti,ov08x40";
+		reg = <0x36>;
+
+		reset-gpios = <&tlmm 239 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk4_default &cam_reset4_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK4_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK4_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		avdd-supply = <&vreg_l7p>;
+		dovdd-supply = <&vreg_l4p>;
+		dvdd-supply = <&vreg_l4p>;
+
+		port {
+			ov08x40_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <400000000>;
+				remote-endpoint = <&csiphy4_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy4 {
+	vdda-0p9-supply = <&vreg_l1f1>;
+	vdda-1p2-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
+
+&csiphy4_in_ep {
+	bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+	data-lanes = <1 2 3 4>;
+	remote-endpoint = <&ov08x40_out_ep>;
+};
+
 &rpmh_vregs_b_e0 {
 	vreg_bob1_e0: bob1 {
 		regulator-name = "vreg_bob1_e0";
@@ -1157,6 +1213,13 @@ wcn_sw_en: wcn-sw-en-state {
 		bias-disable;
 	};
 
+	cam_reset4_default: cam-reset4-default-state {
+		pins = "gpio239";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	wwan_reg_en: wwan-reg-en-state {
 		pins = "gpio246";
 		function = "gpio";

-- 
2.34.1

