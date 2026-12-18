Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612804;
	b=MHWvw7u3j/17gk7UAgpjSMmkqNbm4zaOI0ePuUknPBnOyb2qQebRIiFk/xemO5MhM7jr
	 8Q5+H0JO5yqDUptd8IU6WhWfsZwJj2yMzSEsAmyWNZU0n6/uNYpltbK0XZQzLoTQaeeeW
	 PGsL1yo6ruXVxKKuj4Rz+01stWk9mv/+doZxgzNqFVg0Wo0t91RLDZ49eUFeL/naUHNRi
	 12yksQRu6vMDanC+QjXXNiliSnPYlMHelizFZexOhkGDYDNcIYmTvSIYF1W6YhdKPZILN
	 4z3EEq5MlLrilrXxaYuLEGSyVD7Fm7OQnjoNCBj5Zqp+QwEpieF/6AtztRSecNWVCeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
	b=3ccvY4EmIrCyE+9d4yUMhcNGImiS5CzLptDhPZGWznP1GPLEUYEwPTlzTVnBqdn8ASFB
	 AHnxpn3GcS2biHWwqnL7nG0sW705zHxv1/QoMFr0d56r0fGD80/8e2BffRzdClxQ4nIjw
	 s+/ruFWWc32QLFLcCdx5N4VpmSswCpfKabLekTqQ5Er3M6rqOr0LVbNym1NoJhreKVvD7
	 7XfJ2XUBtxSNa9cw/8UGJyTBYsi7QmpR3rIqf77iSOdu3/CDbUmg8+nOCvf8VpRmi7eMW
	 LKXBiJP/jkUB/MPRpKgBimCwLVP4Xs5ZUmyAs6Fqx8kKXEcsHCj5RA1PMIwL5H0tWeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B7E606A6A2
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B7E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZL8FUs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvrdxQcv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu6MB179077
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=; b=aZL8FUs7+/J+xu4Z
	YidulG2Ym9JmDQT9/kzRPWgrJWBwkZNRNM2YKvRaSKNZQqG4Bw5QHisCsYp/cIgZ
	/czftw5bPkgbOwUjW/zsuGHjMXN2esNc4mXUQGMLGzvYAQHLDsoQS+ArTrg+/nlM
	Ls/gZgqRrCMIuFXzjvnbcP2y0fIKYHjvwd6LkS4OPIqXmxQpAGuw1dPma3rfVaaY
	0SRS2kFRWKCqU6DGlXuNKwhkzTqL4bdWrl5XcY04MMOoPQO/U/vhhYgC2rTq7fXX
	GU8uTuQ6XWAjS1fIrcsAVhRszVG/bXvVi3nTo2dQxW1eV7C5J38VCpxevtPjMATG
	4e3otQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5angx5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:53:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1977749a91.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612801; x=1798217601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=OvrdxQcv3dnzfdDnwMdFw0QeRp5sUOfSqL1PQG1Ba+oMvQskFzjZo6TPhSBcawi/FV
         vejG08I+gbbuGcfWU0/u/lQ0NNR9rEFHne1NXgwud2CSQXg45J34XyHvoa2wJ4+K96Du
         fFDnn5e3L13k4S0DNTRM87zqJnk1a/4vOo9EgNFRNhOGXubU5Bqnade76WPLfUcygTZb
         vax+AWhvX7CtMTC2f706rgzzuZq8p/X7gzgyyk0379Aq3msceBGlEvNM1kqEpMrXijRF
         n1R/NXcmWstdkZ5NAJymnNzDsFldngF65sDv7SmS/mS24UcOOVcNFoJiClVL5Oq8OTeJ
         PysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612801; x=1798217601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjmmMZvR9Leh22fvuJF0caJg4rNohskXrsEX0eNiguE=;
        b=kF8fvlyLTQOCXzrlncR3UKjgYDeVvQg0YyjOu0PElKC6uoCdkRRrbUrsZJlkLBliYI
         WWR62zcKokQq8ZRypM/p/Ny0ywcH6JE0AWgb1x2NJzuzudk89EFFb9NEs0eJmFy7Hvpc
         7nZqAaM2B1UepvxkYZWH6b9jZ/JsU1a0eVq6rfG/qG2WpBVSZTVy7fYXR0uhfMYiJ/MC
         9orIYcFXxNKEfoYZ6GMiySoW1mr42FN7Z5+c6s8WoBSujOYdV/aBNZBvSitYGX9+5LHy
         YocX6vjF+9aV1dmcmdjrPaDC+u2JJDSEgF+wM1IhIqR/+kAmgmZi6bcEkvqBWWXxIC4U
         1Q0A==
X-Gm-Message-State: AB4q+uGUJbezPvVgGPJpsvRR+hlrsgHUwco2T1ikLbCR73EKGrmbsTkH
	yv5oqIrtSXh6BEVhcf9jISKEBuqWpugBG9i4ZfunvHcNZ44fra1Fpx0uXr5IPmYvgvVlmwHRr2X
	oqO0rt/Tio3VylC5Ms5W5JCAHls9248tFj0+SjrR1iuinIxgJn0aI+327JDcE2//Hq5rth5bq+p
	hz
X-Gm-Gg: AZFdTZd+eX+6+3I6LYKL35NSrmNmH8zGYLVrouPsv8+cdJv5ugrRLECtRr+ri4c5Iu5
	TQvqPahdQV5OVGYs4amX7F71clgqCUWeqKEc7126TijkXndIl5bDtS2dmcKGXipq8EWb1yfQusw
	jvKXis5d0+I2+G8pTdT0H1Xnq5P3XdBfNdrrH5vueK/zJIl9NDmEnXL6geasf8QXaEbADjh/PKo
	enuNUYfTLRjDhqyzZzUxCblbrgryZyx0HEeKOzkMOwVzW+Lfa0ocOQpBy/ZIwH2jAqlliCPx4ER
	XP9toJLQjTF3HT/7CE0n/g7j6+2wecJstLwOfozB38FOMuSrlwRtdFSAjzZTnrt4O/y/ZBlaPyU
	P2uvWPXTQkvAEUN7k5Dnw8iFYvYP1t/7L3DgntQ3AAH74SnWv7PmWE8Dz1jYavz7wDhe/1XlYLw
	77M5RNSgG+gUjR8w==
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785805a91.27.1797612800559;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
X-Received: by 2002:a17:90b:3143:b0:3b5:35eb:5e88 with SMTP id 98e67ed59e1d1-3b9702026e7mr4785777a91.27.1797612800037;
        Fri, 18 Dec 2026 08:53:20 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c007sm11748102b3a.3.2026.12.18.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:53:19 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:22:51 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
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
Message-Id: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797612779; l=1895;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=OUwtzN8SYAX2Kx1n8LEmOSMIybeA01BYwgspIEyD+zI=;
 b=oYPFvIlIvQxQL7njTQ+xJJIds2GRa8kW/bulZPylxOdG3LHWH0xkAmXKLu9k3KoGWLA4nm1Fi
 jGC2jw1oyaCAjb5ibPCpkCk330gZWrCE06RSs5NjYPRXJgzULGGarRl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b256501 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=O-PAig1LgHtqCISyW_MA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfXwHKqUJEz6+M1
 1nTnGst6ReDnzZTtPi3KU+kKJMrTxfdqESzzspzTTvpH5isD0j1rkDQPDvqvwcvqGfsnD4T1T0n
 27XcPdpa0X9hYYupY1nof9MolOiQ/useTd8n/C+740cpyh8oql8LHwu5o6IpKuCqWr4CV/Tk1JB
 fqeuKzic1gcgUHlAAgLG7r3CZntj0mTAmI2ROm+JBiHxkyI430sAapmfYwpOmWnpFnGy2aDLApH
 9FpCvU2NvpE3cpE2egHGkmQkJoI8NaXrRpqT+ey3h+yzjbuBOJh47MGX6cx6srtKqbyXOpGrLNB
 fY6bMxf778mGd4tgpJYmpk1A9kuVBXDY+CvkTUmZSCFJFQCg+fIfXYPO2ho/rM0xUxpPZROph0e
 myyPU3/03v7loge4uqBXHqlbEtEu169RqnFef0NDY50ubkd06L93MXHDmCgDMIQLV8s///q8q3a
 MqgAM1MsMXPyRcAenDQ==
X-Proofpoint-ORIG-GUID: idvkpR1PeQyDtUHWvMv3WF09JOblqPL3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfX0KzpWhXaOwXi
 dXO5NwQmDWwlUoDFqXWzAP8olLQuFI7n9geGXLmmKvnqhTZuqLglsfHVEtCZ4ngYZ4PBXifBjJL
 /qDjnLKJsHbKJqZ74a0dIoYQ9ALOF6A=
X-Proofpoint-GUID: idvkpR1PeQyDtUHWvMv3WF09JOblqPL3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

Enable the Ethernet node on the Talos EVK board.
Configure the RGMII PHY, its reset GPIO, and its interrupt.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v5:
 - Move PHY related pinctrl states to the PHY node.
 - Roughly sort Ethernet pinctrl states by GPIO#.
 - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
---
 arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
index 2ec3710a227a..c95ed55eab6b 100644
--- a/arch/arm64/boot/dts/qcom/talos-evk.dts
+++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
@@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
 	};
 };
 
+&ethernet {
+	pinctrl-0 = <&ethernet_default>;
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
+			compatible = "ethernet-phy-id0022.1620";
+			reg = <0x1>;
+
+			pinctrl-0 = <&ethernet_phy_intr>, <&ethernet_phy_reset>;
+			pinctrl-names = "default";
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
@@ -193,3 +222,19 @@ &sdhc_2 {
 
 	status = "okay";
 };
+
+&tlmm {
+	ethernet_phy_reset: ethernet-phy-reset-state {
+		pins = "gpio105";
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
+};

-- 
2.34.1

