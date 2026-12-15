Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315850;
	b=HujirH1gtteuL6vPv4oo9PeSpu3n4JWTGpind1kJ7dNRmMp3XR4BrSJPaDjCZBsIa0pm
	 XOTN4duOX8BC9sPTcuQoIiyPaRz/4whAnLzOceLcydifWOr3UWrA64rtPUCA46Q8ih6IP
	 aFwBVgkjxkjNXZozxYJj9s4MW0JtguOujrezBS/oxqMI7W698v8+zjYH1dnXifVGusCI5
	 1sbfwRfgL4bmYwCgJzBog21ST9SfqWjQCSNcMLxgSN/UZmVoUQmbdlcRH2njpz0wu4MGf
	 SZEtJH//BBUw/FThO6q2kviinYQ/pfBgjIvjUyBEuGKbVZmXZl2R33PjqZLLk79n3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
	b=KsAFPpaD/hHYCK5lfBJI4oTyzdiQKZHEidRvgC2q2ZpmxbB9L7ZSUDyCqcgZfhEtWm3r
	 DVSwHf8/b8UHa6nG28+GwmT/O+qnLZRVLGcmvLCVo3bpI1PrXOugeFVAiZdmWZl70vvjS
	 UfPWC0l17FklnFrRPAuWXaMaDnq7t5DqVahJTz2mfNOav1WZ4qGotP/g8TDcbVmCt313y
	 9v7uFl6nyhSP3RaIgaMiZdf+RYMSRTOaSw/dNwUfgW3/K9s1Y9LKAHjkYn5XnayODsiSq
	 1fVLoKHYenTuJyAO2X2/Z1i2GOJ0Po2DjFub2/+zJwl2ED/UZHgzkPxa7fQSOZEZggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhvkZZCy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9641606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9641606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fEKR3CpN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhvkZZCy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GPNE1280312
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=; b=fEKR3CpNQSEEP3vU
	szz4UX6kLyQ8l/MVcYUzt747FCRxb147p7/iRhobjlsYX7811wSQgATJqHJthkfg
	82qWEDVDDYcKl2ggrtbUpy8zfBN3g48lg0PsDEg8nRsdJklmNTtEVfPVqJTNZCcQ
	43ogfS4PFi2jeqCDnY3WJfb1QjQBhUBCJN0Qc+kMesBLuaQ2gJVhRMY0PoL1Pvyd
	6n29L3f/6Nh4w1YS4Tc5ug48/kGlM06VaWOfEGY7SFnheV5gN0MLmtnuy1YRpgA3
	3YKn5Vym1ep1j5cnmD9WgDC16xzkbPUZ48VqQGQItunTzIpFZp6sdsqEuABp69Q/
	Mo/RWw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kv4wu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05b674e3eso5545175ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315847; x=1797920647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=WhvkZZCyT9hqabXQEcbz5r3op8egYNAUMV7wwaPtz0YfFyy7NXYJv8QAa1wHIqOmCM
         nGpm08gNWWIbCq16lHAI/n9ONV39uZOBsO38Q4BQRiTjpjZes7WarfI2swp65hNQvv7u
         EVWiAWNZmeXcmSDIgSwL0a1Akdq884SYIppAPGjMtLQfB+gKxRabPPIDmoVHh75o6EN9
         1KXxaU/4iP+KS2SMHi0eKnk4ONtPz9A90usVU+Rk9vwqs/ZtZiFo/iHl+y1Y1q+WFQ6G
         E48VeMdUhKfc5Yskc6MZWsNAvmZOv0D5MeHizf0i7O3gvevoFWOk3ksxXukTY4MycVeR
         /4RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315847; x=1797920647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrK5PC0cQAOTMsmsjN60VGdcefYcf0h1WkEbHOsnkLk=;
        b=IWNS+nzotvOZ1hHRTT6+JmGDDViyD3GOSra8hi1kVw8mBWPQevTnlYGVStaqToFL/V
         HX5p41alR2ce0keR7+22rbqkN58amKCR0Eh8NM9Lnqxdhpo5Nmv+B9iQeH0Im1++dWWH
         pstIdifOisierpFkgW0/shKnfrbuxCjHnK07mekKaFWP1HE5VmVi9ihFNbuItQXLUSIE
         K/tycjydRHuD5684wJ+krHELoi3hG6UIqRpSM5eAtj6JhogqXBqmB0FWSQRPd2vVQI1L
         D2KZJJEIVwPgsHDDxy2clbIIcJio5RdosvqHAr5X1QuwxEgvVZQN8IwU/Advsknwja8Y
         UueQ==
X-Gm-Message-State: AB4q+uHxVuqySlq1uqzRgh8AbHRma5QvqtvYIOSDxU6goQD+5BDnY7tV
	BKpz8n3nC+nJmtKhF9xifq+o7SoM9h6GRREqD+Uy0k864WQWf3AccKzYHwAuorzmVG+8IL8Akyd
	oow3SdA3adYEnCoeqC2dwlta/yGJMd3jdGBq6ExJYLZtPE8cwICvgYRs7AhGaTab1PyET
X-Gm-Gg: AZFdTZeFp3E3bRtgXmOrrVBZ0ZwOLieCbkbWGZ7ncXfjKtBukeMjdqPC4h8ov/rYkdV
	JwnIwmcUol0F/+Wazugyt2Pj3NnInkCao/QaodVqVMc6/gOPc9qXeoFInW6F3amoDlHJQgc68wi
	RgXohJ08gguA0F1iS8BGkxFfdntCNE0f5bmTJFJgZim4cB1EvL/bLj1cjp5DScxhj3Ch/PApUeH
	zH8XUQv02DYpGiuwmUKBat3DHq8v+qxycpZxtt2b7v7MyZ0GmpXZOIuA78klMDQXzq03jZYn3vN
	qWAhDHirfeO9vwt+2WcgDMQEh3iROv3DwxsN9HErnz7BGspk3IuKMEZfJ048qfZn0G6UfZb2XQT
	dwGbMQbF9sztCvdCleUj9ho9hIsim9dtpGCR4gzHSoxVk/OuetkdqLeQ/Iqmpq3H6LuV8Fp8i5e
	xs8A4=
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11367275ad.32.1797315847418;
        Mon, 14 Dec 2026 22:24:07 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f4:9a77:25c8 with SMTP id d9443c01a7336-2f5047affb6mr11366995ad.32.1797315846879;
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:06 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:38 +0530
Subject: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=2086;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=J7cOI04TaLkJYmUHoB+CZoTTt+0XWnMcL3AOerMF7E4=;
 b=tyelbRG7l+NrE4v2hyo2U2RssCYSE9exnsvM2l7/eWHv+eoegZpM6sqP2NagnTcvxHqlXmmJI
 eOJJPE5uMcLDbxTSLx27HboUEG6xU/BYFZxVJ3Y328XaDoyvtszuTT4
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX4N3/wb7MaT05
 35P/DpdV3KE7wLy3Dl/5pBRKBGMXj6se8N9QzcN32mfVreyO2UbODXcsSMSHcMiR4Tj2S8rIx+x
 PvBeREjD/+3FdcC6aB9yKqPiH2M5Cx/JgcxKf+5O8zzlzQsuKkgEs+uQY9az148g6iv/PSBBDoR
 xHAwEs1guDmxwfUlHIGYEgQ8Y0s1XVB5KiMdyXzZSNhFSGNH0u7WGBAKq8ueWvCQhodB6lnHhfO
 ou6pE0cOQ1aMYECLWo4T4HP4vULS647gBFwN0h3n661LmFNuWAakVlBqvXcmffYGQL1rRMz6nOi
 KH3dcUovi9AanElXSVVRCQNVw9XLU+PbiuNkvhhN6IuZnrxVweWDKhvL7rPozyjWv7zZWLnB9Xx
 ixTz7GPTF8bO9JMDx7n0ryvkBCnklrfbt9t6EVnAflfrobGA9bifYAAAAjJiI5Ix47q+6t33dHG
 oxKbJapJtAXt4acK06A==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20dd08 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=pbGSgNb1Yt2m_JnWwEwA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: XtGm7K815Gugxbt7heI7Iq4Y95ZDiO_K
X-Proofpoint-ORIG-GUID: XtGm7K815Gugxbt7heI7Iq4Y95ZDiO_K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX9X+D7QOXV3bv
 BD3ey3qtzLkLl+ahx7o/wJvgYqcdnHzNf0/dFXl1DMoNx+TMg1olZLpFBV7gXhqAgAu19j0lAvb
 qFzz+VUikB8SSjuhDP10mXMoiNoRJDQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Enable the Ethernet node on the QCS615 Ride board.
Configure the RGMII PHY and the board-specific interrupt, reset and PPS
pins.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Use level-low PHY interrupt rather than edge-falling.
 - Removed MTL config and pinctrl states already defined by talos.dtsi.
---
 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
index 142dafb04324..56a226906b6d 100644
--- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
@@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>, <&ethernet_pps>;
+	pinctrl-names = "default";
+
+	phy-handle = <&rgmii_phy>;
+	phy-mode = "rgmii-id";
+
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rgmii_phy: ethernet-phy@7 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x7>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 104 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -537,6 +564,27 @@ bt_en_state: bt-en-state {
 		output-low;
 	};
 
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio104";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	ethernet_pps: ethernet-pps-state {
+		pins = "gpio91";
+		function = "rgmii";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	pcie_default_state: pcie-default-state {
 		clkreq-pins {
 			pins = "gpio90";

-- 
2.34.1

