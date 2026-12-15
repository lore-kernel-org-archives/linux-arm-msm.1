Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315856;
	b=TigweKXkgx4NbwId2Wq3KJxftC7xNS7uM5C8eOcZfJqqhmaXjuOr6a3rbMneJlSk6G90
	 ozK0JuTRxhr+JQG7KT40sk264VkC0aWYYeP41jBc0e6aoLcoHmaZCvWuK4gM0rN6XYu9L
	 Ejy+5oq1ghbwvJ29lveOPFDZRekkHIyWSLWY6sleWPopzZv7s/xGrwRj5ZP3+oKcg2a3Q
	 s+s8KdDE5uSPY+S11NNxa6oXNcb48fXUOrl7mpoX3x4SNKiHn2zei+Yu5VWfd7ZF42u5F
	 DaAHV0l/9T4izgZENK7UtJWIjltupk15go9b4idpT9yf6DMIUrG7MC5aV+EfjpNPmhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
	b=qpU7uVvB0eQkDTfj8Hh3//Yg2esAfdRunQ2546nTZuPSmxxhztHAuwFPKhniDnqJQuV0
	 k1+syQG9dQPGkg4PqUMeDrbCjCjlFcA2HwzS+LgGHx28wSofOJ/VNytpGA2i8aKbe297e
	 qd39LazsAaxGYdJlgmFJFAQ8tMmmlz1GsXOdH1+1VgXuqFU4jICJ99XH9qdQlDzIHtXXv
	 70wDh/v+j9uhQD9LU66PETlmTq2IayEmY0BBcror469COMI8jRRhV7Jh/bvDJqi3fdjDB
	 oz2tiMV7XgZwB6mb9CWMo+hPdLmlYMCXnTxAz7i7Oxz9BzyUn8m+6gLDR9GwUyeZCQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B86D606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B86D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HvxsHKCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtjkrYux
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKjJ2932559
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=; b=HvxsHKCdvxlayz8H
	Q5vbCTjAocWxri8w3XX1uK0Hp/Yry5+r3OwVjXccfWsfhBb+JOUMhAyrCJeVGyaW
	dEj6wV3dIrp3AScqGe6aqNEGX4ESTVJl+3CavEtuTTE7F6ROV3vRzR+E8t117s8n
	Og2Grdx+NiI4Dq+f3GS2UoguhZ8PYs0GvjPtasC5d8IXPXbeC+nOV6Fjm2dK+wRj
	t8+YlLBq7sGHbLIkmilpAxJ1/ll1N9GupFI9REa0Cvw6UETZwlGiMhhEshScPhU7
	kFQI3xf3/hB6NtOq/gtC3Dmr+z11A0SiP3FwazQa2mEnSENgTMzRp2W4rK84mpOa
	nXYz5A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50khm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:24:13 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so4832855ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315853; x=1797920653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=UtjkrYuxAMcqWwzdDmf14eeTGxrKSd/KlhvDbkI6ScUypInY59CXUKIMBWhbtBDErB
         mB7TsViv0rUS4DbUCndBEjJy3O95XSgGoaVhEbH46k4RH8hFCOM9V+2MuZvkWuKKinop
         NsdNYqLuiJkztLJely1OLqHjEUObTJqCl6qKEW2qcS9abZd58GtFqcabbnP0OUZDclJo
         h8Mwk3Blqx/GSFNtA8a6UvQhIezBBa2X8KV23bqCTAq3ntqU3YbD423N0gg0YlEFW2Zt
         y/zO8Uzd9C4XtKYBm3JHcOVij0irgtnxy3zXM6+w7HVKaNNysPrnKYmrihH8sbFZ/Kbp
         VcxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315853; x=1797920653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ofmoR18x9xdiHnHIsQGnhVJicizH8CAy7tyjAtLABZw=;
        b=jFT8QGVgBPFwTKSyl06D2GbVBK3D6W3+3PF5xLw6+ZR5WJpspbk1+a+yGXu/wE2u9h
         1HsMP9w0eRPLaipAwOj28g45J6YR3JpIc7R6rpgfbddI7o1MpaTlqevmX9GIXLZ0vbQQ
         mN1jMebIlf7CtLo3xfv4q4Ggekb5JqiAgguZLVzGqL34iMiDNYYoLRMGFId6f5LAgV7p
         CfmGgXF/+rGeCWt43RY8+7J6n1mlfYOlnECQFGi1BHcm85mF+wv226bTMEiZQWHuTGtR
         EE+eUK9ZHxxzpCW0LGXvsoCoKlJyQ0zdG8e8fl6AtgQGO2v4yByfgY7Bomj4vU1NhmYG
         4D1A==
X-Gm-Message-State: AB4q+uHG30KNrgKgwx6V4MIXTTB0SHh9xU9cKnYYr7FR0Vl6wkqrViRr
	tf8tFqQDGHWH7/pAnq3JIiLQ0kMw07tjGmi82EC/YbTV53moU+t+vqMsHIowarYUPbda9g3eG2Z
	T///zWYmbgGqsMIdlkUc1O475rsyySWwNaphMNDGbS3gzr5PD2zh0K/ns2CBP+P5Zll/1
X-Gm-Gg: AZFdTZf3EiNnPPNotC50Ao7WsUIlDiTCCH1qpie3WGskRLTweY/JYxoOsmlRRfam/e7
	C6t5dgPYSpnIPvlb2LncBTkPO+tUIBckMS9be1437t3JwmqWOtPOmLMcn65P7F8FC+fZTHam1wo
	iaaCYB4Zg+ZS/aeD/PU+9K4+yWEgNDoIH01ykFnC0ZA56pLBncS3GBdKa8c+G1iiKVnVmvAkiSb
	2ysw5elRMV+3S/Cc7x7mMPDm83frZ2wQ8JfgGtWwzPyD77L98YAkiH8RAGMfwpqiSgbKcJEeLCu
	0tQCiPD6wFkr+9+BNCriX2q6z8kULrOpedAAXBk/j6hVU8h5QqmIE9ttmkie00M8btxhNnFoH4I
	HDI86GESBt2yUKxHA4lMyR66fcxpv+2FobhwwP7ai2e/khhgmMb16wByajMUsH6vj+vyIe+x95L
	WJ8JA=
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428455a91.64.1797315852686;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
X-Received: by 2002:a17:90b:398b:b0:3ac:83c1:2c0 with SMTP id 98e67ed59e1d1-3b8ea05c616mr6428436a91.64.1797315852107;
        Mon, 14 Dec 2026 22:24:12 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:11 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:39 +0530
Subject: [PATCH v5 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1655;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=L6nWQBr1Ufk5vGMu1P9STATIu8o4c8kdnClMPZ2jX98=;
 b=P+rN816Mnbz5UwtKNLfOuiRYq/BkBCUx62z8Cksg3zIk1pgQ47vr5U9p8VOma8ztCi4NM3MyU
 FPsoMUGgrsVAth67LuiQKAQcsrFbFDaC0YBUlMGSW5N34OlYh+EEm6D
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20dd0d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2pJHI85jRlGR-6_JyjoA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfXzBavuFEKiraC
 SXEaipf3L3XIyHoVQBLKKdBK56okwEXwCng5M9sLNrM0gD4C6qWTiIZoYXEBPgV5o7SdvSJBjS5
 Cqsx9OBXrY0d3Aog3oeWYegCwkTKS8DlFyh8+71tJt01k6Ja3I8gvUMTbNoJdrOpznhkrdVel7q
 Z3VCIkYSk5lgTnzgUuxMYEzNFbVfCUhBP3LRQ+V6a/h4JXNSw7S6Tb3GdnUvZ7WpQIN44fpADlF
 +1w3NTMtjaGx+LvvWOHzYtkhXZHyws12zB3nqPNwMwwEGtGRVCRQ4f6otjspbrNO0UjWA0dYzxG
 ykIYPRbcuGYJQNC7B6jRccflaEzgpHg57IXgWnamiMBcpeGoRteJtv9QNedCXq2ZLPBO4LcTCeq
 pr32XNPJofkOlAQ7cRjJaNpBIUnX9ToMMhzDCaQHT0MGrn4evjUor0+4S8EIAQNlapblAk7kr/D
 ab3V3aYKjpR324G4A2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX2JtJxPW7XlmE
 rUdzdtuWEsVvv2UQ8gVv0yYWJAuTgfws6BfxWchrcQA7+9xZh5tnubnXY1aFK5SpAL+XOHNOH//
 ho8WW80Br3y+vwywGLNKgDymq/Sdjz4=
X-Proofpoint-ORIG-GUID: yYNqCWbLShx0MIOzn60eIp2VzYRv-GHl
X-Proofpoint-GUID: yYNqCWbLShx0MIOzn60eIp2VzYRv-GHl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 43 ++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..2a9e52028e3e 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,33 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
+		    <&ethernet_phy_reset>;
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
+		rgmii_phy: ethernet-phy@1 {
+			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <0x1>;
+
+			interrupts-extended = <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
+			reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+			reset-assert-us = <11000>;
+			reset-deassert-us = <70000>;
+		};
+	};
+};
+
 &i2c1 {
 	clock-frequency = <400000>;
 	status = "okay";
@@ -193,3 +220,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+};

-- 
2.34.1

