Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724071;
	b=Wr92czCTn4jBiaJo8mqYt67NNtrnuzVTWhYAEdW4g/xAerrb1v+T4N28GSUgN73sfhwi
	 QyHtRr7tW8o2ablD1C7On+Jr+ZuJO8ziB1gJKUGLGXmhlETifPlOscCORCuqoS/3RzT1N
	 hACSIOGOnE0AVAYrcZeW6f7vwHesJV6X3AThTlJVGAzV0UPvag3/cAL4+rk/NLLgwNR+E
	 m/KFrBNzLRMM5ZpiZkhn1QgTgD1vz2VGDWeNm4GSLpdw4eKdci26n8rf49Sx7tdUc30Xm
	 +NVQ8XDOGDSN7ptAzaBV12asDBi0GE7qmyJDzLz08b0Z1ZTBV/J52ltLgeMEo4rsI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
	b=aAkx4CCzoQAnHUcENiimb4u0KGPtC5YQZ0NmQlUEBBALUQtVfCdnEKIXPBVxsZ1xZmAd
	 UCMkJjfJSPhVTNve7ofG9BLUUdgyvUm15VQir6tnCZh1pSM9Ks4SRBt4M0OOfNpvTLh12
	 vo1bJjebULF0Mz2KYxEYTKmrDNS7vAnflGG8cdcxe2OcEVy9h2VOoiAGvU6xB63M4xb2l
	 WGw6qHRc/RdS6YyZgIEyRMgl8v6h2xEMxII5o9YRvFlPgwHmjOodLmqBdgt6yARwl6oVH
	 bKeJLwiuTcxjEJqQ1KiIsaclTZvXWlwa/g8HJpJp7fm6rC8lU58cPIR0XT9HnZ5V2hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80510606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80510606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4awZaCb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2EGevDt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B854nTu1189723
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UBEfNrGx7pEwuMe6b0GVDd
	YIL0GVd0vPKawI4pFbT6A=; b=I4awZaCbmSYma3dgLZF+52DZDhlBXQdIDT73w6
	DDg9DYoMx0Vkyb7kOsD/yctTvla1kK6z5Gg/RJDaHPYowrxhGZ4cSXI3dZh4eQl+
	aGN1xcYysYtakoakQpZW/oJEb0/34O9IoJP0D62fGnO9Vl8c/9ND3cYFy3Dl4rkU
	WRsMdiJCxkhS2UvTZcaMmVtjwcu2NhAyIcZgR3VJ9KHbcId1FKDmxDMcSTSN42jp
	+YmBzdPxgd+IXwveFSDZtcgChwaMtRd+JiPjeWfPm1pOPag43X1UkCt8Xmkm1XJe
	Mdl2tOlvOHHC3KppEjRzEu6YDbLAXBa2fULUsEQq2Q/M9kKA==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea932r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:01:09 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-44d06d17d80so142469fac.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796724068; x=1797328868; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=i2EGevDtWegfYWAGxofB7aa7jDVIjq8l9u1xmZfv5NPSkJVNSKt6eQZOktToQaRWU8
         9U7H5KBgX4mtOO20LIFhWCXPhUCK8OnA4hGA6O/E+QgGmzL6fnMlPZYBKSxtNJzEeczI
         iKOFlxQ8oMRPLWK9JaKyUJjULFCjaIhYMISkIC5TnlWpr2GjAnqTqeBXkssT/BIMRxQd
         k3c0JCZSGqcvEM0O4vg7V8/1P5gfqLrnXsTCOW8qs20rYdvQQsdx8ix9iHJPkZnJUlUm
         KmQvq+E9SGfYqGf/LpP3oEoAi5buOlImgsIslx1JOLersrzSiX4YOxfC+cdZso2N1AqH
         PVAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724068; x=1797328868;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UBEfNrGx7pEwuMe6b0GVDdYIL0GVd0vPKawI4pFbT6A=;
        b=KfNHSd+y69WzdrYPT5hNx+czwYTBGe0BE2A/xev5z/YTL8H7LmiKQqD6u33apzltw1
         drimIxLcrfczSHnYMW5+WQPinb9yqZ2y9NE+ZS4fx9343fh3KpTHPgjOBfiSPlrLZ+tM
         FgP39PJGtytCzdpZnXevYeJfOGjqhorqPhrMi+gvnF1C7unDKu+ryPFOu9rhhssRUmCl
         w7ZbwJ2yeXxSN4GStxKAgQBBnM5cYR0tyAN20eYsA0YyXF1/Z2zeuEJX3gW5Z2MbtCT7
         27/ZMx8ug2DYJIz3Gc3NimqYr1XQIV1AnHJWv8iDzCtJXTFvZnlx0OrNSps38m5NrsuR
         ckuA==
X-Forwarded-Encrypted: i=1; AL+hErGwfOi/wbiN+UPtpGBiE+d702ha7sM8wYffuUJtL8Ctb9EmVFwfjvKal7qQ3fBUwKlaUG8lHXkhGhcsqd+c@vger.kernel.org
X-Gm-Message-State: APuU4Z9vbabD9veIu997dHpkdyEHJzEVMKI1aemsf5i7McXdT8b35aWB
	3J7cz+Ky9RAwbzzWbf7OFtiLNpTI7sY14galzTyqEZ1wRYqXof9laF0vFsDEKpdzyFKixZnfEh7
	BU/tmT99EaLJY58HwdzWQWJU5+v9q450aUpxFPlImLGeaTSJjR7f7Qjf2ZVHo1zll0i50
X-Gm-Gg: AZFdTZdVQLYfWHe8eVyHMel47IuUbLxJ1jOhkMM98+n2LEwJSgXS9fmRXR9Y7Ae4LIe
	Bct4MyCiYLIW0iDIXMm2iokL4lVNTHSOz8VUrGBsLiop60G7P8HYXN9e21LUm3e51NHq+RVm9r3
	tXBhGM9vHLDwj2IWUjYoaVyB5lclBMg0xe+xwCwJHPxLw61Z22rhPJHrgiTXFfMzksuqgYr9v5t
	GLYpJy91SLvKaXWPQCrsCcWQorJBmg4wLmArSblAb9MbGBM8Gp5ZLmygQdImr97YIIbpTYFQ3Lj
	0tTgpgu7b+ZXjAoRzIDndQAP51CdUvwz9RRbZxR2l6AQK86FqTzKdj15knz8WiKnEZDBP5TEufL
	/IkJYHObi0g/fRj17Q1JvNalY/8RlRvngloPWiyqOgOZUFGhrRSzCliUhS6PjqwAYo711ujZ1U4
	dRTsJxa6Sme6n+0v3Ryzs=
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141374fac.1.1796724068241;
        Tue, 08 Dec 2026 02:01:08 -0800 (PST)
X-Received: by 2002:a05:6870:522:10b0:4aa:f47b:66c8 with SMTP id 586e51a60fabf-4e5f2e6e5c9mr8141343fac.1.1796724067716;
        Tue, 08 Dec 2026 02:01:07 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bff9c977sm10093873fac.9.2026.12.08.02.01.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:01:06 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 02:01:01 -0800
Subject: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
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
Message-Id: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFzVF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3fScyvjkvOLi+JQSXeM0g+Qkk8Qkc3PDJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBmBpsbbwAAAA==
X-Change-ID: 20261208-gly_cnss_dt-3f0cb4ab771b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zijun Hu <zijun.hu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfXygfHBHSjJtqV
 JjFVmoeqAAQm9DQVEIF/M38+iHCjLS5VuYMJH6ItVWU4xJCM5tYtPkkgRC2bI8LXGuF7y83c1o8
 Ix5rQcp750oiEUq1/UbKPNUDj39W72Q0O/Stobjz+iSC9GZ6XP1IZmrfQd8UrsJ1Hd7Ap5YZm97
 u/aSQDAoGiwDjHaq4slHN9/YK916X2I7gXeDJwMdZuFiWDYKrN5C/SuEJ5+CH1cD0TehqrvXOVN
 VcwUes6HD5pp74rOq4iI4FPWaNXT/mYo1mXr1KpXekBy8c7WgVgEnTxQL+1Hrnd/s8FF5i8nRR8
 aZGqwRfYxOaa387A8b1iBP01t+prD9JrDZ9sHx7GTOEWcMqUFhTUMzqZg/Fr1EMNr4IN+zn9rUE
 tBjL781oSSVcNTFCzXEEgTZAY/e69dk6RPSsjORUod7eYNU3xjJarDvTRH8W4eqvvLKyiGYJrcP
 rbNoGRh+F8S7kIJKi0w==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17d565 cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=NMMSokoxfB9Mjfr2vlYA:9 a=QEXdDO2ut3YA:10
 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMiBTYWx0ZWRfX2m11Ywk1Ewwr
 Erf0GEgEZNsh9EmRBkQlb9JrRPor0gHaxggrvKB59P/L5YPtkyl/Wiyvy2SfybeH+jEymkDLU6o
 XkMUyL1Y1/nZBkCdO0rer5YDSgokcPw=
X-Proofpoint-ORIG-GUID: A_iei2cRbAzoXWaV0BAk9UEXrMz2nQsB
X-Proofpoint-GUID: A_iei2cRbAzoXWaV0BAk9UEXrMz2nQsB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080032

Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
topology.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dts         |  1 +
 arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi | 75 +++++++++++++++++++++++++
 2 files changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dts b/arch/arm64/boot/dts/qcom/glymur-crd.dts
index 439838e8a27e..cb22a6c3e0a5 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dts
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dts
@@ -2,13 +2,14 @@
 /*
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
 /dts-v1/;
 
 #include "glymur-cob.dtsi"
 #include "glymur-crd.dtsi"
+#include "glymur-m2-wifi-bt.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. Glymur CRD";
 	compatible = "qcom,glymur-crd", "qcom,glymur";
 };
diff --git a/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
new file mode 100644
index 000000000000..f1a689761993
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/glymur-m2-wifi-bt.dtsi
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/*
+ * Glymur CRD and most of its derived boards attach Wi-Fi/BT through an M.2
+ * Key E slot. Switch the DT configuration from the fixed "qcom,wcn*-pmu" to
+ * the dedicated "pcie-m2-e-connector". Include this file if more types of
+ * M.2 cards may be attached.
+ */
+
+/ {
+	/delete-node/ wcn7850-pmu;
+	/delete-node/ regulator-wcn-0p95;
+
+	wifi-bt-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&vreg_wcn_3p3>;
+		vpcie1v8-supply = <&vreg_l15b0>;
+
+		w-disable1-gpios = <&tlmm 117 GPIO_ACTIVE_LOW>;
+		w-disable2-gpios = <&tlmm 116 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&wcn_wlan_bt_en>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcie4_port0_ep>;
+				};
+			};
+
+			port@3 {
+				reg = <3>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&uart14_ep>;
+				};
+			};
+		};
+	};
+};
+
+&pcie4_port0 {
+	/delete-node/ wifi@0;
+
+	port {
+		pcie4_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
+};
+
+&uart14 {
+	/delete-node/ bluetooth;
+
+	port {
+		uart14_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
+	};
+};

---
base-commit: 6c353dcfe604092f223c2b4f133925a1c4a9d07b
change-id: 20261208-gly_cnss_dt-3f0cb4ab771b

Best regards,
--  
Zijun Hu <zijun.hu@oss.qualcomm.com>

