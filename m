Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336583;
	b=lWFD+aBadS2PoYqKqWck2/1ZvO/G2/yno2pHjaQK0psYq1XArHd3MLZHnF0wYDT/gr5v
	 IhIz/HenZ6c0FZj1wrHrGtKX4rs0y+7GnlmpbfUqYnLklITuUz+wZC4kTSEIxYhnkUyq4
	 Q6LWzueWj4b/8MsPOYfSm3nlETMLwDxFZHwMqTvJm16ZSQ+W6NU5LHm46Cw1gurrOOhHf
	 LDSbtZt+DZuSam+JSOL4GI0WGVKKX29Uvb0DskdnfPta3iY44hH0L8+TtpVKofv8oi/jf
	 Sun+Ht5wWhDuhBAInQ8P6i+36zALbm/dgC9Ixykci4i8yJBMrnsi9D6zBJdoZ2Opumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
	b=UVOJxxf91uK7fhTJZiuv4InKcdUx7c7i6KJi1C+xUmv8IQPRMUFkc4M0x6Pn89eeHbny
	 UZjy8u+E11G2PM2wbGFHBM1HgFUHEvo5drRAg6xCViiRcaxqvv00xjCJ5LnXsuci0EbiV
	 uHyGq6wVfDhTVFA75/86CKGpMJzlmOnndaGFva3F0B/VBbgmc8DE20pqNp9nz7QA3utZl
	 a5tGwXtgL8T+2mbuo2Q5XsIretWDxPbOVSf4L7ZpqHv77zvQrpnfP4H69TWLDUVvhVmdX
	 g/oOp6OZNKOMMhWDrrj8cQhK0z3tkduK2ULxBdW28+Bc/JdDgdWZkjhCu791T8tcCxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="k/ricD4D";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+couy3y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921DE606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 921DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k/ricD4D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+couy3y
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96Cf92763029
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=; b=k/ricD4DgSwvxgna
	BAb9g+cwudchcYu3mtBV5boTDSlSt99D0LR6Wv87QmdK4QAzQG7wuyugr5JIm781
	4f5DvipP4OuTC2+1MqytHmz2O/H0AnHwuShsEQqqwllsVV1AsaS2U8KvuZryrL2o
	ZCH93tNQJWDP28dGc4eazY2rNX9HxYD3yCbH4I6ujOdCMK6xMathQ6twaKVZff25
	MTWuS+ce7uO3+IyibIRDMCJRxjWLulBfXldDUITpu3YkExrmnNQ7k9HSc93xq4L2
	uXODjnsEdi5Qx+nVtKdgb3fUfx6COkmL12wsDdQRo2nHG/OBzsxO3n6nyvW7zlhz
	yvh/5Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb9dc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:09:41 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso907104a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336580; x=1797941380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
        b=L+couy3yNRxNWW1XbbCY6FBSVK+oyBGEA5+bPyQXWwTEXbg7fCZlzFKFxJ5hGMciH+
         UiMFqnUiORKPnuGDEmg1vvHo0wTyk/o0uBBW7XN8MvryQ0lEHnPUv2AtuNpSZ67CnmX8
         I3tJxj1kvqtPpFfMm8sGKfUE2ougCGKJca83mrnapnWJoEe3XL4ipGdrvyxIhP+7IxVT
         zbQaoNWxkr899q1frY6AfntHixca3KSUTh1WJJh8eQRDc254OfqIQZ/YnnxWSQKqZO95
         b7pVSUB2oJPegcJ4sFtZ/pyt2a+7mKpww4ah7p8ZByapoUsMcf5j1IiGsmYtQ09BlRHJ
         y63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336580; x=1797941380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
        b=Q73+G4l8ixiwOYKmUWrqyWzdoX1NFaXT1p1gi1OjkN5KrUA4ya+DdE/JSz8aZeUllq
         qo3bQLYf2rdp0tmEe0XaUNszuBJaDu4SE7dk4W4zQo9itaCZpjpYbLuHJlZOxTiT1tm9
         UFj4Grq2VY7mzlBzOuopitpWIr3PIrCTDngWZTETT/zwOYJG4Rf1WHe6g04fjOA8FhbW
         47pAf+qEi6iRcOCYIP5jYZvjT36BBtAFlQOggXDio0fQ0SaV/jTMa52SLH71rVGwkexS
         d6uFHAV5cw4vx8Sv9FbqscyF2Y+wg5QM/D40r3q02MjGAJEpiQo09WUBMQPsb1uN8qk0
         ixNA==
X-Gm-Message-State: AB4q+uE8U7LsZZWaRWNi0aBFV9lo0TfKeLSV0Z2W0lkGec+VEMwjAHn1
	vI3kpgNFMe174e+zRozNaH+WBSvpCgQiQWctxk1fLfXJR3/+2HUIzRXuZhz1BfQg7KGsfZoCo9+
	sy5WqEXLWcIGxjI1+CwYFCKh1XBwQzl9KmO+aVLwqP6dkEUl8azYaKJLwDASVpCIkSOvL
X-Gm-Gg: AZFdTZdKCowhF21ttWXASyUfp6RblOdkLgNP4ELEtKohd3AAZKMBUyzWygwbZ4c1CbJ
	NjWJg/5zDnTd1CHbugvb4xZUQo/li7icJ4M0GmHw+HVEMf5PnCarXiqHfY+AcoQeohX4ZQqQJI/
	9WTMqD0X78e7vYbEr+I+rDOgm3q78ZrIa9kuSLXAjGDAPW/S4aYzim0CXraZEr/STtfmA0nEc4M
	VwXqioUQvrwYmXbSaNfirArD+BX2Nb/ol4LHvCZoaWSK8sfww/iw2UfiJQkoNUG4z2g27UYuSqy
	9GvQsxiBoIJwEshi7L1tsmj2dWDGDax3iE+HZRv4WOseQF3A3l9M/RvyZbNeRx6wV0u9/EL1dKd
	MdwWyF8nJ7nLFulxSK5CSLeaxqvPDYxGb6IvBxzA9Ex2gR5P+jp1HzKDhzngJIUPmIEqKD6H+cy
	D1sqc=
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1134713a91.8.1797336580242;
        Tue, 15 Dec 2026 04:09:40 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1134687a91.8.1797336579688;
        Tue, 15 Dec 2026 04:09:39 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:39 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:55 +0530
Subject: [PATCH 8/9] arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for
 Maili MTP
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-8-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2822;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=D690/IlyWvRCbSn69VR1Sog7qAWAMSaK11/wdyzts7Y=;
 b=GniAUmDATTf9ncQrZiplL1dQ9FwIC51KxrOP043pVHfs1tlXnae9ZRSu1rOEqF9bvexNNv1Ip
 y5iqhhLCTMNC3Pe4b5ZrqjwSwh4nz3iuBVIsGhHbaSTI9WPbF1lRKCE
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX66+04ZysCpnS
 nasqIWdZcqdNn5sd1PRLYHAs6j3VQLsse5P+Kv3nndIaBWvO8ncvZfNPZ3skhz8uZQdHcMqBQkP
 kLcviVeb+1WIwb5QXRGZqn3+W4Ed580=
X-Proofpoint-GUID: UgJQawnoa3DtJkW38k0HKZkpBbkmo4BJ
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212e05 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: UgJQawnoa3DtJkW38k0HKZkpBbkmo4BJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX9tELed4eFPJ4
 fsqttM6tb7btZDM6EDcreF6TgGAff1QYurjtF7Z6i5BFr0O9htx1L2/R3RyfSY5y3tv2VD/oOOC
 +3iUjfOKw7uXSOdBXIlIXv//dQ34P1mnAmOi1WArwX8GPlcykwFs7WaQfTPLEVAO9y0BfvQlZIZ
 l2cPEu2JyK9m3n7ig227pmwUSbrUugGceDda/gUFxtlPDJoqStkSLMJp44GKg72uu/LVv3X/KII
 4fjP2fzyMH05P4yF9OLPkFSD8DDBK8jQwvLbBrHOqNNiYUNSS992g0xCmDSsInQWEzz4notIZbW
 tUCEm+hM/CsXPg2pjPAtVWT8mNVUKn4gIhDbKGssEFBtmqHWVwB2nRLfJv+zTz8ltAJuQFL1qnq
 ytzWsFGHzEU1jYovA/E5Wmew4tPH0arJ/9c2SlSb0Gy9PbHvukQOIOjNJXwjMU6zMKCoGcH97pq
 4uwBEb0DkR59sEIlqfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

Qualcomm Maili MTP carries a Samsung S5KJN5 rear camera sensor on
QUP I2C9, connected to CSIPHY2 via 4-lane CSI-2 D-PHY.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 74 ++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290bce1cf02b81ba85d31f186de48af..428e801322e397b9d25ac283cf1c1e7a2a53c05b 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "maili.dtsi"
@@ -805,6 +806,72 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l1d_0p9>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
+&i2c9 {
+	clock-frequency = <400000>;
+	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+	status = "okay";
+
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&mclk2_default &cam2_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		afvdd-supply = <&vreg_l5m_2p8>;
+		vdda-supply = <&vreg_l7m_2p2>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+
+		port {
+			s5kjn5_ep: endpoint {
+				link-frequencies = /bits/ 64 <1248000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -1002,6 +1069,13 @@ &tlmm {
 			       <144 2>,	/* CXM UART */
 			       <211 1>; /* NFC Secure IO */
 
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	sw_ctrl_default: sw-ctrl-default-state {
 		pins = "gpio18";
 		function = "gpio";

-- 
2.34.1

