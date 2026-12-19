Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655153;
	b=2Ty4oHWDYAbebKn1gflDwYC4vaevskzSGnWw/88XIWTvaFMxY8DMEG5j7c1i8UXvNxBv
	 5FB4NpGQTK4JuzN/TVTmjnjAmkVtZADmpiPTowIugV3rZuTpaawu4Q9f27Lh6N8O4ycTZ
	 8KK03evTdJThDWppbYYQx+xz7U23I/3qf7QmP7vJWzLzMozBGMYOBUB6E9x/bonlb67/+
	 UnMQF57irlUSgO+NXOn7iXHZHB/OEhAUzGwIG3yAj6L4Sw1suVS+q1kst2Lau2RB1/Zao
	 v1H+pwLohUpjTEQhoJ0GDVFCTXxkQ6NMNdqej65WAe2JN3zP0o+bLIhYgOG/i1or3kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
	b=LMwo2IbwDjTM7kpz4ELh380xNIEzZmy3teTTV2RmpAGZ5rcmD3kHf9z78xyVly07gGR2
	 hmIi4fmAmy6mXZITGeaUtyG2K0YyI0xS3BVRnk3f7N6xz1TZloATtvslcsYZjEAc0SMPI
	 VnaU7QB1kRgxEc7T04KIx+JAychDjzwlJspubyuryqDXeLmCQMP1RwakyLGBhlshkwB8S
	 ITMmai315GUgscDI1xspgQXPDM/PO6UK5u9jhj9o0wSYCs2QCA3wNLZOivpgv5mj9SVbp
	 mOzjQVKZitVeeEHzI3jOQLzt6bUL92Oz5o2zi8CTLfNGNttBuxJ2TH0THdAPHO3umVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Stf0cRW/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eM7CH+0l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682A3606A336
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682A3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Stf0cRW/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eM7CH+0l
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2l3JA1622832
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=; b=Stf0cRW/UDOpplW3
	/GPuZlBj+xl0IoAejkV/slCBxBxygYPEdSJdrLyY7N8fmd07hjjog+X3zAZBszpl
	N+osaUeE2Rpt1DmqwQO9jA8GtT1LZ4cDbg0xlEg8QRpE55HjVss0hD9PYTs3623f
	DWGoBODUhWg4nsfRQPhG8zikj5VlMX3SfhDGRgax7UirH5oZdQHpGo48Li86rNY9
	AAUV8BCepJmh8L/Q9J5k80RDz1SHyGKRBXs4UDaXO2avdJvC2WnX2NFGtwL5m7sY
	rFswB5KDaBTVzqPeG8KmgzFDCXzrw+0/Btzjwspn3YnAwqCakpVf27R9vJi2kF4d
	VxGHpw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nrhg3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a4824d836so6682641eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655151; x=1798259951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
        b=eM7CH+0l/7+dske8VqrX+ZCD3KxS5cixyNGfpFC01qXfVe2eLhhCfoG3y00sVR7jHS
         Kzjk3YPj7G6yoIjV4zBGUXi9gge+P3PHAtB0ur5p6eCrPVEnQpUxWalQl+Ual6sru4y/
         L0wMvFIjWS6yAIOc9lee2tHJUIAE8GtcL8StANmk7DTPe4zqEwKpeq+WPo2ZGC7iaqjs
         sRL/niI8SjvmWgpsoNc+tZ45NH3N9sIB+g4E8GkI7EBX4lMJbUnu1UaigSsyKNErhMm7
         nWYvACK+k3Sz2QkuILNfar1gpYvSFGmMHKzGuPAvjKjfwdQFmsd6GGr8xx7AkdmhECF3
         q0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655151; x=1798259951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YPBZpLgp2V2K3tTLCLfxP5ztyVAZXuHMJoPNNis1VM0=;
        b=2vjQ1AJSRlmm8gZckbUM8NWBPCXWlN8fexok5aI3HIBYJ5+dgXHK6+P5/ER3DvUKSy
         jCx0DgKMHdEc18OxMsOdKvHOErl0ZtXPYWAe2UMDrb068RPUjknf3Zxy9faSY39DN/Yf
         Q6l4hkCtNg/nazgZltPzQviYmwb/WfmXLPf6z5OsZX+JEQ6vKaifHQ6iFl+ZMiir3I7/
         lCZiKBPIbbZQJVAvpYP+boFniKGFfkRZvcZnGVvCtLFkfnaiKW61+6W2ylK8fedDGyMv
         +jwlMEKOGgRu7a/2KyXyo7XyJ6Plx+LycgOjvQ5YNS5HHrcwnl2b11pCQH8ysnXNVHj2
         fapw==
X-Gm-Message-State: AB4q+uEcnxVzh6fyVv2xjUHsRZ3iLgoanlq8LL/Ab1dk3n4r+TzyzrXs
	RDKqKJzpnz5O6jJ+gHuZIORVkMKKTp4yvsdj17MCLD7bZLl5tZLDrZBnbDrneojBc2L34Upj8Il
	0AQ5hgaZZLasV3/b/fBngj0ge5cAAF6kPJ/zE0zgdIYrI26J/xTwcjpnBeWBfOP5Dj5V0
X-Gm-Gg: AZFdTZfFaUT49b7Q7BId5+f7+jdzxBscdv9GRofIRFkCy3kDUdowV2KdHMufgdeVJ6k
	u8ssONG60r6zzR/G1yu9jKUcDCdGQWbhNFxn/9fpPJAvBJOVIs7AGTyBh8/lIcyW6R9RdQJcgcs
	/vX+RlkTnzF/ape5srGL4DsXVwM+BDLvPk4JcfwhUM6TXKaDsbIJJM+yeJJmNcfLD3jZCRp56Ec
	TybH8HmAwuAtsK8pqiDrpiSs5ulf3LSZzkirdTiVLidV2ULZlVj6qnLUMHbUXfXNIMHpdnQQ604
	UCm3UpDIhdl0ZAeSDKkTYLxsmCGdW4fEGdWFetMeZnU/J7vLGVJlFpCzarhebNbKXuqsxEbcDSV
	pmcDUj0922C4TU47tF2+G0F3t8W+ddummlZgAYOorWbGM3w/GiABOwIF9ZqKiuaxEEi/UooHAyj
	MRLvf723Ck8msXLLOi5LYW7Lmj0Rb64u96lzIKGeenU2IGjfBmaon0YmLB/C2HEuRG4seL3TOMG
	RqSvwVTW08Gsym6
X-Received: by 2002:a05:693c:2d97:b0:378:314:4042 with SMTP id 5a478bee46e88-38a9cf768cbmr620164eec.14.1797655151178;
        Fri, 18 Dec 2026 20:39:11 -0800 (PST)
X-Received: by 2002:a05:693c:2d97:b0:378:314:4042 with SMTP id 5a478bee46e88-38a9cf768cbmr620105eec.14.1797655150648;
        Fri, 18 Dec 2026 20:39:10 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:10 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:20 +0530
Subject: [PATCH v10 10/12] arm64: dts: qcom: ipq5210: Add I2C nodes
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
Message-Id: <20261219-08-dts-v10-10-bb55f6058f9b@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b260a70 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=GVWKzDYot3hTMZ8E5o4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: nAs_U6UtT5fbV7BHbcft9Uf62_XQED-1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6H0cPB4FQapU
 MVPHFSRcZPi+Axb1ZKCdPJPMP/sl0m6O332EpPtwWCHNNJsEY1L9PUOnqIdM2xFeroytGJp74TB
 H32jQlCBgZRKQ2HNgsRWX0mxXtNqQkY94Lb0NM3dmfEyJwoxlrHcVkOERa0HZVjsO8KX21TQ9+/
 0VysDdGXzzaqPt621GH00BaNaW5zO8kggohsv6VX1QsvLQekR5pPiGWSKuWBum2xk4eUwzBnkiQ
 LujuJ/sEDg4ixh5mwXO+hk4bohfBa16q8sVbtJL32oYm+oDh6SzCHom2CBibel10bACb3WL2epz
 E1rvOUaHqDvjiNO/BP2tmANTYEbvdJADq9QuyjW/eFAxg8vbbNuO8k3nfAIg3jtNGPMIxcBcnMl
 gCa7G28ixqB3vTNeXj0P6j0BElCoUzqBBf44ud7A/bP2I6+52Xd1pF74H7kOl7bMqk9PAOqvypH
 oym+PC44y7GcqBjKKmQ==
X-Proofpoint-ORIG-GUID: nAs_U6UtT5fbV7BHbcft9Uf62_XQED-1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfXy3V0QUjqbzOY
 icIl06hoz+/EStmqEywL3vvkFLgwdfkSUlO5x2ZKjdFLkaN0gpKO8WoTttZnKJgEKrnQ2FWWM81
 raK23e36QENl4sTdNj38zOwjgScKoGs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add the QUPv3 I2C controller nodes for IPQ5210 and enable I2C0 with
the required pin configuration on RDP504.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 14 +++++
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 59 ++++++++++++++++++++++
 2 files changed, 73 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
index 3d2bf6eda158..9d6e36e84e4b 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
@@ -65,6 +65,20 @@ vreg_misc_3p3: regulator-usb-3p3 {
 	};
 };
 
+&i2c0 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+};
+
+&i2c1 {
+	clock-frequency = <400000>;
+};
+
+&i2c2 {
+	clock-frequency = <400000>;
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_default_state>;
 	pinctrl-names = "default";
diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 5fb63d543d7a..34baf6549090 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -165,6 +165,14 @@ opp-1416000000 {
 		};
 	};
 
+	i2c_opp_table_32mhz: opp-table-qup32mhz {
+		compatible = "operating-points-v2";
+
+		opp-32000000 {
+			opp-hz = /bits/ 64 <32000000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -397,6 +405,13 @@ tlmm: pinctrl@1000000 {
 			interrupt-controller;
 			#interrupt-cells = <2>;
 
+			qup_i2c0_default: qup-i2c0-default-state {
+				pins = "gpio20", "gpio21";
+				function = "qup_se2";
+				drive-strength = <6>;
+				bias-pull-up;
+			};
+
 			pwm_default_state: pwm-default-state {
 				pins = "gpio11";
 				function = "pwm0";
@@ -458,6 +473,50 @@ uart1: serial@1a84000 {
 
 				status = "disabled";
 			};
+
+			i2c0: i2c@1a88000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a88000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE2_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+				pinctrl-0 = <&qup_i2c0_default>;
+				pinctrl-names = "default";
+
+				status = "disabled";
+			};
+
+			i2c1: i2c@1a8c000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a8c000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE3_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+
+				status = "disabled";
+			};
+
+			i2c2: i2c@1a94000 {
+				compatible = "qcom,geni-i2c";
+				reg = <0x0 0x01a94000 0x0 0x4000>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+				clocks = <&gcc GCC_QUPV3_WRAP_SE5_CLK>;
+				clock-names = "se";
+				clock-frequency = <400000>;
+				interrupts = <GIC_SPI 143 IRQ_TYPE_LEVEL_HIGH>;
+				operating-points-v2 = <&i2c_opp_table_32mhz>;
+
+				status = "disabled";
+			};
 		};
 
 		sdhc: mmc@7804000 {

-- 
2.34.1

