Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612798;
	b=OhfQp7GmWcx1uzy63XAnGtX5GTaqckdd2lkuFKiSLg31nV1WpDS7IAE0pSfhSNG+hVY/
	 aMITfVFzHi4WvV5Jaxz2vAy9XV1u/WekGfzRosWGWmmg2BlYpvs0MeHzTmzVOxoTOCq/M
	 xex50cO+aGvTUjhbohObafxpDNksigodQHShj9LFGJuC/FedNG0p9K0oDc6slLwMu6ahw
	 AuTG84aKusl7AnmLozTCAIfgdzUNd/MW2jleSa5tIXFCUc74Tw1CCleIfqa/ZNbJJyL9I
	 fuDEybutLlqgC3Z46M5LZmzKVn0ISJarpPziHwZiKIO1Xbr63X/Girxd/FuwgTy0ZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
	b=kIGZnAqK9Ncz7KYEohH+F5WnSAhqIsnl0HeOzlEgruH6911l04fpvA5FyNbnEXnvBtag
	 A0PVV8dFkiDxTyNOVYlIhGCVAF1/TiN7DygKNP4ntkAIaAaeMEaTIAZn/Lzm0DDkXcYCN
	 FJoxGBNqqo3CALSZpvVxlzyPaffBKyqUZxNB3nTA6LNTWgA78yJEF7eOVhUopm/MIFQ6O
	 yC4rZ9/x5c4XRM62V8U/QlXIMluC5UiH8kuJPc9V4IbfMfKrhsfzDSvPxHQSUc58Kt6RR
	 NoVKhqNf71Gy+umebXfbytUgUWiSsZxUAPPwZpxy1T1rywftWQHC/KggO78KJSbuFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg5JkfoS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ORQF0zKP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B16606A69B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9B16606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cg5JkfoS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ORQF0zKP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtpes2659406
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=; b=cg5JkfoSIXMSCCDO
	d+Kwm0AoC+OowfNa9OpXW+peCTVRO/Og4QjCzzavjO07Adfu5vT8wAakHcc0ia63
	Ew9FDXN+VLIzfZtFPi3XHRKbqS+vdDPbdntp65SavBQNeqm71WfNLyMwmtPzjDac
	yeglKpTQnDFHudxAnV4f4XC1JKFT8GMJ6iNw8oOWZG2St7CqUwFLG2Bs7PuWXuaw
	v6W95n2Rz16tsi9koJ0bRSThalBM91VM7zBRLniL22NGIqO70CailoQ4z1fh6q1b
	/gEtmXyqC/2Ulkdg4nvTHxtYCOqr94IAR/Duj4yWkytxUurd29gYIe25jWdvUXyA
	7h0NLQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5baw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so2176429a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612796; x=1798217596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
        b=ORQF0zKPXLN+RawtGhusYddX0YRSxJka7Q+riQtIWaIaoPby0ZMHHye+8ccJcC8gYX
         xf8fxakxCttIwLPBLC4BpkvwNVMNGs4ORXmS+4H9SUr1A7CQRqPvnDIRzzynXeYfT5Tg
         vPpshP4D5KpTmf9Z35MLiIxmQjoxTISEAV1r6Qv0PcZI14RpJDqrLIXl9jmYOXlac1vJ
         IuSZScRtYFoHrNr0jhWhNaZXGG3xPXU0awcQVlXj4UeZr/B9T1KyBygEaRwFxOOAK6cS
         fWZfP0Uw6WT6hIAakcLMpS5EkMu117W4gy6qRIwmvmaxaqvYqs4zDdnBUp7f4ZoK3f9c
         BLqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612796; x=1798217596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjy1FjYECYyj8u1NHDAJY2QayT4P0ZoiRWTsFAabF5g=;
        b=SGVk/h7wvESDDD1WraXZJMF5H7tmHM4VCVG1edpvrAznpG5IY44O8EXxj3WKfuz1nl
         3mFddaDUiceoHryBljcptHFz11bq8d8BUXF6lyxkzLMtW177oopgp9u1VIxaBw/I9Wgz
         KrJmZhCQe1rg28HRZ2pSvOcgprsAqcoKDIs+6nfM0CLzimTHyt0v+opALt0B6aHSL+Ba
         lB0B1k5xrOHtsAij+/KiDnfDnKgeaIkYNop99VlqhI0fpbutyASdkY1eE+9NHZgj0s13
         fQiB6D7Bc8udtAmr1B34zwlSwiHIOdbeSvGEqngEjb/TMw8giZ9WgPYgb4miBMbDni97
         7eoQ==
X-Gm-Message-State: AB4q+uHW6rS9TQ4fcB3UvHaAfovIbrrS/+L9r1PYcrLzsZmDwvzFK0S4
	Dz84GHD0fglF0gXgDMtM6n6I26kV7V9tCgV6ij6PLMkm5LbRr328ODHetqoiZspsu7czN5GJsJH
	bYIlefu22+ZVDIr99z/gtfwPSzqJ03+pGEOMuATK7nErbFcPj6fKn0zKULpJaSDBpcI5v
X-Gm-Gg: AZFdTZc7qjdgTWPkyQdJ+Kp3l3j6fFNWsEAXr3VTfuhUfTrpi0HKQBXrW0tkoZRb039
	Zz7kTbw3ryAKis83nJV76Vm18LDZGBbUYWJoEYa4Xb5TwEz6sEJFrnprqyuQADjicw5mIqYxvdh
	iU1Ge9qCb2FMEKSXqe/1KI3DFpRKvxzX9SjTuo53CIT0rIiQI69mTaRR19sXqG/MJPHkI9K9SMC
	wVeTGe98iwaqfz7GIAN8Om30TWzy85v2xNJfXWN9SSNnZrD0tu6ajSZIK3CBeNdWipu8vHxqJoj
	Y2X/WPySisL/dF0+6xai5/lD7Pf5ofykb8ToBXBbmiRghDBr5Itb4jbnSCy//83CQ2Lgx3FdW4K
	5lMiDypp2ifAO70YkrfdeMiunsTt8/2Q8tP5/6afXOUeD45/Z8v8oGc3zr+mo9h1NEi+LOVE1Re
	nM/JKW2TaDtSS1eg==
X-Received: by 2002:a17:90b:48d0:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b9701fa0c3mr4943858a91.15.1797612795395;
        Fri, 18 Dec 2026 08:53:15 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b9701fa0c3mr4943827a91.15.1797612794795;
        Fri, 18 Dec 2026 08:53:14 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:14 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:50 +0530
Subject: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet node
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
Message-Id: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=2323;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=n4CUlSPOLYC0GDxZrvRFEE768NwEL8Kgrdwq+k9KLgg=;
 b=m1xP0hQCGdY6m9aFzGZJFMLG/p5DJIK5FiLoAKuWj7l927di22cQyk1Pil/n640Vff7OHWI6y
 ZQbdImqGtS1B6C2msMqf6+s0iiur+xTVupmqQU7Fkm2bbuTuVlI3xQY
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX3pDGZ+tHaioS
 5RpmEfJgYRhHTRYBFCdWP3n8F3g1yJjLTSsZczTLoapwe5l+K/LrxILn3aMYHXsOTssaklknn+r
 iSx3hcH7P6xzZP51e4yyW0aaIAUszNRjqaNAObeqlSyq7+BYi8F+XD2u1oXznaUtKN67/yY3nrE
 2I1tRntR1DPUe02uWd4S9dXpsTzLtVyPMxi9kLJitNLLsXd6ESTUcwqLnOvpdCH+7nHgK76Lhdf
 /jchRkQUp4iByrQVThbzDAcE3fxsQB2HqY/0YcSXQo7q2ZKHPeJaVF0M3mpc/611bhVcH+UK4ch
 j2YbGeo0YGU8TQsMJqcpaXzjQ8D2Y7cw+MRLK3fJ571fVB3RzgvPAse6j5jvTse2j/JihLtd2RP
 gm440wcksGFgQkAmNBYKM9Vv2Mbc6LcjgPYQD6s2owiiZBCfJ/GDfXi9UB25XVu0I8ltBivycrA
 TaQPPljj+oOLvch+hhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX6Tfkwe3p+hAx
 ZQ4IoP0jDj4MM0RwRPP7O+X2PGtqmb0BROa8R+Ul07BEWWPBYGI3nklRH21HeYxxX3wREmeZMTo
 rZ1juLyIn5azikY3gLx155lxw53/qIc=
X-Proofpoint-ORIG-GUID: ZHyDpbY-scdaWc9zuNvo9cr7aqBImpfE
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2564fc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7gBMkAJJJI1wru3UXjYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: ZHyDpbY-scdaWc9zuNvo9cr7aqBImpfE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

From: Yijie Yang <quic_yijiyang@quicinc.com>

Enable the Ethernet node on the QCS615 Ride board.
Configure the RGMII PHY and the board-specific interrupt, reset and PPS
pins.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v5:
 - Move PHY related pinctrl states to the PHY node.
 - Roughly sort Ethernet pinctrl states by GPIO#.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.

Changes since v4:
 - Use level-low PHY interrupt rather than edge-falling.
 - Removed MTL config and pinctrl states already defined by talos.dtsi.
---
 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 50 ++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
index 142dafb04324..3e036d7056b3 100644
--- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
@@ -346,6 +346,35 @@ vreg_l17a: ldo17 {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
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
+			compatible = "ethernet-phy-id0022.1620";
+			reg = <0x7>;
+
+			pinctrl-0 = <&ethernet_phy_intr>, <&ethernet_phy_reset>;
+			pinctrl-names = "default";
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
@@ -537,6 +566,27 @@ bt_en_state: bt-en-state {
 		output-low;
 	};
 
+	ethernet_pps: ethernet-pps-state {
+		pins = "gpio91";
+		function = "rgmii";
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
+	ethernet_phy_intr: ethernet-phy-intr-state {
+		pins = "gpio121";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
 	pcie_default_state: pcie-default-state {
 		clkreq-pins {
 			pins = "gpio90";

-- 
2.34.1

