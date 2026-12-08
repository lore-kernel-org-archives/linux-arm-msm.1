Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725495;
	b=npvxAK1N0xheJhjZhAnztXgB9qD6GpCX+nxr41HAmfT4eooKElmW2j3Hqh8RyDH5MsWm
	 6dsjFHri7MVmGjidgTec3yG6Y5y72deEPgagC+CiANAt9DbCmdqFshn9IrqTMCW1oSKNI
	 I0x81V2Fo31cthW54igMYlgGTRXJbUxczwrXxjrIm9UytGdOUkwai/mrVDUwTmmBwpjZz
	 VLvcrtLFS8j994ff7tEAocLg/WAnXZ7N6GTFeSPcVx2UNmiATfGrGVHODoVW0dPHStG02
	 OD6JMKR09DyE5X/pGKBT9iyR9BCWlrQvqgi9/g5wlUQc55rhhg7QzxPhww2MNC2BYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
	b=Keg1HqQ4WgyO6XXbxFDfQgldxCR7bdVE4gb6LuM3tNTl2h6kRmdnb3eGHoR323t+mnGM
	 aH8AMFLdp5uVXMnNU5o4Ojt284c/NgLUMia1vW3aIBa8wHXU91u8VdBtgjKvOw2RcUg3R
	 Py1f9JyTe0d3Uuz6+QpBjTQsefgr0eL3sBGTz6QHaJie+4TvnKcdq2ziz70RTkSJv27Hx
	 DYz3GRfpDP19GT0Yg1+N9UQ+dPgH2MY3XRVetKNhG8ZFqXp3kSC1u9l6U9Wut5SfUUYsu
	 RJ/dtQALiMKPBt7oHxTg6P8hAK7I9IEKrzNylyN/dBuXIm8XUYRr+peq/0dP9jzIMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVj3Mg2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZXJtbol/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC929606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC929606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVj3Mg2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZXJtbol/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OHqc1432305
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=; b=UVj3Mg2Y4K2Lvsa0
	IpO+vujwIyTHUYuFR8LVqNAyv0EyKjAbRehMGXEAqrZW8dkTRrE5WB4ov/HQRZ7v
	IVG7U2VrJZYfRaWbtQVl5uhNboNBdpjl8i1vlJgbTn58Je2KD9NWROnkhSydo4TK
	ZzNgvnxykfQCZ8yQhac9MA5vSNX8gj2WXwfidP+Mb0koQbK/igiw9Hu0YbtC5Oz7
	bSi5Im2sezPiMYE7FTe8lN6dupZPuoo3wb4USLCL7uWKIxi3sqNw2li/VgRM/VO1
	KoaFhqZXKgW+THFTTvGj5cCtsklwgJTBYxG4J2MMpjxFMkzqjYxv9jztFqZ+INxx
	pGezmA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8nfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:54 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923b509141aso8847846d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725493; x=1797330293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
        b=ZXJtbol/S76b6eey30v+/C1aNhh1CbW+e3ZpVfUNW511OAOFifwr9g9ziqwP1Ct7mk
         eUq/ViS8mRPV1zXZK1wfBBcMutsCOrCQvN01nCio0tkQTkOWSoDNEXGkbxfumUDcEPru
         8gc6npzmsXKSrQBRhhHNnQ8r9YlII3mHnLew9RS56cZJxwHbztdrOdfoqnMODeHHWvW0
         ZyIkZ/tW8sXhJH5ql1pWAJooSKc8kFnpAGvO29t6MgRsoiFuf66/g7NWfJdFmLqN1Dlh
         d757778GsXwzZ57vX0ANkjZUdh+X2PzNNwY6GqRtZV60yGAY58dGeuSgnwOoWcJnQO1h
         euvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725493; x=1797330293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHaEJLPV+AKnjoLS/gPWJjqKQpAcPzomdGW2oRDSYOA=;
        b=u/IrZ1H22FBNoz6mtcE5eX0pO0RfZFVA2wTX++YIBHgSotLCE2REQwH1n/31YPzstg
         65t6brDDnStVSmWlmzYVL47KbtOy8aQyALsaIp5kZRBmsTij40C9gC/IEobXJLuWnTcW
         pKFuDYLOUydBJnJbGud+yUEnglaitENEVX+pkinpTkwpsnOKCROZhkPlbanvyLFXTSKJ
         FK9ybg9mzsIAOPR5u1Eq7YtSJ/YWgzsub5nXL/BIqQbZu0dOIEZy5TLSvg7UAX2Pqhz3
         TE+7MsjfVZD6QvuRYRTWgJtP0tFELX+3+1jGo5mSj3Rt5NHnWuJj/QeP7Z4KvZxiL2a4
         CV0w==
X-Gm-Message-State: AB4q+uEu73qPadFIb+v6L71pgtulibMPWMbobUQNvtxvRVOt9zvZUYOH
	RvmzmRSymamG9qK1ijG20NAbOE00lDf2Jzmq+aqKyN3irkp5nNLWaxPZtOKqKzpGwwDbLW6MaBv
	lIMo9w/5VGEHAWxEPTrj/4rG18+7LjHG4wqBOD1JVGImjsimaCjUbmRmaIykdz/Vj377M
X-Gm-Gg: AZFdTZeX1WjZXCCBn4kuKc4+/rrbA4Y5ztIF2wlfwWxE+SJ+aekL61TYXYrJpjcU3k1
	ewA66QvZCh2c9YemwzrL7tY6Kok3BKys7vxlNXUXxno1dCMudQn19Me9TVEHBGOjv0aoGzseR6X
	iH74T4ETOi1bYTJiON0LKU4HTl9I0/4HVB4P4zOj5U/OLa/zmrCc0EXr5C5HFgcz0resw/XOAwc
	eUHjJPcqRYzYh4dND4FyafcTUYRqEV7eFWGu3QNvg5Bl5pKO9z+d0fknSwk/NuvhXSKwKBcfAsp
	7ca6emMIVx2ZxXSDRAky8tTExBPAz6T2wts1917EtjlKE/C7TJts0ZL0bQAYJN5ELXzueTusBZ8
	1X+rXPdTEfprr2YQwl01ihsa8d9KiYg9w7JnQjcc9wiDXal42umLwRiBR+OM7FsyYHOkGGcFO2D
	H54lFFL+se/EHNX1xFD1IO5n/vGehL6jIXqpiBF8tmRw==
X-Received: by 2002:ad4:5ecc:0:b0:921:c5dc:fcda with SMTP id 6a1803df08f44-921e23b0403mr186480156d6.6.1796725493176;
        Tue, 08 Dec 2026 02:24:53 -0800 (PST)
X-Received: by 2002:ad4:5ecc:0:b0:921:c5dc:fcda with SMTP id 6a1803df08f44-921e23b0403mr186479936d6.6.1796725492658;
        Tue, 08 Dec 2026 02:24:52 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:58 +0800
Subject: [PATCH v4 08/10] arm64: dts: qcom: purwa-iot-som: Add pm8010
 camera PMIC regulators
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
Message-Id: <20261208-hamoa_evk-v4-8-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=2797;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=/CQ3fM8HJT3yXMK+oMreFOAR/99SxqrrkfhGg4QKAbw=;
 b=ECdR0x4owRvKHGTRcoo50sVrvJxaZogzOFKOr1oBgAyMleprEJNv/sqixAmKYyKXZzUV/RoNA
 xCq6HbGTXfyAi4GRi9ygeZgDL8Qb8btmOV/0Rsnt3bE2pLLY5q7yWaP
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX8wCGF4fqwV4o
 leIA2+6iA9Vt2S5MzGMpFY/SnHzQivGebHyedoiHUgdNIknu4MdlfyjVhRn+kKqeNpvhu2YI3qv
 uNBbFKrG01Oi3XlrYY8KDEY08b7S6+M=
X-Proofpoint-GUID: 1mjcJueA1Ev5rOoRm7Dmwc8oprvE3tcP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX9LcUkAVB2DAH
 XHydEUugrWwJQvgdUSUpyBYOULY/ZHk0Eyo6GeBLeNbZ0Wxc5jyQ2J6dD4zEgbXpYKPAU7rHt1K
 fEF0EsgMfztjKkGqvPQyrw/W4il5VyCrQyahyQHXqYVVezm49jwMhkZ+Qf8VhhKSc/qOwpvQRnU
 7Knyz05zKy5bhe9d8PXXDMbTG2IyLDwwLqkxfEHnBg+wv7MDhXvirBq17sEpagPdxSOt8tCbxUH
 OXppiSJosUp5zFa43tx0A1AHO6Sksl952ct6euAXobulCUcveRFATYU9dM09iN4AuBCJsVtaVhE
 PGSZPDlwRyAh+0HxPF3jyRYaa7ehZHJF+N1y/g+aCvkTEbCK/P8y+DPcs7jSlHCdDE2FIVIaLNs
 3rFv7dCIufD929oR/7RVOQj56wOnad4RQ6WcX6kof++HSBqlBbp62ObvguFght16X/3LsV1Y3YQ
 w/KiW4kQaVs6M01dOMg==
X-Proofpoint-ORIG-GUID: 1mjcJueA1Ev5rOoRm7Dmwc8oprvE3tcP
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17daf6 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
index 4ef3a5407ce8e17bd836cd2327da3554157f0b13..2146adf85e67098a8636e64162b5e69acc38591e 100644
--- a/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi
@@ -380,6 +380,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &gpu {

-- 
2.34.1

